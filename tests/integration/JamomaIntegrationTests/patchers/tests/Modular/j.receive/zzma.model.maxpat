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
   435.4,
   240.0
  ],
  "boxes": [
   {
    "box": {
     "id": "m",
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
      62.6,
      22.0
     ],
     "text": "j.model"
    }
   },
   {
    "box": {
     "id": "a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      116.6,
      158.0,
      288.8,
      22.0
     ],
     "text": "j.parameter_array part.[2]/level @type decimal"
    }
   },
   {
    "box": {
     "id": "sz",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      116.6,
      30.0,
      85.8,
      22.0
     ],
     "text": "r zzma_size"
    }
   },
   {
    "box": {
     "id": "pre",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      116.6,
      94.0,
      138.0,
      22.0
     ],
     "text": "prepend array/resize"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "sz",
      0
     ],
     "destination": [
      "pre",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pre",
      0
     ],
     "destination": [
      "a",
      0
     ]
    }
   }
  ]
 }
}
