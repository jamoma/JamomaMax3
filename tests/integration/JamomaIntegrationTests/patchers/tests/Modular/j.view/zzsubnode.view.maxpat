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
   400.0,
   274.0
  ],
  "boxes": [
   {
    "box": {
     "id": "v",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      158.0,
      56.8,
      22.0
     ],
     "text": "j.view"
    }
   },
   {
    "box": {
     "id": "ask",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      30.0,
      80.0,
      22.0
     ],
     "text": "r zzvn_ask"
    }
   },
   {
    "box": {
     "id": "d",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      94.0,
      45.2,
      22.0
     ],
     "text": "dump"
    }
   },
   {
    "box": {
     "id": "to",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      30.0,
      222.0,
      103.2,
      22.0
     ],
     "text": "s zzvn_binding"
    }
   },
   {
    "box": {
     "id": "r",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      134.0,
      30.0,
      103.2,
      22.0
     ],
     "text": "j.remote level"
    }
   },
   {
    "box": {
     "id": "lv",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      134.0,
      94.0,
      91.6,
      22.0
     ],
     "text": "s zzvn_level"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "ask",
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
      "v",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "v",
      1
     ],
     "destination": [
      "to",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r",
      0
     ],
     "destination": [
      "lv",
      0
     ]
    }
   }
  ]
 }
}
