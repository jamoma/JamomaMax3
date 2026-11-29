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
   240.0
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
      30.0,
      56.8,
      22.0
     ],
     "text": "j.view"
    }
   },
   {
    "box": {
     "id": "ui",
     "maxclass": "j.ui",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      110.8,
      94.0,
      40.0,
      22.0
     ],
     "presentation": 1,
     "presentation_rect": [
      0.0,
      0.0,
      150.0,
      70.0
     ]
    }
   },
   {
    "box": {
     "id": "sub",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      110.8,
      158.0,
      114.8,
      22.0
     ],
     "text": "zzfit.view inner",
     "varname": "sub"
    }
   },
   {
    "box": {
     "id": "r",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      110.8,
      30.0,
      74.2,
      22.0
     ],
     "text": "r zzpw_ui"
    }
   },
   {
    "box": {
     "id": "back",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      249.6,
      158.0,
      103.2,
      22.0
     ],
     "text": "s zzpw_from_ui"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "ui",
      0
     ],
     "destination": [
      "sub",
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
      "ui",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ui",
      0
     ],
     "destination": [
      "back",
      0
     ]
    }
   }
  ]
 }
}
