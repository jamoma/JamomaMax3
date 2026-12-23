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
   722.0
  ],
  "boxes": [
   {
    "box": {
     "id": "model",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      646.2,
      158.0,
      80.0,
      22.0
     ],
     "text": "j.model pm"
    }
   },
   {
    "box": {
     "id": "a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      834.6,
      222.0,
      242.4,
      22.0
     ],
     "text": "j.parameter a @type integer @default 1",
     "varname": "boxa"
    }
   },
   {
    "box": {
     "id": "b",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      796.0,
      242.4,
      22.0
     ],
     "text": "j.parameter b @type integer @default 2",
     "varname": "boxb"
    }
   },
   {
    "box": {
     "id": "cue",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      746.2,
      222.0,
      51.0,
      22.0
     ],
     "text": "j.cue"
    }
   },
   {
    "box": {
     "id": "r_to_cue",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      746.2,
      158.0,
      68.4,
      22.0
     ],
     "text": "r to_cue"
    }
   },
   {
    "box": {
     "id": "r_to_a",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      834.6,
      158.0,
      56.8,
      22.0
     ],
     "text": "r to_a"
    }
   },
   {
    "box": {
     "id": "r_to_b",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      732.0,
      56.8,
      22.0
     ],
     "text": "r to_b"
    }
   },
   {
    "box": {
     "id": "ji",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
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
     "id": "tp",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      282.4000000000001,
      796.0,
      85.8,
      22.0
     ],
     "text": "thispatcher"
    }
   },
   {
    "box": {
     "id": "r_to_patcher",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      282.4000000000001,
      732.0,
      91.6,
      22.0
     ],
     "text": "r to_patcher"
    }
   },
   {
    "box": {
     "id": "top",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      94.0,
      130.2,
      22.0
     ],
     "text": "t b b"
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
      20.0,
      670.0,
      103.2,
      22.0
     ],
     "text": "test.terminate"
    }
   },
   {
    "box": {
     "id": "gone_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 6,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      158.0,
      97.4,
      22.0
     ],
     "text": "t b b 9 b b b"
    }
   },
   {
    "box": {
     "id": "gone_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      441.8,
      222.0,
      184.4,
      22.0
     ],
     "text": "namespace/select /pm/a /pm/b"
    }
   },
   {
    "box": {
     "id": "gone_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      441.8,
      286.0,
      68.4,
      22.0
     ],
     "text": "s to_cue"
    }
   },
   {
    "box": {
     "id": "gone_m1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      355.2,
      222.0,
      62.6,
      22.0
     ],
     "text": "new one"
    }
   },
   {
    "box": {
     "id": "gone_s1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      355.2,
      286.0,
      68.4,
      22.0
     ],
     "text": "s to_cue"
    }
   },
   {
    "box": {
     "id": "gone_m2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      204.8,
      222.0,
      126.4,
      22.0
     ],
     "text": "script delete boxb"
    }
   },
   {
    "box": {
     "id": "gone_s2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      204.8,
      286.0,
      91.6,
      22.0
     ],
     "text": "s to_patcher"
    }
   },
   {
    "box": {
     "id": "gone_s3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      124.0,
      222.0,
      56.8,
      22.0
     ],
     "text": "s to_a"
    }
   },
   {
    "box": {
     "id": "gone_m4",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      35.7,
      222.0,
      80.0,
      22.0
     ],
     "text": "recall one"
    }
   },
   {
    "box": {
     "id": "gone_s4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      35.7,
      286.0,
      68.4,
      22.0
     ],
     "text": "s to_cue"
    }
   },
   {
    "box": {
     "id": "gone_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      350.0,
      124.4,
      22.0
     ],
     "text": "float 0."
    }
   },
   {
    "box": {
     "id": "gone_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      414.0,
      51.0,
      22.0
     ],
     "text": "== 1."
    }
   },
   {
    "box": {
     "id": "gone_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      542.0,
      590.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.cue/missing_models/recall_sends_the_other_lines_when_a_parameter_is_gone",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "tg_gone_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20.0,
      478.0,
      24.0,
      24.0
     ]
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
      838.0,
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
      "r_to_cue",
      0
     ],
     "destination": [
      "cue",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r_to_a",
      0
     ],
     "destination": [
      "a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r_to_b",
      0
     ],
     "destination": [
      "b",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r_to_patcher",
      0
     ],
     "destination": [
      "tp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ji",
      1
     ],
     "destination": [
      "top",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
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
      "top",
      1
     ],
     "destination": [
      "gone_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gone_t",
      5
     ],
     "destination": [
      "gone_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gone_m0",
      0
     ],
     "destination": [
      "gone_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gone_t",
      4
     ],
     "destination": [
      "gone_m1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gone_m1",
      0
     ],
     "destination": [
      "gone_s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gone_t",
      3
     ],
     "destination": [
      "gone_m2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gone_m2",
      0
     ],
     "destination": [
      "gone_s2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gone_t",
      2
     ],
     "destination": [
      "gone_s3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gone_t",
      1
     ],
     "destination": [
      "gone_m4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gone_m4",
      0
     ],
     "destination": [
      "gone_s4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gone_t",
      0
     ],
     "destination": [
      "gone_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "a",
      0
     ],
     "destination": [
      "gone_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gone_h",
      0
     ],
     "destination": [
      "gone_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gone_c",
      0
     ],
     "destination": [
      "tg_gone_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_gone_a",
      0
     ],
     "destination": [
      "gone_a",
      0
     ]
    }
   }
  ]
 }
}