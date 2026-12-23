# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""Tests for the max-test runner's pure parts (driver patcher, result summary, log parsing)."""

import json
import sqlite3
import tempfile
import unittest
import pathlib
import os
from unittest import mock

import open_help
import run_maxtests as rm


def make_db(path, tests, assertions):
    """Creates a results database like max-test's: tests(test_id, test_name, test_start, test_finish) and
    assertions(test_id_ext, assertion_name, assertion_value)."""
    c = sqlite3.connect(path)
    c.execute("create table tests (test_id integer primary key, test_name text, test_start text, test_finish text)")
    c.execute("create table assertions (assertion_id integer primary key, test_id_ext integer, assertion_name text, assertion_value text)")
    for tid, name, finish in tests:
        c.execute("insert into tests values (?,?,?,?)", (tid, name, "t0", finish))
    for tid, name, value in assertions:
        c.execute("insert into assertions (test_id_ext, assertion_name, assertion_value) values (?,?,?)", (tid, name, value))
    c.commit()
    c.close()


class DriverPatchTests(unittest.TestCase):
    def texts(self, patch):
        return [b["box"].get("text", "") for b in patch["patcher"]["boxes"]]

    def test_driver_runs_the_named_tests_in_one_message(self):
        patch = rm.make_driver(["a.maxtest", "b.maxtest"], quit_port=7390)
        self.assertIn(";test.master run a.maxtest b.maxtest", self.texts(patch))

    def test_driver_listens_for_a_quit_message(self):
        patch = rm.make_driver(["a.maxtest"], quit_port=7390)
        texts = self.texts(patch)
        self.assertIn("udpreceive 7390", texts)
        self.assertIn(";max quit", texts)

    def test_driver_polls_for_the_framework_instead_of_a_fixed_delay(self):
        texts = self.texts(rm.make_driver(["a.maxtest"], quit_port=7390))
        self.assertFalse([t for t in texts if t.startswith("delay")])
        self.assertTrue([t for t in texts if t.startswith("js wait_for_master.js")])

    def test_driver_patch_is_valid_json(self):
        json.dumps(rm.make_driver(["a.maxtest"], quit_port=7390))


class SummaryTests(unittest.TestCase):
    def run_summary(self, tests, assertions, wanted):
        with tempfile.TemporaryDirectory() as d:
            db = f"{d}/r.db3"
            make_db(db, tests, assertions)
            return rm.summarize(db, after_test_id=0, wanted=wanted)

    def test_all_passing_assertions_pass(self):
        r = self.run_summary([(1, "HD:/x/a.maxtest.maxpat", "t1")], [(1, "x", "Pass"), (1, "y", "Pass")], ["a.maxtest"])
        self.assertEqual(r["a.maxtest"][0], "PASS")

    def test_a_failing_assertion_fails_and_is_named(self):
        r = self.run_summary([(1, "HD:/x/a.maxtest.maxpat", "t1")], [(1, "good", "Pass"), (1, "Jamoma/bad", "Fail")], ["a.maxtest"])
        self.assertEqual(r["a.maxtest"][0], "FAIL")
        self.assertIn("Jamoma/bad", r["a.maxtest"][1])

    def test_no_assertions_is_a_fail(self):
        r = self.run_summary([(1, "HD:/x/a.maxtest.maxpat", "t1")], [], ["a.maxtest"])
        self.assertEqual(r["a.maxtest"][0], "FAIL")
        self.assertIn("no assertions", r["a.maxtest"][1])

    def test_test_that_never_started_is_a_timeout(self):
        r = self.run_summary([], [], ["a.maxtest"])
        self.assertEqual(r["a.maxtest"][0], "TIMEOUT")

    def test_test_that_never_finished_is_a_timeout(self):
        r = self.run_summary([(1, "HD:/x/a.maxtest.maxpat", "0")], [(1, "x", "Pass")], ["a.maxtest"])
        self.assertEqual(r["a.maxtest"][0], "TIMEOUT")

    def test_rows_from_an_earlier_run_are_ignored(self):
        with tempfile.TemporaryDirectory() as d:
            db = f"{d}/r.db3"
            make_db(db, [(1, "HD:/x/a.maxtest.maxpat", "t1")], [(1, "x", "Pass")])
            r = rm.summarize(db, after_test_id=1, wanted=["a.maxtest"])
        self.assertEqual(r["a.maxtest"][0], "TIMEOUT")


class FindTestsTests(unittest.TestCase):
    """find_tests: the tests of a tree, or of some of its folders."""

    def make_tree(self, root):
        """Makes a small tree of tests and returns its root."""
        import pathlib
        for rel in ["j.model/j_model_a.maxtest.maxpat", "j.model/sub/j_model_b.maxtest.maxpat", "j.ui/j_ui_c.maxtest.maxpat", "j.ui/helper.maxpat"]:
            f = pathlib.Path(root) / rm.MODULAR / rel
            f.parent.mkdir(parents=True, exist_ok=True)
            f.write_text("{}")
        return root

    def test_all_tests_are_found_and_helpers_are_not(self):
        with tempfile.TemporaryDirectory() as root:
            found = rm.find_tests(self.make_tree(root))
            self.assertEqual([rm.test_name(f) for f in found], ["j_model_a.maxtest", "j_model_b.maxtest", "j_ui_c.maxtest"])

    def test_a_folder_gives_its_tests_with_those_of_its_subfolders(self):
        with tempfile.TemporaryDirectory() as root:
            found = rm.find_tests(self.make_tree(root), ["j.model"])
            self.assertEqual([rm.test_name(f) for f in found], ["j_model_a.maxtest", "j_model_b.maxtest"])

    def test_paths_are_relative_to_the_tests_folder(self):
        with tempfile.TemporaryDirectory() as root:
            found = rm.find_tests(self.make_tree(root), ["j.ui"])
            self.assertEqual(found, [str(rm.MODULAR / "j.ui/j_ui_c.maxtest.maxpat")])

    def test_an_unknown_folder_is_an_error(self):
        with tempfile.TemporaryDirectory() as root:
            with self.assertRaises(ValueError):
                rm.find_tests(self.make_tree(root), ["j.nothing"])


class LogTests(unittest.TestCase):
    def test_missing_objects_are_collected_from_the_log(self):
        text = "\n".join([
            "[2026-11-21 18:34:33.288 error] [1] j.parameter: No such object",
            "[2026-11-21 18:34:33.289 info] [1] something else",
            "[2026-11-21 18:34:33.290 error] [1] j.parameter: No such object",
            "[2026-11-21 18:34:33.291 error] [1] j.model: No such object",
        ])
        self.assertEqual(rm.missing_objects(text), ["j.model", "j.parameter"])

    def test_log_without_errors_has_no_missing_objects(self):
        self.assertEqual(rm.missing_objects("[x info] [1] all fine"), [])

    def test_completion_line_is_detected(self):
        self.assertTrue(rm.run_complete("[x info] [1] integration tests complete"))
        self.assertFalse(rm.run_complete("[x info] [1] startup"))


class ConsoleErrorTests(unittest.TestCase):
    def test_console_errors_are_the_error_lines_without_their_prefix(self):
        text = ("[2026-11-26 18:14:35.000000 info] [1] rnbo: args=[error]\n"
                "[2026-11-26 18:14:36.147476 error] [16263689] nonesuch is not a function (see function/library)\n"
                "[2026-11-26 18:14:36.200000 error] [16263689] expr: syntax error 1e30\n"
                "[2026-11-26 18:14:37.000000 info] [1] all fine\n")
        self.assertEqual(rm.console_errors(text), ["nonesuch is not a function (see function/library)", "expr: syntax error 1e30"])

    def test_a_repeated_error_is_listed_once_with_its_count(self):
        line = "[2026-11-26 18:14:36.1 error] [1] same thing\n"
        self.assertEqual(rm.console_errors(line * 3), ["same thing (3 times)"])

    def test_missing_objects_are_not_listed_twice(self):
        text = "[2026-11-26 18:14:36.1 error] [1] j.cue: No such object\n"
        self.assertEqual(rm.console_errors(text), [])

    def test_no_errors_give_an_empty_list(self):
        self.assertEqual(rm.console_errors("[x info] [1] fine"), [])


class ReadLogTests(unittest.TestCase):
    def test_the_log_of_an_earlier_launch_counts_as_empty(self):
        with tempfile.TemporaryDirectory() as d:
            log = pathlib.Path(d) / "Max.log"
            log.write_text("integration tests complete")
            os.utime(log, (1000.0, 1000.0))
            self.assertEqual(rm.read_log(newer_than=2000.0, path=log), "")

    def test_the_log_written_after_the_launch_is_read(self):
        with tempfile.TemporaryDirectory() as d:
            log = pathlib.Path(d) / "Max.log"
            log.write_text("new run")
            os.utime(log, (3000.0, 3000.0))
            self.assertEqual(rm.read_log(newer_than=2000.0, path=log), "new run")

    def test_a_missing_log_is_empty(self):
        self.assertEqual(rm.read_log(newer_than=0.0, path=pathlib.Path("/nonexistent/Max.log")), "")


class CrashTests(unittest.TestCase):
    def test_max_gone_before_completion_is_a_crash(self):
        self.assertTrue(rm.crashed_early(max_alive=False, complete=False, seconds_since_launch=30))

    def test_max_not_yet_started_is_not_a_crash(self):
        self.assertFalse(rm.crashed_early(max_alive=False, complete=False, seconds_since_launch=3))

    def test_max_gone_after_completion_is_fine(self):
        self.assertFalse(rm.crashed_early(max_alive=False, complete=True, seconds_since_launch=30))

    def test_running_max_is_not_a_crash(self):
        self.assertFalse(rm.crashed_early(max_alive=True, complete=False, seconds_since_launch=300))

    def test_two_crashes_in_a_row_abort_the_run(self):
        self.assertFalse(rm.should_abort(1))
        self.assertTrue(rm.should_abort(2))


class NameTests(unittest.TestCase):
    def test_test_name_is_the_file_name_without_maxpat(self):
        self.assertEqual(rm.test_name("JamomaIntegrationTests/patchers/tests/Modular/j.parameter/a/x_y.maxtest.maxpat"), "x_y.maxtest")

    def test_non_test_files_are_rejected(self):
        with self.assertRaises(ValueError):
            rm.test_name("Jamoma/help/j.send.maxhelp")


class FastModeTests(unittest.TestCase):
    def test_only_tests_that_did_not_pass_are_rerun(self):
        results = {"a": ("PASS", "1"), "b": ("FAIL", "x"), "c": ("TIMEOUT", "y")}
        self.assertEqual(rm.needs_isolated_rerun(results), ["b", "c"])


class WindowsTests(unittest.TestCase):
    def test_a_test_recorded_with_a_windows_path_is_recognised(self):
        with tempfile.TemporaryDirectory() as d:
            db = f"{d}/r.db3"
            make_db(db, [(1, r"C:\x\a.maxtest.maxpat", "t1")], [(1, "x", "Pass")])
            r = rm.summarize(db, after_test_id=0, wanted=["a.maxtest"])
        self.assertEqual(r["a.maxtest"][0], "PASS")

    def test_max_is_found_in_the_process_list(self):
        self.assertTrue(rm.listed_in_tasklist('"Max.exe","10516","Console","1","512,000 K"\n'))

    def test_a_process_list_without_max_is_not_max(self):
        self.assertFalse(rm.listed_in_tasklist("INFO: No tasks are running which match the specified criteria.\n"))

    def quit_a_max_that_stays(self, windows):
        """Runs quit_max against a Max that never quits; returns (result, the commands run, whether recovery files were cleared)."""
        with mock.patch.object(rm, "WINDOWS", windows), mock.patch.object(rm, "max_running", return_value=True), \
                mock.patch.object(rm, "send_quit"), mock.patch.object(rm.time, "sleep"), \
                mock.patch.object(rm.subprocess, "run") as run, mock.patch.object(rm, "clear_recovery") as clear:
            result = rm.quit_max()
        return result, run.call_args_list, clear.called

    def test_on_windows_a_max_that_does_not_quit_is_left_alone(self):
        self.assertEqual(self.quit_a_max_that_stays(windows=True), (False, [], False))

    def end_a_hung_max(self, pid, running):
        """Runs quit_max(end_hung=True) on Windows. `pid` is the process the runner started (or None), `running` what max_running() answers,
        in turn; the last answer stays. Returns (result, the commands run, whether recovery files were cleared)."""
        answers = iter(running)
        with mock.patch.object(rm, "WINDOWS", True), mock.patch.object(rm, "max_running", lambda: next(answers, running[-1])), \
                mock.patch.object(rm, "send_quit"), mock.patch.object(rm.time, "sleep"), mock.patch.object(rm, "launched_pid", pid), \
                mock.patch.object(rm.subprocess, "run") as run, mock.patch.object(rm, "clear_recovery") as clear:
            result = rm.quit_max(end_hung=True)
        return result, [c.args[0] for c in run.call_args_list], clear.called

    def test_when_asked_to_the_hung_max_that_was_started_is_ended_by_its_process_id(self):
        running = [True] * rm.QUIT_WAIT + [False]
        self.assertEqual(self.end_a_hung_max(4321, running), (True, [["taskkill", "/PID", "4321", "/T", "/F"]], True))

    def test_a_max_the_runner_did_not_start_is_never_ended(self):
        self.assertEqual(self.end_a_hung_max(None, [True]), (False, [], False))

    def test_a_max_that_survives_being_ended_is_left_alone(self):
        result, commands, cleared = self.end_a_hung_max(4321, [True])
        self.assertEqual((result, len(commands), cleared), (False, 1, False))

    def test_on_macos_a_max_that_does_not_quit_is_killed_and_its_recovery_files_removed(self):
        result, commands, cleared = self.quit_a_max_that_stays(windows=False)
        self.assertEqual((result, commands[0].args[0][0], cleared), (True, "pkill", True))


class CleanQuitTests(unittest.TestCase):
    def quit_a_max_that_goes(self, windows):
        """Runs quit_max against a Max that quits at once; returns (result, whether recovery files were cleared)."""
        with mock.patch.object(rm, "WINDOWS", windows), mock.patch.object(rm, "max_running", return_value=False), \
                mock.patch.object(rm, "send_quit"), mock.patch.object(rm, "clear_recovery") as clear:
            result = rm.quit_max()
        return result, clear.called

    def test_on_windows_the_workspace_that_max_keeps_after_quitting_is_removed(self):
        self.assertEqual(self.quit_a_max_that_goes(windows=True), (True, True))

    def test_on_macos_a_clean_quit_removes_nothing(self):
        self.assertEqual(self.quit_a_max_that_goes(windows=False), (True, False))


class OpenedFileLogTests(unittest.TestCase):
    """open_help.new_log_text: what the log holds about a file opened in a running Max."""

    def test_on_macos_it_is_what_was_added_to_the_log(self):
        with mock.patch.object(rm, "WINDOWS", False):
            self.assertEqual(open_help.new_log_text("start\nnew\n", 6), "new\n")

    def test_on_windows_it_is_the_whole_log_which_the_opening_began_anew(self):
        with mock.patch.object(rm, "WINDOWS", True):
            self.assertEqual(open_help.new_log_text("new\n", 6000), "new\n")


class QuitTimeTests(unittest.TestCase):
    """When Max on Windows can be asked to quit: a quit while its RNBO server is still starting can leave it hanging."""

    STARTING = "[x info] [1] Max: starting maxdb update (schema version 9.1.1a)\n[x info] [1] integration tests complete\n"
    STARTED = STARTING + "[x info] [2] Max received node ws port 56227\n"

    def test_on_windows_not_before_the_rnbo_server_has_connected(self):
        with mock.patch.object(rm, "WINDOWS", True):
            self.assertFalse(rm.ready_to_quit(self.STARTING, seconds_since_launch=12))

    def test_on_windows_once_the_rnbo_server_has_connected(self):
        with mock.patch.object(rm, "WINDOWS", True):
            self.assertTrue(rm.ready_to_quit(self.STARTED, seconds_since_launch=15))

    def test_on_windows_after_a_while_also_without_an_rnbo_server(self):
        with mock.patch.object(rm, "WINDOWS", True):
            self.assertTrue(rm.ready_to_quit(self.STARTING, seconds_since_launch=rm.RNBO_WAIT))

    def test_on_macos_at_once(self):
        with mock.patch.object(rm, "WINDOWS", False):
            self.assertTrue(rm.ready_to_quit(self.STARTING, seconds_since_launch=3))


class DatabaseTests(unittest.TestCase):
    def test_on_windows_the_database_is_in_max_test_and_named_after_the_folder_of_max(self):
        found = rm.windows_database(r"C:\Program Files\Cycling '74\Max 9\Max.exe", pathlib.Path("C:/dev/max-test"))
        self.assertEqual(found, pathlib.Path("C:/dev/max-test/C--Program Files-Cycling '74-Max 9--maxtestresults.db3"))

    def test_without_a_database_no_test_has_run_and_none_is_made(self):
        with tempfile.TemporaryDirectory() as d:
            db = pathlib.Path(d) / "r.db3"
            r = rm.summarize(db, after_test_id=0, wanted=["a.maxtest"])
            self.assertEqual(r["a.maxtest"], ("TIMEOUT", "no results database"))
            self.assertFalse(db.exists())

    def package(self, name):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        (pathlib.Path(temp.name) / "package-info.json").write_text(json.dumps({"name": name}))
        return pathlib.Path(temp.name)

    def test_a_max_test_package_of_another_name_is_a_problem(self):
        self.assertIn("sampler", rm.max_test_problem(self.package("sampler")))

    def test_a_max_test_package_named_max_test_is_fine(self):
        self.assertIsNone(rm.max_test_problem(self.package("max-test")))

    def test_a_folder_without_package_info_is_a_problem(self):
        with tempfile.TemporaryDirectory() as d:
            self.assertIn("package-info.json", rm.max_test_problem(pathlib.Path(d)))


class LinkTests(unittest.TestCase):
    """The temporary links in the Packages folder: symbolic links, junctions on Windows."""

    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = pathlib.Path(temp.name)
        self.packages = self.root / "Packages"
        self.target = self.root / "target"
        self.packages.mkdir()
        self.target.mkdir()
        (self.target / "file.txt").write_text("keep")

    def test_a_link_gives_the_target_and_removing_it_keeps_the_target(self):
        links = rm.Links(self.packages)
        links.add("pkg", self.target)
        self.assertEqual((self.packages / "pkg/file.txt").read_text(), "keep")
        links.remove()
        self.assertFalse(os.path.lexists(self.packages / "pkg"))
        self.assertEqual((self.target / "file.txt").read_text(), "keep")

    def test_a_link_that_was_there_before_is_not_removed(self):
        first = rm.Links(self.packages)
        first.add("pkg", self.target)
        self.addCleanup(first.remove)
        second = rm.Links(self.packages)
        second.add("pkg", self.target)
        second.remove()
        self.assertTrue(os.path.lexists(self.packages / "pkg"))

    def test_a_link_to_another_place_is_left_and_reported(self):
        other = self.root / "other"
        other.mkdir()
        first = rm.Links(self.packages)
        first.add("pkg", other)
        self.addCleanup(first.remove)
        note = rm.Links(self.packages).add("pkg", self.target)
        self.assertIn("pkg", note)
        self.assertIn("other", note)

    def test_a_missing_target_is_an_error(self):
        with self.assertRaises(ValueError):
            rm.Links(self.packages).add("pkg", self.root / "nothing")


class RecoveryTests(unittest.TestCase):
    def test_recovery_files_can_be_moved_aside_instead_of_deleted(self):
        with tempfile.TemporaryDirectory() as d:
            support, keep = pathlib.Path(d) / "support", pathlib.Path(d) / "keep"
            (support / "Crash Recovery").mkdir(parents=True)
            (support / "Crash Recovery/maxworkspace-1.txt").write_text("session")
            with mock.patch.object(rm, "SUPPORT", support):
                rm.clear_recovery(keep=keep)
            self.assertFalse((support / "Crash Recovery/maxworkspace-1.txt").exists())
            self.assertEqual((keep / "maxworkspace-1.txt").read_text(), "session")


class ProgressBarTests(unittest.TestCase):
    def test_bar_shows_fraction_and_counts(self):
        self.assertEqual(rm.progress_bar(0, 4, 8), "[        ]   0/4")
        self.assertEqual(rm.progress_bar(2, 4, 8), "[===>    ]   2/4")
        self.assertEqual(rm.progress_bar(4, 4, 8), "[========]   4/4")


class TerminateMaxTests(unittest.TestCase):
    """terminate_max: a Max that did not quit is stopped, and its recovery files are removed only once it is really gone (it writes them while it shuts down)."""

    def run_it(self, polls_running, kill_works=True):
        """Runs terminate_max with a Max that stays for `polls_running` checks; returns the log of the calls."""
        log = []
        state = {"left": polls_running}

        def running():
            log.append("running" if state["left"] > 0 else "gone")
            state["left"] -= 1
            return state["left"] >= 0

        def kill(force):
            log.append("kill -9" if force else "kill")
            if force and kill_works:
                state["left"] = 0

        rm.terminate_max(running, kill, lambda s: log.append("wait"), lambda: log.append("clear"), wait=3)
        return log

    def test_the_files_are_removed_after_max_is_gone_not_before(self):
        log = self.run_it(2)
        self.assertEqual(log[-1], "clear")
        self.assertEqual(log[log.index("clear") - 1], "gone")
        self.assertNotIn("kill -9", log)

    def test_a_max_that_ignores_the_first_kill_is_killed_hard(self):
        log = self.run_it(10)
        self.assertIn("kill -9", log)
        self.assertLess(log.index("kill"), log.index("kill -9"))
        self.assertEqual(log[-1], "clear")

    def test_nothing_is_killed_if_max_is_already_gone(self):
        log = self.run_it(0)
        self.assertNotIn("kill", log)
        self.assertEqual(log[-1], "clear")


if __name__ == "__main__":
    unittest.main()
