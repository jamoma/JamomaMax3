{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 6,
   "minor": 1,
   "revision": 6,
   "architecture": "x86"
  },
  "rect": [
   388.0,
   347.0,
   907.0,
   397.0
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
  "statusbarvisible": 2,
  "toolbarvisible": 1,
  "boxanimatetime": 200,
  "imprint": 0,
  "enablehscroll": 1,
  "enablevscroll": 1,
  "devicewidth": 0.0,
  "description": "",
  "digest": "",
  "tags": "",
  "boxes": [
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "frgb": 0.0,
     "id": "obj-15",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      131.5,
      98.0,
      247.0,
      20.0
     ],
     "text": "because of the initialisation of the parameter"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-9",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      66.0,
      98.0,
      60.0,
      20.0
     ],
     "text": "deferlow"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-6",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "float"
     ],
     "patching_rect": [
      96.0,
      199.0,
      110.0,
      20.0
     ],
     "text": "t b f"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-1",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      66.0,
      154.0,
      109.0,
      33.0
     ],
     "text": "j.remote db2linear @unit dB"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-62",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      66.0,
      125.0,
      32.0,
      20.0
     ],
     "text": "t 0."
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-41",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      66.0,
      75.0,
      60.0,
      20.0
     ],
     "text": "loadbang"
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-60",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      96.0,
      356.0,
      83.0,
      20.0
     ],
     "text": "test.terminate"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "frgb": 0.0,
     "id": "obj-4",
     "linecount": 3,
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      66.0,
      22.0,
      393.0,
      47.0
     ],
     "text": "This test patch does not aim at testing all dataspace conversions, that's rather done in the test patch for j.ramp. Instead we'll test the implementation of DataspaceLib between j.remote and j.parameter."
    }
   },
   {
    "box": {
     "id": "obj-2",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      187.0,
      263.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-3",
     "linecount": 3,
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      187.0,
      294.0,
      300.0,
      49.0
     ],
     "text": "test.assert Jamoma/Modular/j.remote/dataspace/db2linear_2 @tags Jamoma Modular j.remote"
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-5",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      187.0,
      237.0,
      95.0,
      20.0
     ],
     "text": "test.equals 0."
    }
   },
   {
    "box": {
     "id": "obj-11",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      547.0,
      263.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-8",
     "linecount": 3,
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      547.0,
      294.0,
      300.0,
      49.0
     ],
     "text": "test.assert Jamoma/Modular/j.remote/dataspace/db2linear_1 @tags Jamoma Modular j.remote"
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-7",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      524.0,
      237.0,
      92.0,
      20.0
     ],
     "text": "test.equals 1."
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-14",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      524.0,
      154.0,
      221.0,
      33.0
     ],
     "text": "j.parameter db2linear @type decimal @dataspace gain @unit linear"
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
      30.0,
      396.0,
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
      436.0,
      20.0,
      20.0
     ]
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "destination": [
      "obj-6",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-1",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-8",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-11",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-14",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-3",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-9",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-41",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-2",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-5",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-5",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-6",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-60",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-6",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-62",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-11",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-7",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-62",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-9",
      0
     ]
    }
   }
  ],
  "dependency_cache": [
   {
    "name": "j.parameter.mxo",
    "type": "iLaX"
   },
   {
    "name": "oscar.mxo",
    "type": "iLaX"
   },
   {
    "name": "oscar.mxo",
    "type": "iLaX"
   },
   {
    "name": "oscar.mxo",
    "type": "iLaX"
   },
   {
    "name": "j.remote.mxo",
    "type": "iLaX"
   }
  ]
 }
}