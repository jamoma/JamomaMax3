# SPDX-License-Identifier: AGPL-3.0-or-later
"""Tests of check_amenities.py."""
import unittest

import check_amenities as C


def patcher(*texts, inner=()):
    boxes = [{"box": {"text": t}} for t in texts]
    if inner:
        boxes.append({"box": {"text": "p inner", "patcher": patcher(*inner)}})
    return {"boxes": boxes}


class CheckAmenities(unittest.TestCase):
    def test_parameter_that_is_listened_to_is_kept(self):
        self.assertIsNone(C.problem(patcher("j.model", "j.receive data/active")))

    def test_parameter_without_a_listener_is_reported(self):
        self.assertIn("nothing listens", C.problem(patcher("j.model @description \"x\"")))

    def test_amenities_without_data_need_no_listener(self):
        for value in ("none", "audio"):
            self.assertIsNone(C.problem(patcher(f"j.model @amenities {value}")))

    def test_listener_without_the_parameter_is_reported(self):
        self.assertIn("has no data/active", C.problem(patcher("j.model @amenities none", inner=("j.receive data/active",))))

    def test_a_name_in_a_message_is_no_listener(self):
        self.assertIn("nothing listens", C.problem(patcher("j.model", "data/active data/bypass dim")))

    def test_a_second_model_box_that_keeps_the_parameter_is_reported(self):
        self.assertIn("nothing listens", C.problem(patcher("j.model @amenities audio", inner=("j.model",))))

    def test_video_ports_without_video_controls_are_reported(self):
        self.assertIn("j.video_controls", C.problem(patcher("j.in 1 @tags video", "j.model @amenities none")))

    def test_video_ports_with_video_controls_are_fine(self):
        self.assertIsNone(C.problem(patcher("j.out 1 @tags video", "j.video_controls", "j.model @amenities none")))


if __name__ == "__main__":
    unittest.main()
