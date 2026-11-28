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
     "id": "in",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      30.0,
      51.0,
      22.0
     ],
     "text": "in~ 1"
    }
   },
   {
    "box": {
     "id": "s",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      94.0,
      114.8,
      22.0
     ],
     "text": "j.in~ polysource"
    }
   },
   {
    "box": {
     "id": "in1",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      105.0,
      30.0,
      45.2,
      22.0
     ],
     "text": "in 1"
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
      "s",
      0
     ]
    }
   }
  ]
 }
}
