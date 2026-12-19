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
   84.0,
   170.0,
   1100.0,
   640.0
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
     "id": "about",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      30,
      10,
      560,
      74
     ],
     "style": "",
     "text": "test.settle: waits until the meters read what a step expects, instead of for a guessed time. Arguments: prefix, then for each of up to 4 values its name, expected value and tolerance (an unused slot takes the name unused, 0 and a large tolerance, such as 1000000). A bang starts it; the left outlet bangs when every value is within tolerance, or after 60 rounds, so the assertion that follows fails and the test does not hang.",
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "in",
     "maxclass": "inlet",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      30,
      100,
      30,
      22.0
     ],
     "style": "",
     "comment": "bang to start",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "again_r",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      230,
      100,
      74,
      22.0
     ],
     "style": "",
     "text": "r #0_again",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "t0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      30,
      140,
      41,
      22.0
     ],
     "style": "",
     "text": "t b b",
     "outlettype": [
      "",
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "cnt0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      90,
      180,
      24,
      22.0
     ],
     "style": "",
     "text": "0",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "t1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      30,
      230,
      54,
      22.0
     ],
     "style": "",
     "text": "t b b b",
     "outlettype": [
      "",
      "",
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "reset0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      130,
      270,
      44,
      22.0
     ],
     "style": "",
     "text": "-999",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "s_reset",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      80,
      310,
      74,
      22.0
     ],
     "style": "",
     "text": "s #1_reset",
     "outlettype": [],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "w",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      30,
      360,
      60,
      22.0
     ],
     "style": "",
     "text": "delay 80",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "w_why",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      120,
      360,
      300,
      20.0
     ],
     "style": "",
     "text": "audio runs: the meters restart over a block",
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "t2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      30,
      400,
      41,
      22.0
     ],
     "style": "",
     "text": "t b b",
     "outlettype": [
      "",
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "s_snap",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      80,
      440,
      67,
      22.0
     ],
     "style": "",
     "text": "s #1_snap",
     "outlettype": [],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "d",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      30,
      480,
      60,
      22.0
     ],
     "style": "",
     "text": "deferlow",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "d_why",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      120,
      480,
      300,
      20.0
     ],
     "style": "",
     "text": "the snapshots arrive through the scheduler",
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "t3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 4,
     "patching_rect": [
      30,
      520,
      67,
      22.0
     ],
     "style": "",
     "text": "t b b b b",
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "r0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      350,
      100,
      34,
      22.0
     ],
     "style": "",
     "text": "r #2",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "f0",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      350,
      160,
      41,
      22.0
     ],
     "style": "",
     "text": "float",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "m0",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      350,
      200,
      34,
      22.0
     ],
     "style": "",
     "text": "- #3",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      350,
      240,
      27,
      22.0
     ],
     "style": "",
     "text": "abs",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "e0",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      350,
      280,
      34,
      22.0
     ],
     "style": "",
     "text": "< #4",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "r1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      550,
      100,
      34,
      22.0
     ],
     "style": "",
     "text": "r #5",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "f1",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      550,
      160,
      41,
      22.0
     ],
     "style": "",
     "text": "float",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "m1",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      550,
      200,
      34,
      22.0
     ],
     "style": "",
     "text": "- #6",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      550,
      240,
      27,
      22.0
     ],
     "style": "",
     "text": "abs",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "e1",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      550,
      280,
      34,
      22.0
     ],
     "style": "",
     "text": "< #7",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "r2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      750,
      100,
      34,
      22.0
     ],
     "style": "",
     "text": "r #8",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "f2",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      750,
      160,
      41,
      22.0
     ],
     "style": "",
     "text": "float",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "m2",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      750,
      200,
      34,
      22.0
     ],
     "style": "",
     "text": "- #9",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "a2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      750,
      240,
      27,
      22.0
     ],
     "style": "",
     "text": "abs",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "e2",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      750,
      280,
      41,
      22.0
     ],
     "style": "",
     "text": "< #10",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "r3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      950,
      100,
      41,
      22.0
     ],
     "style": "",
     "text": "r #11",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "f3",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      950,
      160,
      41,
      22.0
     ],
     "style": "",
     "text": "float",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "m3",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      950,
      200,
      41,
      22.0
     ],
     "style": "",
     "text": "- #12",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "a3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      950,
      240,
      27,
      22.0
     ],
     "style": "",
     "text": "abs",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "e3",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      950,
      280,
      41,
      22.0
     ],
     "style": "",
     "text": "< #13",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "pak",
     "maxclass": "newobj",
     "numinlets": 4,
     "numoutlets": 1,
     "patching_rect": [
      350,
      340,
      80,
      22.0
     ],
     "style": "",
     "text": "pak 1 1 1 1",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "all",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      350,
      380,
      200,
      22.0
     ],
     "style": "",
     "text": "expr $i1*$i2*$i3*$i4",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "sel",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      350,
      420,
      41,
      22.0
     ],
     "style": "",
     "text": "sel 1",
     "outlettype": [
      "",
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "tb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      430,
      440,
      27,
      22.0
     ],
     "style": "",
     "text": "t b",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "cnt",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      430,
      460,
      27,
      22.0
     ],
     "style": "",
     "text": "int",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "inc",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      430,
      500,
      27,
      22.0
     ],
     "style": "",
     "text": "+ 1",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "lim",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      550,
      500,
      41,
      22.0
     ],
     "style": "",
     "text": ">= 60",
     "outlettype": [
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "sel2",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      550,
      540,
      41,
      22.0
     ],
     "style": "",
     "text": "sel 1",
     "outlettype": [
      "",
      ""
     ],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "again_s",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      610,
      580,
      74,
      22.0
     ],
     "style": "",
     "text": "s #0_again",
     "outlettype": [],
     "fontname": "Arial",
     "fontsize": 12.0
    }
   },
   {
    "box": {
     "id": "out",
     "maxclass": "outlet",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      30,
      640,
      30,
      22.0
     ],
     "style": "",
     "comment": "settled, or timed out"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "in",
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
      "cnt0",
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
      "t1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "again_r",
      0
     ],
     "destination": [
      "t1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t1",
      2
     ],
     "destination": [
      "reset0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t1",
      1
     ],
     "destination": [
      "s_reset",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t1",
      0
     ],
     "destination": [
      "w",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "w",
      0
     ],
     "destination": [
      "t2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t2",
      1
     ],
     "destination": [
      "s_snap",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t2",
      0
     ],
     "destination": [
      "d",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "d",
      0
     ],
     "destination": [
      "t3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r0",
      0
     ],
     "destination": [
      "f0",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "reset0",
      0
     ],
     "destination": [
      "f0",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f0",
      0
     ],
     "destination": [
      "m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m0",
      0
     ],
     "destination": [
      "a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "a0",
      0
     ],
     "destination": [
      "e0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t3",
      0
     ],
     "destination": [
      "f0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r1",
      0
     ],
     "destination": [
      "f1",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "reset0",
      0
     ],
     "destination": [
      "f1",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f1",
      0
     ],
     "destination": [
      "m1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m1",
      0
     ],
     "destination": [
      "a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "a1",
      0
     ],
     "destination": [
      "e1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t3",
      1
     ],
     "destination": [
      "f1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r2",
      0
     ],
     "destination": [
      "f2",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "reset0",
      0
     ],
     "destination": [
      "f2",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f2",
      0
     ],
     "destination": [
      "m2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m2",
      0
     ],
     "destination": [
      "a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "a2",
      0
     ],
     "destination": [
      "e2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t3",
      2
     ],
     "destination": [
      "f2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r3",
      0
     ],
     "destination": [
      "f3",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "reset0",
      0
     ],
     "destination": [
      "f3",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f3",
      0
     ],
     "destination": [
      "m3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m3",
      0
     ],
     "destination": [
      "a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "a3",
      0
     ],
     "destination": [
      "e3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t3",
      3
     ],
     "destination": [
      "f3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "e0",
      0
     ],
     "destination": [
      "pak",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "e1",
      0
     ],
     "destination": [
      "pak",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "e2",
      0
     ],
     "destination": [
      "pak",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "e3",
      0
     ],
     "destination": [
      "pak",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pak",
      0
     ],
     "destination": [
      "all",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "all",
      0
     ],
     "destination": [
      "sel",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sel",
      1
     ],
     "destination": [
      "tb",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tb",
      0
     ],
     "destination": [
      "cnt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cnt",
      0
     ],
     "destination": [
      "inc",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "inc",
      0
     ],
     "destination": [
      "cnt",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cnt",
      0
     ],
     "destination": [
      "lim",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lim",
      0
     ],
     "destination": [
      "sel2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sel2",
      1
     ],
     "destination": [
      "again_s",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sel",
      0
     ],
     "destination": [
      "out",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sel2",
      0
     ],
     "destination": [
      "out",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cnt0",
      0
     ],
     "destination": [
      "cnt",
      1
     ]
    }
   }
  ],
  "dependency_cache": [],
  "autosave": 0
 }
}