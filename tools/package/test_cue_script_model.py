# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""The messages of the cue_script model: one name for each."""

import pathlib
import re
import unittest

MODEL = pathlib.Path(__file__).resolve().parents[2] / "package/Jamoma/patchers/models/data/cue_script/cue_script.model.maxpat"


class CueScriptModelTests(unittest.TestCase):
    def test_declares_each_message_once_under_its_present_name(self):
        declared = re.findall(r'"text": "j\.message (\S+)', MODEL.read_text(encoding="utf-8"))
        self.assertEqual(sorted(declared), ["cue", "get_state", "script/edit_with", "script/read", "script/save", "script/view"])


if __name__ == "__main__":
    unittest.main()
