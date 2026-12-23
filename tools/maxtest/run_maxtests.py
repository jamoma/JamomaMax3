#!/usr/bin/env python3
# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""Runs max-test patchers (the tests in tests/integration) in Max 9 and reports PASS/FAIL/TIMEOUT per test.

    run_maxtests.py --all --out build/maxtests                 every test of the tree
    run_maxtests.py --dir j.model --dir j.ui --out build/maxtests   the tests in some folders of Modular/
    run_maxtests.py --list some-list.txt --out build/maxtests  the tests named in a list

The tests are the `*.maxtest.maxpat` files below `JamomaIntegrationTests/patchers/tests/Modular/<external>/` in --tests (default tests/integration of
this repository); --dir takes the name of a folder there (`j.model`, `j.parameter/general`). A list has one test patcher per line (paths relative to --tests;
blank lines and # comments are skipped).
The errors of the Max console (Max writes them to its log) are printed under the results of the launch that posted them and saved in
console.tsv; they do not change a verdict (some tests post errors on purpose).
For each batch of tests it writes a small driver patcher that sends ``;test.master run <name>.maxtest ...``
(max-test runs them in sequence and records every assertion in an sqlite database), launches Max 9 (on macOS
through Launch Services), waits for Max's own log to say the run is complete, asks Max to quit through a UDP
message, and reads the database. A killed Max restores its previous session on the next launch: if Max does not
quit, the runner on Windows leaves it running, with the links in place, and stops (with --end-hung-max it ends the Max it started and goes on); on macOS it stops Max (first the polite
signal, a hard one after 15 s) and removes the recovery files once Max is gone. The recovery files are also removed before every
launch and after every quit: Max writes them while a test that ran out of time is still open, and would reopen that test beside
the next one, where both answer to the same global sends.

It temporarily links three packages into the Packages folder of Max 9 in Documents (symbolic links, junctions on
Windows; only those that are not already there, and it removes only what it created): Jamoma (this repository's
package), max-test, and JamomaIntegrationTests (the tests, and test.list.equals). A link that is already there is
used as it is, with a note if it leads somewhere else. It refuses to run while a Max 9 process is open.
Recovery files that Max has left before the run are moved to --out.
"""

import argparse
import json
import os
import pathlib
import re
import shutil
import socket
import sqlite3
import subprocess
import sys
import tempfile
import time

WINDOWS = sys.platform == "win32"


def _windows_documents() -> pathlib.Path:
    """The Documents folder as Windows has it (it may be in OneDrive)."""
    import ctypes
    buffer = ctypes.create_unicode_buffer(260)
    ctypes.windll.shell32.SHGetFolderPathW(None, 5, None, 0, buffer)  # 5: CSIDL_PERSONAL
    return pathlib.Path(buffer.value)


if WINDOWS:
    MAX_APP = r"C:\Program Files\Cycling '74\Max 9\Max.exe"
    MAX_PROCESS = "Max.exe"
    DB_PATH = ""  # in the max-test folder: see windows_database
    SUPPORT = pathlib.Path(os.environ["APPDATA"]) / "Cycling '74/Max 9"
    PACKAGES = _windows_documents() / "Max 9/Packages"
    MAX_TEST = pathlib.Path("C:/dev/max-test")
    QUIT_WAIT = 60
else:
    MAX_APP = "/Applications/Max 9/Max.app"
    MAX_PROCESS = "Max 9/Max.app/Contents/MacOS/Max"
    DB_PATH = "/Applications/Max 9/Macintosh HD--Applications-Max 9--maxtestresults.db3"
    SUPPORT = pathlib.Path.home() / "Library/Application Support/Cycling '74/Max 9"
    PACKAGES = pathlib.Path.home() / "Documents/Max 9/Packages"
    MAX_TEST = pathlib.Path.home() / "Developer/Jamoma/max-test"
    QUIT_WAIT = 30
QUIT_PORT = 7390
RNBO_WAIT = 120  # seconds after a launch on Windows after which Max is asked to quit also if its RNBO server has not connected


def test_name(path: str) -> str:
    """Returns the name max-test runs for a test patcher path: the file name without '.maxpat'."""
    base = pathlib.PurePosixPath(path).name
    if not base.endswith(".maxtest.maxpat"):
        raise ValueError(f"{path}: not a .maxtest.maxpat file")
    return base[: -len(".maxpat")]


def _box(box_id, text, inlets, outlets, x, y, maxclass="newobj"):
    """One box of a patcher dictionary."""
    return {"box": {"id": box_id, "maxclass": maxclass, "text": text, "numinlets": inlets, "numoutlets": outlets,
                    "outlettype": [""] * outlets, "patching_rect": [x, y, 200.0, 22.0]}}


def make_driver(names, quit_port=QUIT_PORT) -> dict:
    """Builds the driver patcher: runs the named tests as soon as test.master exists (polled every 50 ms by
    wait_for_master.js, not after a fixed delay) and quits Max when it receives /quit by UDP."""
    boxes = [
        _box("obj-1", "loadbang", 1, 1, 20.0, 20.0),
        _box("obj-2", "metro 50", 2, 1, 20.0, 50.0),
        _box("obj-7", "js wait_for_master.js test.master 400", 1, 2, 20.0, 80.0),
        _box("obj-3", ";test.master run " + " ".join(names), 2, 1, 20.0, 110.0, "message"),
        _box("obj-4", f"udpreceive {quit_port}", 1, 1, 320.0, 20.0),
        _box("obj-5", "route /quit", 1, 2, 320.0, 50.0),
        _box("obj-6", ";max quit", 2, 1, 320.0, 80.0, "message"),
    ]
    lines = [(1, 2), (2, 7), (7, 3)]
    lines += [(4, 5), (5, 6)]
    stop = {"patchline": {"source": ["obj-7", 1], "destination": ["obj-2", 0]}}  # the js stops the metro when it has found test.master
    return {"patcher": {"fileversion": 1, "appversion": {"major": 9, "minor": 0, "revision": 0, "architecture": "x64", "modernui": 1},
                        "classnamespace": "box", "rect": [100.0, 100.0, 640.0, 200.0], "boxes": boxes,
                        "lines": [{"patchline": {"source": [f"obj-{a}", 0], "destination": [f"obj-{b}", 0]}} for a, b in lines] + [stop]}}


def summarize(db_path, after_test_id, wanted) -> dict:
    """Reads the results database and returns {name: (status, detail)} for each wanted test name.

    Only rows with test_id above after_test_id count. A test that never started or never finished is TIMEOUT;
    a finished test with no assertions or any assertion other than 'Pass' is FAIL; otherwise PASS.
    """
    if not os.path.exists(db_path):
        return {name: ("TIMEOUT", "no results database") for name in wanted}
    result = {name: ("TIMEOUT", "did not start") for name in wanted}
    conn = sqlite3.connect(db_path)
    try:
        for test_id, name, finish in conn.execute("select test_id, test_name, test_finish from tests where test_id > ? order by test_id", (after_test_id,)):
            key = re.split(r"[/\\:]", str(name))[-1]  # a path of macOS, of Max (volume:/...) or of Windows
            key = key[: -len(".maxpat")] if key.endswith(".maxpat") else key
            if key not in result:
                continue
            if finish in (None, "", 0, "0"):
                result[key] = ("TIMEOUT", "did not finish")
                continue
            values = conn.execute("select assertion_name, assertion_value from assertions where test_id_ext = ?", (test_id,)).fetchall()
            failed = [n for n, v in values if v != "Pass"]
            if not values:
                result[key] = ("FAIL", "no assertions were recorded")
            elif failed:
                result[key] = ("FAIL", "failed: " + ", ".join(failed))
            else:
                result[key] = ("PASS", f"{len(values)} assertions")
    finally:
        conn.close()
    return result


def windows_database(max_exe, max_test) -> pathlib.Path:
    """Where max-test writes its results on Windows: in its own package folder, in a file named after the folder of Max."""
    folder = str(pathlib.PureWindowsPath(max_exe).parent.as_posix())
    return pathlib.Path(max_test) / (folder.replace(":", "-").replace("/", "-") + "--maxtestresults.db3")


def max_test_problem(folder):
    """Why max-test in this folder could not write its results on Windows, or None.

    It looks up its folder as the package 'max-test'; the package-info.json that its build writes names the package 'sampler'.
    """
    info = pathlib.Path(folder) / "package-info.json"
    try:
        name = json.loads(info.read_text(encoding="utf-8")).get("name")
    except (OSError, ValueError) as e:
        return f"cannot read {info} (is max-test built there?): {e}"
    if name != "max-test":
        return f"{info} names the package '{name}', so max-test cannot write its results; set \"name\" to \"max-test\" (docs/windows-setup.md)"
    return None


def missing_objects(log_text: str) -> list:
    """Returns the sorted object names that Max's log reports as 'No such object'."""
    return sorted(set(re.findall(r"\] ([^\s:]+): No such object", log_text)))


def console_errors(log_text: str) -> list:
    """Returns the errors of the Max console as Max's log has them (lines tagged `error]`), in order, each once with its count.

    The log does not say which object posted a message. Lines about missing objects are left out (see missing_objects).
    """
    counts = {}
    for message in re.findall(r"^\[[^\]\n]* error\] \[\d+\] (.*)$", log_text, re.MULTILINE):
        if "No such object" in message:
            continue
        counts[message] = counts.get(message, 0) + 1
    return [m if n == 1 else f"{m} ({n} times)" for m, n in counts.items()]


def run_complete(log_text: str) -> bool:
    """True once max-test has written 'integration tests complete' to Max's log."""
    return "integration tests complete" in log_text


def crashed_early(max_alive: bool, complete: bool, seconds_since_launch: float) -> bool:
    """True if Max is gone although the run did not complete (it has had 10 s to appear): a crash or an early quit."""
    return (not max_alive) and (not complete) and seconds_since_launch > 10


def should_abort(consecutive_crashes: int) -> bool:
    """True after two batches in a row in which Max disappeared, so a crashing build cannot keep relaunching Max."""
    return consecutive_crashes >= 2


def listed_in_tasklist(output: str) -> bool:
    """True if the output of `tasklist /FO CSV` has a row for Max (what it says when there is none depends on the language of Windows)."""
    return any(line.lower().startswith('"max.exe",') for line in output.splitlines())


def max_running() -> bool:
    """True while a Max 9 process exists (on Windows: any Max.exe)."""
    if WINDOWS:
        listing = subprocess.run(["tasklist", "/NH", "/FO", "CSV", "/FI", f"IMAGENAME eq {MAX_PROCESS}"], capture_output=True, text=True,
                                 errors="replace", check=True)
        return listed_in_tasklist(listing.stdout)
    return subprocess.run(["pgrep", "-f", MAX_PROCESS], capture_output=True).returncode == 0


launched_pid = None  # on Windows: the process id of the Max that launch() started last


def launch(path) -> None:
    """Opens a patcher in Max, starting Max if it is not running."""
    global launched_pid
    if WINDOWS:
        process = subprocess.Popen([MAX_APP, str(path)], stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
                         creationflags=subprocess.DETACHED_PROCESS | subprocess.CREATE_NEW_PROCESS_GROUP)
        launched_pid = process.pid
    else:
        subprocess.run(["open", "-a", MAX_APP, str(path)], check=True)


def last_test_id(db_path) -> int:
    """The highest test_id in the database, or 0 if there is no database yet."""
    if not os.path.exists(db_path):
        return 0
    conn = sqlite3.connect(db_path)
    try:
        return conn.execute("select coalesce(max(test_id), 0) from tests").fetchone()[0]
    except sqlite3.Error:
        return 0
    finally:
        conn.close()


def send_quit(port=QUIT_PORT) -> None:
    """Asks the driver patcher to quit Max, with the OSC message /quit."""
    packet = b"/quit\x00\x00\x00,\x00\x00\x00"
    socket.socket(socket.AF_INET, socket.SOCK_DGRAM).sendto(packet, ("127.0.0.1", port))


def ready_to_quit(log_text: str, seconds_since_launch: float) -> bool:
    """True once Max can be asked to quit.

    A Max on Windows that is asked to quit while its RNBO server is still starting can stay for ever, without a window: so not before the log
    says that the server has connected, or RNBO_WAIT seconds have passed (there may be no such server).
    """
    return not WINDOWS or "Max received node ws port" in log_text or seconds_since_launch >= RNBO_WAIT


def wait_until_quittable(launched: float) -> None:
    """Waits until the Max that was launched at `launched` can be asked to quit (see ready_to_quit), or is gone."""
    while not ready_to_quit(read_log(launched), time.time() - launched) and max_running():
        time.sleep(1)


def quit_max(end_hung: bool = False) -> bool:
    """Asks Max to quit and waits for it to be gone.

    If it stays: on macOS it is killed and its recovery files are removed (True); on Windows it is left alone (False), for the user to quit,
    unless `end_hung` is true: then the process that launch() started, and its child processes, are ended. No other Max is ever ended.
    Max on Windows keeps a recovery workspace also when it quits cleanly, and would open its patchers (the driver) again at the next start:
    it is removed.
    """
    send_quit()
    for _ in range(QUIT_WAIT):
        if not max_running():
            if WINDOWS:
                clear_recovery()
            return True
        time.sleep(1)
    if WINDOWS:
        if not end_hung or launched_pid is None:
            return False
        print(f"    note: Max did not quit; ending the Max this run started (process {launched_pid})", flush=True)
        subprocess.run(["taskkill", "/PID", str(launched_pid), "/T", "/F"])
        for _ in range(QUIT_WAIT):
            if not max_running():
                clear_recovery()
                return True
            time.sleep(1)
        return False
    terminate_max(max_running, lambda force: subprocess.run(["pkill", "-9" if force else "-TERM", "-f", MAX_PROCESS]), time.sleep, clear_recovery)
    return True


def terminate_max(running, kill, sleep, clear, wait=15) -> None:
    """Stops a Max that did not quit, and only then removes its recovery files.

    Max writes its recovery workspace while it shuts down, which with audio running takes seconds: a file removed too early is written again, and the next
    Max restores the test that was killed beside the next one (both answer to the same global sends, so the next test can fail). First the polite signal,
    then, if Max is still there after `wait` seconds, a hard one. `running`, `kill(force)`, `sleep(seconds)` and `clear()` are passed in so that this can be tested.
    """
    if running():
        kill(False)
        for _ in range(wait):
            if not running():
                break
            sleep(1)
        else:
            kill(True)
            for _ in range(wait):
                if not running():
                    break
                sleep(1)
    clear()


def read_log(newer_than: float = 0.0, path=None) -> str:
    """The text of Max's current log file; empty if it was last written before `newer_than` (the log of an earlier launch, before Max starts a new one)."""
    log = path if path is not None else SUPPORT / "Logs/Max.log"
    try:
        if log.stat().st_mtime < newer_than:
            return ""
        return log.read_text(encoding="utf-8", errors="replace")
    except OSError:
        return ""


def clear_recovery(keep=None) -> None:
    """Removes Max's crash-recovery workspace files, which Max would restore (and run) on the next launch; with `keep`, moves them to that folder."""
    for f in (SUPPORT / "Crash Recovery").glob("maxworkspace-*.txt"):
        if keep is None:
            f.unlink()
        else:
            pathlib.Path(keep).mkdir(parents=True, exist_ok=True)
            shutil.move(str(f), str(pathlib.Path(keep) / f.name))


def progress_bar(done: int, total: int, width: int = 30) -> str:
    """A text progress bar such as '[=====>        ]  12/82' for done of total tests."""
    total = max(total, 1)
    filled = min(width, width * done // total)
    head = ">" if filled < width else "="
    return "[" + "=" * max(filled - 1, 0) + (head if filled else "") + " " * (width - filled) + f"] {done:>3}/{total}"


def needs_isolated_rerun(results: dict) -> list:
    """The names of the tests that did not pass in a batch run; each is run again alone, and that result counts."""
    return [name for name, (status, _detail) in results.items() if status != "PASS"]


def read_set(path) -> list:
    """Reads the test list: one path per line, skipping blank lines and # comments."""
    lines = [l.strip() for l in pathlib.Path(path).read_text(encoding="utf-8").splitlines()]
    return [l for l in lines if l and not l.startswith("#")]


MODULAR = pathlib.PurePosixPath("JamomaIntegrationTests/patchers/tests/Modular")


def find_tests(tests_root, folders=()) -> list:
    """Finds the tests below Modular/ in the tests folder: every `*.maxtest.maxpat` (in the given folders of Modular, or everywhere if there are none).

    Returns the paths relative to the tests folder, sorted. A folder that does not exist is an error (ValueError).
    """
    root = pathlib.Path(tests_root)
    found = []
    for folder in (folders or [""]):
        base = root / MODULAR / folder
        if not base.is_dir():
            raise ValueError(f"no test folder {MODULAR / folder} in {root}")
        found += [f.relative_to(root).as_posix() for f in base.rglob("*.maxtest.maxpat")]
    return sorted(set(found))


class Links:
    """Temporary links in Max's Packages folder (symbolic links, junctions on Windows); only links this object created are removed again."""

    def __init__(self, packages=None):
        self.packages = pathlib.Path(packages) if packages is not None else PACKAGES
        self.created = []

    def add(self, name, target):
        """Links `name` to the folder `target`. What is already there under that name is left; returns a note if it is not that folder."""
        link = self.packages / name
        target = pathlib.Path(os.path.abspath(target))
        if os.path.lexists(link):
            there = os.path.realpath(link)
            if os.path.normcase(there) == os.path.normcase(os.path.realpath(target)):
                return None
            return f"{link} is already there and leads to {there}, not to {target}: using what is there"
        if not target.is_dir():
            raise ValueError(f"cannot link {name}: there is no folder {target}")
        if WINDOWS:
            import _winapi
            _winapi.CreateJunction(str(target), str(link))  # a symbolic link would need administrator rights or developer mode
        else:
            os.symlink(str(target), link)
        self.created.append(link)
        return None

    def remove(self):
        for link in self.created:
            if WINDOWS:
                if os.path.isjunction(link):
                    os.rmdir(link)  # removes the junction, not what it leads to
            elif link.is_symlink():
                link.unlink()
        self.created = []


def run_batch(names, workdir, per_test_timeout, db_path, end_hung=False) -> tuple:
    """Launches Max once for the given test names; returns ({name: (status, detail)}, crashed, the console errors of the launch,
    stuck: True if Max is still running because it did not quit)."""
    before = last_test_id(db_path)
    patch = pathlib.Path(workdir) / "driver.maxpat"
    patch.write_text(json.dumps(make_driver(names)), encoding="utf-8")
    clear_recovery()  # a recovery file that a killed Max wrote late would open the killed test beside this one
    launched = time.time()
    launch(patch)
    deadline = launched + per_test_timeout * len(names) + 15
    crashed = False
    while time.time() < deadline and not run_complete(read_log(launched)):
        if crashed_early(max_running(), run_complete(read_log(launched)), time.time() - launched):
            crashed = True
            break
        time.sleep(1)
    wait_until_quittable(launched)
    log = read_log(launched)
    stuck = not quit_max(end_hung)
    if not stuck:
        clear_recovery()  # also after a quit that was not a kill: Max writes its workspace while a timed-out test is still open, and would reopen it for the next launch (or for you)
    results = summarize(db_path, before, names)
    if crashed:
        results = {n: (s, d + "; Max exited before the test finished (crash?)") if s != "PASS" else (s, d) for n, (s, d) in results.items()}
        clear_recovery()
    gaps = missing_objects(log)
    if gaps:
        results = {n: (s, d + ("; missing objects: " + ", ".join(gaps) if s != "PASS" else "")) for n, (s, d) in results.items()}
    return results, crashed, console_errors(log), stuck


def main() -> int:
    """Command line entry point. Returns 0 if every test passed."""
    sys.stdout.reconfigure(errors="replace")  # a Windows console cannot show every character of a Max error
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--list", type=pathlib.Path, help="a file that names the tests to run, one path a line")
    p.add_argument("--dir", action="append", default=[], metavar="FOLDER", help="run the tests in this folder of Modular/ (repeat for more)")
    p.add_argument("--all", action="store_true", help="run every test of the tree")
    p.add_argument("--tests", "--old", dest="tests", type=pathlib.Path, default=pathlib.Path(__file__).resolve().parents[2] / "tests/integration",
                   help="folder that holds the JamomaIntegrationTests package; the paths are relative to it (default: tests/integration)")
    p.add_argument("--out", required=True, type=pathlib.Path, help="folder for results.tsv")
    p.add_argument("--max-test", type=pathlib.Path, default=MAX_TEST, help=f"the built max-test package (default: {MAX_TEST})")
    p.add_argument("--package", type=pathlib.Path, default=pathlib.Path(__file__).resolve().parents[2] / "package/Jamoma")
    p.add_argument("--per-launch", type=int, default=1, help="tests per Max launch (1 isolates crashes)")
    p.add_argument("--fast", type=int, metavar="N", help="quick mode: N tests per Max launch, then every test that did not pass is run again alone "
                   "in a fresh Max and that result counts. Faster, with the same verdict for failures; run without --fast before a merge, "
                   "because a pass in a shared session could in principle depend on what ran before it")
    p.add_argument("--end-hung-max", action="store_true", help="Windows: end a Max that does not quit, if this run started it, and go on; "
                   "without this the run stops there (for runs nobody watches)")
    p.add_argument("--timeout", type=int, default=60, help="seconds per test")
    args = p.parse_args()

    if max_running():
        print("FAIL: Max 9 is already running; quit it first", file=sys.stderr)
        return 2
    if not (args.list or args.dir or args.all):
        p.error("say which tests to run: --all, --dir <folder> or --list <file>")
    try:
        paths = read_set(args.list) if args.list else []
        if args.all or args.dir:
            paths += find_tests(args.tests, [] if args.all else args.dir)
    except ValueError as e:
        print(f"FAIL: {e}", file=sys.stderr)
        return 2
    names = {test_name(path): path for path in paths}
    args.out.mkdir(parents=True, exist_ok=True)
    clear_recovery(keep=args.out / "recovery-before-run")
    links = Links()
    rows = []
    console_lines = []
    crashes = 0
    stuck = False
    work = tempfile.mkdtemp()
    try:
        wanted = [("Jamoma", args.package), ("max-test", args.max_test)]
        if (args.tests / "JamomaIntegrationTests").is_dir():
            wanted.append(("JamomaIntegrationTests", args.tests / "JamomaIntegrationTests"))
        for link_name, target in wanted:
            note = links.add(link_name, target)
            if note:
                print(f"note: {note}", flush=True)
        db_path = DB_PATH
        if WINDOWS:
            used = pathlib.Path(os.path.realpath(links.packages / "max-test"))  # what Max uses, which may be a link that was there before
            problem = max_test_problem(used)
            if problem:
                raise ValueError(problem)
            db_path = windows_database(MAX_APP, used)
        ordered = list(names)
        step = args.fast or args.per_launch
        for i in range(0, len(ordered), step):
            batch = ordered[i:i + step]
            results, crashed, errors, stuck = run_batch(batch, work, args.timeout, db_path, args.end_hung_max)
            if args.fast:
                for name in needs_isolated_rerun(results):
                    if stuck:
                        break
                    again, alone_crashed, alone_errors, stuck = run_batch([name], work, args.timeout, db_path, args.end_hung_max)
                    results[name] = again[name]
                    crashed = crashed or alone_crashed
                    errors += [f"{names[name]} alone: {e}" for e in alone_errors]
            for name, (status, detail) in results.items():
                rows.append((names[name], status, detail))
                print(f"{progress_bar(len(rows), len(ordered))} {status:8} {names[name]}  {detail}", flush=True)
            for message in errors:
                label = "console" if len(batch) == 1 else f"console (one of these {len(batch)} tests)"
                print(f"    {label}: {message}", flush=True)
                console_lines.append(f"{names[batch[0]] if len(batch) == 1 else 'batch of ' + str(len(batch))}\t{message}\n")
            if stuck:
                print("ABORT: Max did not quit; it is left running. Quit it by hand (do not end the process), then run again. "
                      f"The links this run made stay until then: {', '.join(str(l) for l in links.created) or 'none'}", file=sys.stderr)
                break
            crashes = crashes + 1 if crashed else 0
            if should_abort(crashes):
                print("ABORT: Max disappeared in two batches in a row; not launching it again. Check the crash reports.", file=sys.stderr)
                break
    except ValueError as e:
        print(f"FAIL: {e}", file=sys.stderr)
        return 2
    finally:
        if not stuck:  # a running Max still uses the packages and has the driver patcher open
            links.remove()
            shutil.rmtree(work, ignore_errors=True)
    (args.out / "results.tsv").write_text("".join(f"{a}\t{b}\t{c}\n" for a, b, c in rows), encoding="utf-8")
    (args.out / "console.tsv").write_text("".join(console_lines), encoding="utf-8")
    passed = sum(1 for _, s, _ in rows if s == "PASS")
    print(f"{passed} of {len(rows)} passed")
    return 0 if passed == len(rows) and not stuck else 1


if __name__ == "__main__":
    sys.exit(main())
