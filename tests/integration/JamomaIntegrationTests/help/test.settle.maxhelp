{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 9,
   "minor": 0,
   "revision": 0,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   59.0,
   104.0,
   640.0,
   540.0
  ],
  "bglocked": 0,
  "openinpresentation": 0,
  "default_fontsize": 12.0,
  "default_fontface": 0,
  "default_fontname": "Arial",
  "gridonopen": 1,
  "gridsize": [
   15.0,
   15.0
  ],
  "gridsnaponopen": 1,
  "objectsnaponopen": 1,
  "statusbarvisible": 2,
  "toolbarvisible": 1,
  "boxes": [
   {
    "box": {
     "id": "t",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      15,
      560,
      20
     ],
     "style": "",
     "fontname": "Arial",
     "fontsize": 12.0,
     "text": "test.settle: waits until measured values reach what a test step expects, in place of a guessed delay."
    }
   },
   {
    "box": {
     "id": "c1",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      40,
      560,
      60
     ],
     "style": "",
     "fontname": "Arial",
     "fontsize": 12.0,
     "text": "A bang starts it. Arguments: the prefix of the audio patcher (its messages \"<prefix>_reset\" and \"<prefix>_snap\" restart the meters and take the snapshots), then up to four meters: the name the snapshot is sent under, the expected value and the tolerance. Pad unused slots with: unused 0 1000000."
    }
   },
   {
    "box": {
     "id": "c2",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      105,
      560,
      45
     ],
     "style": "",
     "fontname": "Arial",
     "fontsize": 12.0,
     "text": "The left outlet bangs when every value is within its tolerance, or after 60 rounds (the assertion that follows then fails, so the test cannot hang). Each round takes one block of audio."
    }
   },
   {
    "box": {
     "id": "c3",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      160,
      560,
      45
     ],
     "style": "",
     "fontname": "Arial",
     "fontsize": 12.0,
     "text": "Demo: a ramp from 0 to 1 over 1.5 s is the \"meter\". The button starts both the ramp and test.settle, which bangs when the level has reached 1."
    }
   },
   {
    "box": {
     "id": "b",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20,
      220,
      24,
      24
     ],
     "style": "",
     "outlettype": [
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "t0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      255,
      40,
      22.0
     ],
     "style": "",
     "fontname": "Arial",
     "fontsize": 12.0,
     "text": "t b b",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "m",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      70,
      290,
      80,
      22.0
     ],
     "style": "",
     "fontname": "Arial",
     "fontsize": 12.0,
     "text": "0, 1. 1500",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "ln",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 1,
     "patching_rect": [
      70,
      325,
      70,
      22.0
     ],
     "style": "",
     "fontname": "Arial",
     "fontsize": 12.0,
     "text": "line 0. 20",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "fl",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      70,
      360,
      40,
      22.0
     ],
     "style": "",
     "fontname": "Arial",
     "fontsize": 12.0,
     "text": "float",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "rs",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      130,
      325,
      80,
      22.0
     ],
     "style": "",
     "fontname": "Arial",
     "fontsize": 12.0,
     "text": "r demo_snap",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "sl",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      70,
      395,
      50,
      22.0
     ],
     "style": "",
     "fontname": "Arial",
     "fontsize": 12.0,
     "text": "s level",
     "outlettype": []
    }
   },
   {
    "box": {
     "id": "ts",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20,
      435,
      520,
      22.0
     ],
     "style": "",
     "fontname": "Arial",
     "fontsize": 12.0,
     "text": "test.settle demo level 1. 0.01 unused 0 1000000 unused 0 1000000 unused 0 1000000",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "ok",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20,
      475,
      24,
      24
     ],
     "style": "",
     "outlettype": [
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "okc",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      55,
      477,
      260,
      20
     ],
     "style": "",
     "fontname": "Arial",
     "fontsize": 12.0,
     "text": "flashes when the level has settled"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "b",
      0
     ],
     "destination": [
      "t0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t0",
      1
     ],
     "destination": [
      "m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t0",
      0
     ],
     "destination": [
      "ts",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m",
      0
     ],
     "destination": [
      "ln",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ln",
      0
     ],
     "destination": [
      "fl",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rs",
      0
     ],
     "destination": [
      "fl",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fl",
      0
     ],
     "destination": [
      "sl",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ts",
      0
     ],
     "destination": [
      "ok",
      0
     ]
    }
   }
  ],
  "dependency_cache": [],
  "autosave": 0
 }
}