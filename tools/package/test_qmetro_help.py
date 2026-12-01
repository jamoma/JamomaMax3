# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""The help patcher of qmetro.model."""

import pathlib
import re
import unittest

HELP = pathlib.Path(__file__).resolve().parents[2] / "package/Jamoma/patchers/models/data/qmetro/qmetro.model.maxhelp"


class QmetroHelpTests(unittest.TestCase):
    def test_offers_no_change_of_the_unit_of_a_parameter(self):
        # the metronome receives the number in the parameter's unit: with seconds, `time 4 s` would tick every 4 ms
        self.assertEqual(re.findall(r'"text": "[^"]*:/?unit [^"]*"', HELP.read_text(encoding="utf-8")), [])

    def test_still_shows_values_given_with_a_unit(self):
        text = HELP.read_text(encoding="utf-8")
        for message in ("time 4 s", "time 300 ms"):
            self.assertIn(f'"text": "{message}"', text)


if __name__ == "__main__":
    unittest.main()
