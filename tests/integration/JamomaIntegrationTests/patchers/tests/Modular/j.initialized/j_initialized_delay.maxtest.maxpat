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
   34.0,
   96.0,
   1200.0,
   466.0
  ],
  "boxes": [
   {
    "box": {
     "id": "m",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      189.2,
      94.0,
      85.8,
      22.0
     ],
     "text": "j.model dly"
    }
   },
   {
    "box": {
     "id": "ji",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      30.0,
      56.8,
      22.0
     ],
     "text": "j.init"
    }
   },
   {
    "box": {
     "id": "lb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      96.8,
      30.0,
      68.4,
      22.0
     ],
     "text": "loadbang"
    }
   },
   {
    "box": {
     "id": "initmsg",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      96.8,
      94.0,
      45.2,
      22.0
     ],
     "text": "init"
    }
   },
   {
    "box": {
     "id": "tomodel",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      96.8,
      158.0,
      80.0,
      22.0
     ],
     "text": "s dlymodel"
    }
   },
   {
    "box": {
     "id": "frommodel",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      189.2,
      30.0,
      80.0,
      22.0
     ],
     "text": "r dlymodel"
    }
   },
   {
    "box": {
     "id": "jr",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      293.2,
      30.0,
      172.8,
      22.0
     ],
     "text": "j.receive /dly:initialized"
    }
   },
   {
    "box": {
     "id": "up",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      293.2,
      94.0,
      51.0,
      22.0
     ],
     "text": "sel 1"
    }
   },
   {
    "box": {
     "id": "jd",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      490.0,
      30.0,
      149.6,
      22.0
     ],
     "text": "j.initialized /dly 400"
    }
   },
   {
    "box": {
     "id": "clock",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      293.2,
      158.0,
      78.0,
      22.0
     ],
     "text": "timer"
    }
   },
   {
    "box": {
     "id": "late",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      293.2,
      222.0,
      56.8,
      22.0
     ],
     "text": ">= 380"
    }
   },
   {
    "box": {
     "id": "order",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      293.2,
      286.0,
      95.4,
      22.0
     ],
     "text": "t b i"
    }
   },
   {
    "box": {
     "id": "wait",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      293.2,
      350.0,
      68.4,
      22.0
     ],
     "text": "deferlow"
    }
   },
   {
    "box": {
     "id": "term",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      293.2,
      414.0,
      103.2,
      22.0
     ],
     "text": "test.terminate"
    }
   },
   {
    "box": {
     "id": "assert",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      420.4,
      414.0,
      402.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.initialized/delay/waits_for_the_delay_argument",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "note",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20.0,
      469.5,
      640.0,
      35.0
     ],
     "text": "j.initialized /dly 400 bangs 400 ms after the model has said that it is initialised. Its delay time comes from patcherargs, which can send it late: the timer measures from the model's initialized to the bang of j.initialized.",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "tg_assert",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      420.4,
      350.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "fixture_note",
     "maxclass": "comment",
     "text": "The objects under test stay on this level, in the area below, because they are wired to the steps and the assertions.",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      524.5,
      640.0,
      20.0
     ],
     "linecount": 1
    }
   },
   {
    "box": {
     "id": "scroll_padding",
     "maxclass": "comment",
     "text": "",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      564.5,
      20.0,
      20.0
     ]
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "order",
      1
     ],
     "destination": [
      "tg_assert",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lb",
      0
     ],
     "destination": [
      "initmsg",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "initmsg",
      0
     ],
     "destination": [
      "tomodel",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "frommodel",
      0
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
      "jr",
      0
     ],
     "destination": [
      "up",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "up",
      0
     ],
     "destination": [
      "clock",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "jd",
      0
     ],
     "destination": [
      "clock",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "clock",
      0
     ],
     "destination": [
      "late",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "late",
      0
     ],
     "destination": [
      "order",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "order",
      0
     ],
     "destination": [
      "wait",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wait",
      0
     ],
     "destination": [
      "term",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_assert",
      0
     ],
     "destination": [
      "assert",
      0
     ]
    }
   }
  ]
 }
}