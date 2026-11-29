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
   846.0,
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
     "id": "r",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      110.8,
      30.0,
      155.4,
      22.0
     ],
     "text": "j.receive model:address"
    }
   },
   {
    "box": {
     "id": "s",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      110.8,
      94.0,
      85.8,
      22.0
     ],
     "text": "s zzma_main"
    }
   },
   {
    "box": {
     "id": "p",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      220.6,
      94.0,
      143.8,
      22.0
     ],
     "text": "prepend model:address"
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
      220.6,
      158.0,
      103.2,
      22.0
     ],
     "text": "zzmachild.view"
    }
   },
   {
    "box": {
     "id": "f",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      388.4,
      94.0,
      201.8,
      22.0
     ],
     "text": "sprintf model:address %s/part.1"
    }
   },
   {
    "box": {
     "id": "sub2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      388.4,
      158.0,
      97.4,
      22.0
     ],
     "text": "zzmapart.view"
    }
   },
   {
    "box": {
     "id": "g",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      614.2,
      94.0,
      201.8,
      22.0
     ],
     "text": "sprintf model:address %s/part.3"
    }
   },
   {
    "box": {
     "id": "sub3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      614.2,
      158.0,
      97.4,
      22.0
     ],
     "text": "zzmalate.view"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "r",
      0
     ],
     "destination": [
      "s",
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
      "p",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p",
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
      "f",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f",
      0
     ],
     "destination": [
      "sub2",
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
      "g",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "g",
      0
     ],
     "destination": [
      "sub3",
      0
     ]
    }
   }
  ]
 }
}
