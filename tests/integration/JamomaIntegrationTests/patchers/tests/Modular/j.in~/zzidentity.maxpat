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
     "id": "i",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      30.0,
      68.4,
      22.0
     ],
     "text": "fftin~ 1"
    }
   },
   {
    "box": {
     "id": "o",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      30.0,
      94.0,
      74.2,
      22.0
     ],
     "text": "fftout~ 1"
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
      "o",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "i",
      1
     ],
     "destination": [
      "o",
      1
     ]
    }
   }
  ]
 }
}
