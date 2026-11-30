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
     "id": "i",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      110.8,
      30.0,
      51.0,
      22.0
     ],
     "text": "inlet"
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
     ]
    }
   },
   {
    "box": {
     "id": "o",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      110.8,
      158.0,
      56.8,
      22.0
     ],
     "text": "outlet"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "i",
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
      "o",
      0
     ]
    }
   }
  ]
 }
}
