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
   999.6,
   800.0
  ],
  "boxes": [
   {
    "box": {
     "id": "obj-27",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      30.0,
      64.0,
      103.2,
      22.0
     ],
     "text": "test.terminate"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 10,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      141.0,
      64.0,
      241.0,
      22.0
     ],
     "id": "obj-30",
     "text": "route 0 1 2 3 4 5 6 7 8"
    }
   },
   {
    "box": {
     "id": "obj-32",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      30.0,
      130.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-33",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      174.0,
      432.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/alphablend%/blends/second_input_never_fed_is_black",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-34",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      496.8,
      130.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-35",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      496.8,
      174.0,
      442.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/alphablend%/blends/any_other_mode_is_the_first_input",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-36",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      30.0,
      225.5,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-37",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      269.5,
      404.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/alphablend%/blends/inverse_is_the_second_input",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-38",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      496.8,
      225.5,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-39",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      496.8,
      269.5,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/alphablend%/blends/alpha_64",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-40",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      30.0,
      321.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-41",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      365.0,
      332.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/alphablend%/blends/alpha_64_normal",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-42",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      496.8,
      321.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-43",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      496.8,
      365.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/alphablend%/blends/alpha_192",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-44",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      30.0,
      416.5,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-45",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      460.5,
      342.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/alphablend%/blends/alpha_192_inverse",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-46",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      496.8,
      416.5,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-47",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      496.8,
      460.5,
      375.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/alphablend%/blends/second_of_another_size",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-48",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      338.3,
      512.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-49",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      338.3,
      556.0,
      420.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/alphablend%/blends/second_of_another_size_blends",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "script",
     "maxclass": "newobj",
     "text": "p script",
     "numinlets": 0,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      20.0,
      130.2,
      22.0
     ],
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
       100.0,
       100.0,
       1198.0,
       800.0
      ],
      "boxes": [
       {
        "box": {
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          20.0,
          640.0,
          33.0
         ],
         "id": "obj-1",
         "text": "alphablend%: blends of two textures in every alpha mode. The script below is played by test_script.js; the device under test is in this patcher, without s / r.",
         "linecount": 2
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          59.0,
          640.0,
          20.0
         ],
         "id": "obj-2",
         "text": "the script: one comment for each step, 'step <name> | <target> <message> | ...'"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          85.0,
          640.0,
          33.0
         ],
         "id": "obj-3",
         "text": "step second_input_never_fed_is_black | set_alpha_mode inverse | to_input 1 | px clear | px solid 200 40 100 | px expect 8 8 0 0 0",
         "linecount": 2
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          124.0,
          640.0,
          33.0
         ],
         "id": "obj-4",
         "text": "step any_other_mode_is_the_first_input | set_alpha_mode normal | to_input 2 | px clear | px solid 10 220 60 | to_input 1 | px clear | px solid 200 40 100 | px expect 8 8 200 40 100",
         "linecount": 2
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          163.0,
          640.0,
          33.0
         ],
         "id": "obj-5",
         "text": "step inverse_is_the_second_input | set_alpha_mode inverse | to_input 2 | px clear | px solid 10 220 60 | to_input 1 | px clear | px solid 200 40 100 | px expect 8 8 10 220 60",
         "linecount": 2
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          202.0,
          640.0,
          33.0
         ],
         "id": "obj-6",
         "text": "step alpha_64 | to_input 2 | px clear | px solid 10 220 60 | to_input 1 | px clear | px alpha 64 200 40 100 | px expect 8 8 152 85 90",
         "linecount": 2
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          241.0,
          640.0,
          33.0
         ],
         "id": "obj-7",
         "text": "step alpha_64_normal | set_alpha_mode normal | to_input 1 | px clear | px alpha 64 200 40 100 | px expect 8 8 57 175 70",
         "linecount": 2
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          280.0,
          640.0,
          20.0
         ],
         "id": "obj-8",
         "text": "step alpha_192 | to_input 1 | px clear | px alpha 192 200 40 100 | px expect 8 8 152 85 90"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          306.0,
          640.0,
          33.0
         ],
         "id": "obj-9",
         "text": "step alpha_192_inverse | set_alpha_mode inverse | to_input 1 | px clear | px alpha 192 200 40 100 | px expect 8 8 57 175 70",
         "linecount": 2
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          345.0,
          640.0,
          33.0
         ],
         "id": "obj-10",
         "text": "step second_of_another_size | to_input 2 | px clear | px sized 32 8 10 220 60 | to_input 1 | px clear | px solid 200 40 100 | px size 32 16",
         "linecount": 2
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          384.0,
          640.0,
          20.0
         ],
         "id": "obj-11",
         "text": "step second_of_another_size_blends | px expect 8 8 10 220 60"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          410.0,
          640.0,
          20.0
         ],
         "id": "obj-25",
         "text": "device under test"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          436.0,
          640.0,
          20.0
         ],
         "id": "obj-31",
         "text": "results"
        }
       },
       {
        "box": {
         "id": "obj-18",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          310.0,
          702.0,
          150.0,
          22.0
         ],
         "text": "alphablend%.model fx"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          40.0,
          614.0,
          140.0,
          22.0
         ],
         "id": "obj-26",
         "text": "route done"
        }
       },
       {
        "box": {
         "id": "obj-20",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          283.8,
          790.0,
          45.2,
          22.0
         ],
         "text": "gate"
        }
       },
       {
        "box": {
         "id": "obj-19",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          310.0,
          746.0,
          132.2,
          22.0
         ],
         "text": "jit.matrix @adapt 1"
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          310.0,
          614.0,
          150.0,
          22.0
         ],
         "text": "gate 2 1"
        }
       },
       {
        "box": {
         "id": "obj-22",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          580.0,
          834.0,
          126.4,
          22.0
         ],
         "text": "js video_pixels.js"
        }
       },
       {
        "box": {
         "id": "obj-23",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          841.0,
          614.0,
          143.8,
          22.0
         ],
         "text": "j.send /fx/alpha/mode"
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          310.0,
          658.0,
          103.2,
          22.0
         ],
         "text": "jit.gl.texture"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          170.0,
          702.0,
          56.0,
          22.0
         ],
         "id": "obj-29",
         "text": "deferlow"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          170.0,
          658.0,
          56.0,
          22.0
         ],
         "id": "obj-28",
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          482.0,
          68.4,
          22.0
         ],
         "text": "loadbang"
        }
       },
       {
        "box": {
         "id": "obj-24",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          850.0,
          658.0,
          196.0,
          22.0
         ],
         "text": "jit.world @visible 0 @enable 1"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          40.0,
          526.0,
          56.0,
          22.0
         ],
         "id": "obj-13",
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "obj-21",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          196.0,
          746.0,
          80.0,
          22.0
         ],
         "text": "loadmess 1"
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          441.0,
          658.0,
          103.2,
          22.0
         ],
         "text": "jit.gl.texture"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 5,
         "outlettype": [
          "",
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          40.0,
          570.0,
          1087.0,
          22.0
         ],
         "id": "obj-14",
         "text": "js test_script.js to_input px set_alpha_mode"
        }
       },
       {
        "box": {
         "id": "out0",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          40.0,
          658.0,
          30.0,
          22.0
         ],
         "index": 1,
         "comment": ""
        }
       },
       {
        "box": {
         "id": "out1",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1108.0,
          658.0,
          30.0,
          22.0
         ],
         "index": 2,
         "comment": ""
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
          876.0,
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
          "obj-13",
          0
         ],
         "source": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-14",
          0
         ],
         "source": [
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-26",
          0
         ],
         "source": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-28",
          0
         ],
         "source": [
          "obj-26",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-29",
          0
         ],
         "source": [
          "obj-28",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-14",
          0
         ],
         "source": [
          "obj-29",
          0
         ],
         "midpoints": [
          173.0,
          736.0,
          20.0,
          736.0,
          20.0,
          558.0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-15",
          0
         ],
         "source": [
          "obj-14",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-22",
          0
         ],
         "source": [
          "obj-14",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-23",
          0
         ],
         "source": [
          "obj-14",
          3
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-16",
          0
         ],
         "source": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-17",
          0
         ],
         "source": [
          "obj-15",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-18",
          0
         ],
         "source": [
          "obj-16",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-18",
          1
         ],
         "source": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-19",
          0
         ],
         "source": [
          "obj-18",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20",
          1
         ],
         "source": [
          "obj-19",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20",
          0
         ],
         "source": [
          "obj-21",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-22",
          0
         ],
         "source": [
          "obj-20",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-15",
          1
         ],
         "source": [
          "obj-22",
          0
         ],
         "midpoints": [
          583.0,
          868.0,
          566.2,
          868.0,
          566.2,
          592.0,
          456.0,
          592.0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-14",
          0
         ],
         "source": [
          "obj-22",
          1
         ],
         "midpoints": [
          702.4,
          868.0,
          1150.0,
          868.0,
          1150.0,
          558.0,
          43.0,
          558.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-26",
          0
         ],
         "destination": [
          "out0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-14",
          4
         ],
         "destination": [
          "out1",
          0
         ]
        }
       }
      ]
     }
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "destination": [
      "obj-32",
      0
     ],
     "source": [
      "obj-30",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-33",
      0
     ],
     "source": [
      "obj-32",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-34",
      0
     ],
     "source": [
      "obj-30",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-35",
      0
     ],
     "source": [
      "obj-34",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-36",
      0
     ],
     "source": [
      "obj-30",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-37",
      0
     ],
     "source": [
      "obj-36",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-38",
      0
     ],
     "source": [
      "obj-30",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-39",
      0
     ],
     "source": [
      "obj-38",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-40",
      0
     ],
     "source": [
      "obj-30",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-41",
      0
     ],
     "source": [
      "obj-40",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      0
     ],
     "source": [
      "obj-30",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-43",
      0
     ],
     "source": [
      "obj-42",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-44",
      0
     ],
     "source": [
      "obj-30",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-45",
      0
     ],
     "source": [
      "obj-44",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-46",
      0
     ],
     "source": [
      "obj-30",
      7
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-47",
      0
     ],
     "source": [
      "obj-46",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-48",
      0
     ],
     "source": [
      "obj-30",
      8
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-49",
      0
     ],
     "source": [
      "obj-48",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "script",
      0
     ],
     "destination": [
      "obj-27",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "script",
      1
     ],
     "destination": [
      "obj-30",
      0
     ]
    }
   }
  ]
 }
}