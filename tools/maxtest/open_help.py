#!/usr/bin/env python3
# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""Opens help patchers in Max 9 and reports every object Max could not create.

    open_help.py package/Jamoma/help/j.parameter.maxhelp ...

Launches Max once with a driver patcher that quits when it receives /quit by UDP, opens each help patcher in it
(on macOS through Launch Services), waits, reads Max's log for 'No such object' and error lines, then quits Max. Uses the
helpers of run_maxtests.py (which says what happens to a Max that does not quit) and its temporary package link for
Jamoma. Exit status 0 if nothing was missing.
"""

import json
import pathlib
import shutil
import sys
import tempfile
import time

import run_maxtests as r


def quit_driver() -> dict:
    """The driver patcher without the test run: it only quits Max on /quit."""
    driver = r.make_driver([])
    boxes = [b for b in driver["patcher"]["boxes"] if b["box"]["id"] not in ("obj-2", "obj-3")]
    kept = {b["box"]["id"] for b in boxes}
    lines = [l for l in driver["patcher"]["lines"] if {l["patchline"]["source"][0], l["patchline"]["destination"][0]} <= kept]
    boxes = [b for b in boxes if b["box"]["id"] not in ("obj-1", "obj-7")]  # nothing left for them to start
    lines = [l for l in lines if l["patchline"]["source"][0] not in ("obj-1", "obj-7")]
    driver["patcher"]["boxes"], driver["patcher"]["lines"] = boxes, lines
    return driver


def error_lines(log_text: str) -> list:
    """The log lines that are errors (Max writes them as '[time error] ...')."""
    return [l.split("] ", 2)[-1] for l in log_text.splitlines() if " error]" in l]


def new_log_text(log_text: str, length_before: int) -> str:
    """What Max's log says about a file that has just been opened in the running Max, given the log and its length before.

    On macOS the log has grown. On Windows the file is handed over by a second start of Max.exe, which begins Max.log anew.
    """
    return log_text if r.WINDOWS else log_text[length_before:]


def main(argv) -> int:
    """Opens the help files named in argv; returns 0 if every object was created and no error was logged."""
    sys.stdout.reconfigure(errors="replace")
    files = [pathlib.Path(a).resolve() for a in argv]
    if not files:
        print(__doc__)
        return 2
    if r.max_running():
        print("FAIL: Max 9 is already running; quit it first", file=sys.stderr)
        return 2
    recovery = pathlib.Path(tempfile.gettempdir()) / "jamoma-max-recovery"
    r.clear_recovery(keep=recovery)  # what Max left before this run is kept there
    links = r.Links()
    problems = 0
    stuck = False
    work = tempfile.mkdtemp()
    try:
        note = links.add("Jamoma", pathlib.Path(__file__).resolve().parents[2] / "package/Jamoma")
        if note:
            print(f"note: {note}", flush=True)
        driver = pathlib.Path(work) / "driver.maxpat"
        driver.write_text(json.dumps(quit_driver()), encoding="utf-8")
        launched = time.time()
        r.launch(driver)
        time.sleep(12)
        for f in files:
            before = len(r.read_log())
            r.launch(f)
            time.sleep(6)
            new = new_log_text(r.read_log(), before)
            missing = r.missing_objects(new)
            errors = [e for e in error_lines(new) if "No such object" not in e]
            status = "OK" if not missing and not errors else "FAIL"
            problems += status == "FAIL"
            print(f"{status:5} {f.name}" + (f"  missing: {', '.join(missing)}" if missing else "") + "".join(f"\n        {e}" for e in errors[:5]), flush=True)
        r.wait_until_quittable(launched)
        stuck = not r.quit_max()
        if stuck:
            problems += 1
            print("FAIL: Max did not quit; it is left running. Quit it by hand (do not end the process). "
                  f"The links this run made stay until then: {', '.join(str(l) for l in links.created) or 'none'}", file=sys.stderr)
        else:
            r.clear_recovery()
    finally:
        if not stuck:
            links.remove()
            shutil.rmtree(work, ignore_errors=True)
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
