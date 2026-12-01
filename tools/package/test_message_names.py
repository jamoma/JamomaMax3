# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""No external takes the name of a method Max calls itself.

Max calls these with C pointers where a message has atoms. A Min message of such a name reads the pointer as a number of arguments: saving a
patcher with the object in it then crashes Max or leaves it allocating memory.
"""

import pathlib
import re
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]

# "save" is called for every box of a patcher that is saved or copied; "jsave" and "appendtodictionary" belong to the same task.
CALLED_BY_MAX = {"save", "jsave", "appendtodictionary"}

MESSAGE = re.compile(r'\bmessage<[^;{]*?\{\s*this,\s*"([^"]+)"')


class MessageNameTests(unittest.TestCase):
    def test_no_message_has_a_name_that_max_calls_itself(self):
        files = sorted((ROOT / "externals").rglob("*.[ch]pp"))
        self.assertTrue(files)
        found = [
            f"{path.relative_to(ROOT).as_posix()}: {name}"
            for path in files
            for name in MESSAGE.findall(path.read_text(encoding="utf-8"))
            if name in CALLED_BY_MAX
        ]
        self.assertEqual(found, [])


if __name__ == "__main__":
    unittest.main()
