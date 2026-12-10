# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""The release workflow can reach the signing secrets only from a pushed v* tag, and checks the tag against the version first.

The workflow is read by its line structure (two-space jobs, steps starting with "- "), so no YAML library is needed.
"""

import pathlib
import re
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
RELEASE = ROOT / ".github/workflows/release.yml"
CI = ROOT / ".github/workflows/ci.yml"
#: The condition every use of a secret, and the publishing job, must carry.
TAG_CONDITION = "github.event_name == 'push' && startsWith(github.ref, 'refs/tags/v')"


def section(text, header):
    """The lines of a top-level section (`on:`, `jobs:`) up to the next top-level key."""
    match = re.search(rf"^{re.escape(header)}\n(.*?)(?=^\S|\Z)", text, re.MULTILINE | re.DOTALL)
    return match.group(1) if match else ""


def jobs(text):
    """Maps each job name to its text."""
    body = section(text, "jobs:")
    parts = re.split(r"^  ([A-Za-z0-9_-]+):\n", body, flags=re.MULTILINE)
    return dict(zip(parts[1::2], parts[2::2]))


def ungated_secrets(text):
    """Returns the lines (numbered) that mention `secrets` outside a step whose own `if:` is the tag condition (optionally after `always() &&`).

    Lines are read by indentation: a step starts at "      - " and ends at the next line indented four spaces or less; the step's `if:`
    is the line "        if: ..." directly inside it. Comment lines are ignored.
    """
    allowed = {TAG_CONDITION, f"always() && {TAG_CONDITION}"}
    found = []
    step_gated = False
    in_step = False
    for number, line in enumerate(text.splitlines(), 1):
        stripped = line.strip()
        if not stripped or stripped.startswith("#"):
            continue
        indent = len(line) - len(line.lstrip(" "))
        if line.startswith("      - "):
            in_step, step_gated = True, False
        elif indent <= 4:
            in_step, step_gated = False, False
        elif in_step and indent == 8 and stripped.startswith("if:"):
            step_gated = stripped[len("if:"):].strip() in allowed
        if re.search(r"\bsecrets\b", line) and not (in_step and step_gated):
            found.append(f"{number}: {stripped}")
    return found


def steps(job_text):
    """The text of each step of a job."""
    body = job_text.split("    steps:\n", 1)[-1] if "    steps:\n" in job_text else ""
    return [s for s in re.split(r"^(?=      - )", body, flags=re.MULTILINE) if s.strip()]


GATED = f"if: {TAG_CONDITION}"


class UngatedSecretsTests(unittest.TestCase):
    """The checker itself: each workflow below leaks a secret and must be refused."""

    def leaks(self, text):
        self.assertNotEqual(ungated_secrets(text), [], text)

    def test_a_gated_step_is_accepted(self):
        text = f"jobs:\n  a:\n    steps:\n      - name: x\n        {GATED}\n        env:\n          S: ${{{{ secrets.S }}}}\n"
        self.assertEqual(ungated_secrets(text), [])

    def test_always_and_the_condition_is_accepted(self):
        text = f"jobs:\n  a:\n    steps:\n      - name: x\n        if: always() && {TAG_CONDITION}\n        run: echo ${{{{ secrets.S }}}}\n"
        self.assertEqual(ungated_secrets(text), [])

    def test_negated_condition(self):
        self.leaks(f"jobs:\n  a:\n    steps:\n      - name: x\n        if: ${{{{ !({TAG_CONDITION}) }}}}\n        run: echo ${{{{ secrets.S }}}}\n")

    def test_condition_only_in_a_comment(self):
        self.leaks(f"jobs:\n  a:\n    steps:\n      - name: x\n        # {GATED}\n        run: echo ${{{{ secrets.S }}}}\n")

    def test_workflow_level_env(self):
        self.leaks(f"env:\n  S: ${{{{ secrets.S }}}}\njobs:\n  a:\n    steps:\n      - name: x\n        {GATED}\n        run: echo\n")

    def test_job_level_env_after_steps(self):
        self.leaks(f"jobs:\n  a:\n    steps:\n      - name: x\n        {GATED}\n        run: echo\n    env:\n      S: ${{{{ secrets.S }}}}\n")

    def test_index_form(self):
        self.leaks(f"jobs:\n  a:\n    steps:\n      - name: x\n        run: echo ${{{{ secrets['S'] }}}}\n")

    def test_whole_secrets_context(self):
        self.leaks(f"jobs:\n  a:\n    steps:\n      - name: x\n        run: echo ${{{{ toJSON(secrets) }}}}\n")


class ReleaseWorkflowTests(unittest.TestCase):
    def setUp(self):
        self.text = RELEASE.read_text(encoding="utf-8")
        self.jobs = jobs(self.text)

    def test_runs_only_on_v_tags_and_by_hand(self):
        triggers = section(self.text, "on:")
        self.assertRegex(triggers, r"push:\n\s+tags:\n\s+- ['\"]v\*['\"]")
        self.assertIn("workflow_dispatch:", triggers)
        self.assertNotIn("pull_request", triggers)
        self.assertNotIn("branches", triggers)

    def test_every_secret_is_behind_the_tag_condition(self):
        self.assertEqual(ungated_secrets(self.text), [])

    def test_publishing_job_is_behind_the_tag_condition(self):
        publish = self.jobs["publish"]
        self.assertIn(TAG_CONDITION, publish.split("    steps:\n", 1)[0])
        self.assertIn("contents: write", publish)
        self.assertIn("--prerelease", publish)

    def test_tag_is_checked_against_the_version_before_building(self):
        version = self.jobs["version"]
        self.assertIn("GITHUB_REF_NAME", version)
        self.assertIn("package-info.json", version)
        for name in ("windows", "macos"):
            self.assertRegex(self.jobs[name], r"needs:.*version", name)

    def test_keychain_is_removed_even_after_a_failure(self):
        removal = [s for s in steps(self.jobs["sign"]) if "delete-keychain" in s]
        self.assertTrue(removal)
        self.assertIn("always()", removal[0])

    def test_zip_is_named_signed_only_for_a_pushed_tag(self):
        unsigned = [s for s in steps(self.jobs["macos"]) if s.startswith("      - name: Zip")][0]
        self.assertIn("-unsigned.zip", unsigned)
        signed = [s for s in steps(self.jobs["sign"]) if s.startswith("      - name: Zip")][0]
        self.assertNotIn("unsigned", signed)

    def test_signatures_are_checked_again_after_stapling(self):
        step = [s for s in steps(self.jobs["sign"]) if "staple" in s and "notarize" in s][0]
        after = step.split("sign-macos.sh staple", 1)[1]
        self.assertIn("release_package.py check", after)
        self.assertIn("--team-id", after)

    def test_secrets_are_used_only_in_the_release_environment(self):
        for name, job in self.jobs.items():
            if re.search(r"\bsecrets\b", job):
                head = job.split("    steps:\n", 1)[0]
                self.assertRegex(head, r"(?m)^    environment: release$", name)
                self.assertIn(f"if: {TAG_CONDITION}", head, name)

    def test_the_build_job_needs_no_environment(self):
        self.assertNotIn("environment:", self.jobs["macos"])
        self.assertNotRegex(self.jobs["macos"], r"\bsecrets\b")

    def test_ci_uses_no_secrets(self):
        self.assertNotIn("secrets.", CI.read_text(encoding="utf-8"))


if __name__ == "__main__":
    unittest.main()
