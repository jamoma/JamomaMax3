#!/usr/bin/env python3
# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""Writes the sound file of the `soundfile~` test: one second, 24 kHz, 16 bit, stereo; 440 Hz at 0.5 on the left and 880 Hz at 0.25 on the right.

    make_test_tone.py [file]   (default: tests/integration/JamomaIntegrationTests/media/jamoma_test_tone.wav)

Whole cycles of both tones fit in the file (440 and 880), so that it loops without a click. A longer file than the first try (half a second at 48 kHz) because
the restart of a short loop leaves a gap that is large against its length at double speed.
"""

import math
import pathlib
import struct
import sys
import wave

RATE = 24000
FRAMES = RATE
ROOT = pathlib.Path(__file__).resolve().parents[2]

def write(path: pathlib.Path) -> None:
    """Writes the file. @param path Where."""
    path.parent.mkdir(parents=True, exist_ok=True)
    with wave.open(str(path), "wb") as f:
        f.setnchannels(2)
        f.setsampwidth(2)
        f.setframerate(RATE)
        data = bytearray()
        for n in range(FRAMES):
            left = 0.5 * math.sin(2 * math.pi * 440 * n / RATE)
            right = 0.25 * math.sin(2 * math.pi * 880 * n / RATE)
            data += struct.pack("<hh", round(left * 32767), round(right * 32767))
        f.writeframes(bytes(data))

if __name__ == "__main__":
    write(pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "tests/integration/JamomaIntegrationTests/media/jamoma_test_tone.wav")
