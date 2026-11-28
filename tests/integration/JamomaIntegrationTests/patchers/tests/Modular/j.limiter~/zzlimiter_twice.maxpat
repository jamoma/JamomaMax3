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
   513.9,
   240.0
  ],
  "boxes": [
   {
    "box": {
     "id": "i",
     "maxclass": "newobj",
     "numinlets": 1,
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
     "id": "c",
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
   },
   {
    "box": {
     "id": "l",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      67.5,
      94.0,
      416.4,
      22.0
     ],
     "text": "j.limiter~ 1 @dcBlocker 0 @mode linear @release 1000 @threshold -12."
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
      67.5,
      158.0,
      56.8,
      22.0
     ],
     "text": "out~ 1"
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
      "l",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c",
      0
     ],
     "destination": [
      "l",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "l",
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
