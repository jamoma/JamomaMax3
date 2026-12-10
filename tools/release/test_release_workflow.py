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


def steps(job_text):
    """The text of each step of a job."""
    body = job_text.split("    steps:\n", 1)[-1] if "    steps:\n" in job_text else ""
    return [s for s in re.split(r"^(?=      - )", body, flags=re.MULTILINE) if s.strip()]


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
        for name, job in self.jobs.items():
            for step in steps(job):
                if "secrets." in step:
                    self.assertIn(TAG_CONDITION, step, f"{name}: {step.splitlines()[0]}")
            head = job.split("    steps:\n", 1)[0]
            self.assertNotIn("secrets.", head, name)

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
        removal = [s for s in steps(self.jobs["macos"]) if "delete-keychain" in s]
        self.assertTrue(removal)
        self.assertIn("always()", removal[0])

    def test_ci_uses_no_secrets(self):
        self.assertNotIn("secrets.", CI.read_text(encoding="utf-8"))


if __name__ == "__main__":
    unittest.main()
