{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 9,
   "minor": 2,
   "revision": 2,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   100.0,
   100.0,
   760.0,
   520.0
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
     "id": "obj-header",
     "maxclass": "jsui",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      10,
      10,
      700,
      95.0
     ],
     "style": "",
     "border": 0,
     "filename": "helpdetails.js",
     "ignoreclick": 1,
     "jsarguments": [
      "test.settle"
     ],
     "outlettype": [
      ""
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "c1",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      25,
      127,
      640,
      65.0
     ],
     "style": "",
     "text": "Click the button. It starts a ramp from 0 to 1 over 1.5 seconds, the meter, and test.settle together. The arguments of test.settle are the prefix of the audio patcher (its messages prefix_reset and prefix_snap restart the meters and take the snapshots), then up to four meters, each with the name its snapshot is sent under, the expected value and the tolerance; an unused slot is padded with: - 0 99999.",
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "b",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      25,
      200,
      24,
      24.0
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
      25,
      246,
      40,
      22.0
     ],
     "style": "",
     "text": "t b b",
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "ts",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      25,
      340,
      410,
      22.0
     ],
     "style": "",
     "text": "test.settle demo level 1. 0.01 - 0 99999 - 0 99999 - 0 99999",
     "fontname": "Arial",
     "fontsize": 12.0,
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
      25,
      384,
      24,
      24.0
     ],
     "style": "",
     "outlettype": [
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "c3",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      57,
      384,
      260,
      65.0
     ],
     "style": "",
     "text": "Flashes when every value is within its tolerance, or after 60 rounds; the assertion that follows then fails, so a test cannot hang.",
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "m",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      500,
      318,
      80,
      22.0
     ],
     "style": "",
     "text": "0, 1. 1500",
     "fontname": "Arial",
     "fontsize": 12.0,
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
      400,
      362,
      80,
      22.0
     ],
     "style": "",
     "text": "r demo_snap",
     "fontname": "Arial",
     "fontsize": 12.0,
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
      500,
      362,
      70,
      22.0
     ],
     "style": "",
     "text": "line 0. 20",
     "fontname": "Arial",
     "fontsize": 12.0,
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
      400,
      434,
      40,
      22.0
     ],
     "style": "",
     "text": "float",
     "fontname": "Arial",
     "fontsize": 12.0,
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
      400,
      478,
      60,
      22.0
     ],
     "style": "",
     "text": "s level",
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": []
    }
   },
   {
    "box": {
     "id": "c2",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      588,
      318,
      150,
      50.0
     ],
     "style": "",
     "text": "The meter: a ramp that answers each snapshot with its level.",
     "fontname": "Arial",
     "fontsize": 12.0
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
      "ts",
      0
     ],
     "destination": [
      "ok",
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
   }
  ],
  "dependency_cache": [],
  "autosave": 0
 }
}