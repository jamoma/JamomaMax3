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
   700.0,
   560.0
  ],
  "boxes": [
   {
    "box": {
     "id": "about",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      30,
      20,
      400,
      20
     ],
     "text": "xfade% loads, and its xfade parameter can be set and read back"
    }
   },
   {
    "box": {
     "id": "loadbang",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30,
      64,
      150,
      22
     ],
     "text": "j.initialized /fx"
    }
   },
   {
    "box": {
     "id": "t1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      30,
      108,
      170,
      22
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "settle",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30,
      152,
      106.0,
      22
     ],
     "text": "p let_load_settle",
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
       84.0,
       146.0,
       260.0,
       386
      ],
      "boxes": [
       {
        "box": {
         "id": "in",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30,
          30,
          30,
          30
         ],
         "comment": "bang to start"
        }
       },
       {
        "box": {
         "id": "w0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30,
          80,
          57.4,
          22
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30,
          118,
          57.4,
          22
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30,
          156,
          57.4,
          22
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30,
          194,
          57.4,
          22
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w4",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30,
          232,
          57.4,
          22
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w5",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30,
          270,
          57.4,
          22
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "out",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          30,
          316,
          30,
          30
         ],
         "comment": "bang once Max has put off its work six times"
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
          "w0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w0",
          0
         ],
         "destination": [
          "w1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w1",
          0
         ],
         "destination": [
          "w2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w2",
          0
         ],
         "destination": [
          "w3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w3",
          0
         ],
         "destination": [
          "w4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w4",
          0
         ],
         "destination": [
          "w5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w5",
          0
         ],
         "destination": [
          "out",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "m1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      181.0,
      152,
      31.6,
      22
     ],
     "text": "0.25"
    }
   },
   {
    "box": {
     "id": "send",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      181.0,
      196,
      114.8,
      22
     ],
     "text": "j.send /fx/xfade"
    }
   },
   {
    "box": {
     "id": "t7",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      30,
      240,
      51,
      22
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      62.0,
      328,
      86,
      22
     ],
     "text": "float -999."
    }
   },
   {
    "box": {
     "id": "recv",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      129.0,
      284,
      132.2,
      22
     ],
     "text": "j.receive /fx/xfade"
    }
   },
   {
    "box": {
     "id": "c",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      62.0,
      372,
      56.8,
      22
     ],
     "text": "== 0.25"
    }
   },
   {
    "box": {
     "id": "tg",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      62.0,
      416,
      24,
      24
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      62.0,
      460,
      283,
      22
     ],
     "text": "test.assert Jamoma/Modular/xfade%/loads/xfade"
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
      30,
      504,
      103.2,
      22
     ],
     "text": "test.terminate"
    }
   },
   {
    "box": {
     "id": "world",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      520,
      64,
      196,
      22
     ],
     "text": "jit.world @visible 0 @enable 1"
    }
   },
   {
    "box": {
     "id": "mod",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      520,
      108,
      109,
      22
     ],
     "text": "xfade%.model fx"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "loadbang",
      0
     ],
     "destination": [
      "t1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t1",
      0
     ],
     "destination": [
      "settle",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t1",
      1
     ],
     "destination": [
      "m1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m1",
      0
     ],
     "destination": [
      "send",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "settle",
      0
     ],
     "destination": [
      "t7",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t7",
      1
     ],
     "destination": [
      "h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t7",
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
      "recv",
      0
     ],
     "destination": [
      "h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "h",
      0
     ],
     "destination": [
      "c",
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
      "tg",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg",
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