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
   1100.0,
   700.0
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
      640,
      35
     ],
     "text": "The model outputs the changes of its returns, and of generic returns and parameters, as it does for other parameters."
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
      80,
      68.4,
      22
     ],
     "text": "loadbang"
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
      124,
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
     "id": "tv",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 6,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      30,
      168,
      1019,
      22
     ],
     "text": "t b b b b b b"
    }
   },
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
      230,
      80,
      62.6,
      22
     ],
     "text": "j.model"
    }
   },
   {
    "box": {
     "id": "ms",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      230,
      124,
      106.2,
      22
     ],
     "text": "s model_changes"
    }
   },
   {
    "box": {
     "id": "tr",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 6,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      30,
      300,
      1019,
      22
     ],
     "text": "t b b b b b b"
    }
   },
   {
    "box": {
     "id": "v_arr",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      230.0,
      212,
      14.6,
      22
     ],
     "text": "5"
    }
   },
   {
    "box": {
     "id": "s_arr",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      230.0,
      256,
      170,
      35
     ],
     "text": "j.return_array arr.[2] @type integer",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "r_arr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      269.5,
      344,
      104.2,
      22
     ],
     "text": "r model_changes"
    }
   },
   {
    "box": {
     "id": "o_arr",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      269.5,
      388,
      66.8,
      22
     ],
     "text": "route arr.2"
    }
   },
   {
    "box": {
     "id": "c_arr",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      269.5,
      432,
      31.4,
      22
     ],
     "text": "== 5"
    }
   },
   {
    "box": {
     "id": "h_arr",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      230.0,
      476,
      49.0,
      22
     ],
     "text": "int 0"
    }
   },
   {
    "box": {
     "id": "tg_arr",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      230.0,
      520,
      24,
      24
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "a_arr",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      230.0,
      564,
      170,
      49
     ],
     "text": "test.assert Jamoma/Modular/j.model/outputs_return_changes/an_array_return_comes_out",
     "linecount": 3
    }
   },
   {
    "box": {
     "id": "v_hhh",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      430.0,
      212,
      14.6,
      22
     ],
     "text": "8"
    }
   },
   {
    "box": {
     "id": "s_hhh",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      430.0,
      256,
      170,
      35
     ],
     "text": "j.parameter hhh @type integer @tags generic",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "r_hhh",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      469.5,
      344,
      104.2,
      22
     ],
     "text": "r model_changes"
    }
   },
   {
    "box": {
     "id": "o_hhh",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      469.5,
      388,
      60.4,
      22
     ],
     "text": "route hhh"
    }
   },
   {
    "box": {
     "id": "c_hhh",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      469.5,
      432,
      31.4,
      22
     ],
     "text": "== 8"
    }
   },
   {
    "box": {
     "id": "h_hhh",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      430.0,
      476,
      49.0,
      22
     ],
     "text": "int 0"
    }
   },
   {
    "box": {
     "id": "tg_hhh",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      430.0,
      520,
      24,
      24
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "a_hhh",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      430.0,
      564,
      170,
      49
     ],
     "text": "test.assert Jamoma/Modular/j.model/outputs_return_changes/a_generic_parameter_comes_out",
     "linecount": 3
    }
   },
   {
    "box": {
     "id": "v_ggg",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      630.0,
      212,
      14.6,
      22
     ],
     "text": "7"
    }
   },
   {
    "box": {
     "id": "s_ggg",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      630.0,
      256,
      170,
      35
     ],
     "text": "j.return ggg @type integer @tags generic",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "r_ggg",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      669.5,
      344,
      104.2,
      22
     ],
     "text": "r model_changes"
    }
   },
   {
    "box": {
     "id": "o_ggg",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      669.5,
      388,
      60.4,
      22
     ],
     "text": "route ggg"
    }
   },
   {
    "box": {
     "id": "c_ggg",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      669.5,
      432,
      31.4,
      22
     ],
     "text": "== 7"
    }
   },
   {
    "box": {
     "id": "h_ggg",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      630.0,
      476,
      49.0,
      22
     ],
     "text": "int 0"
    }
   },
   {
    "box": {
     "id": "tg_ggg",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      630.0,
      520,
      24,
      24
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "a_ggg",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      630.0,
      564,
      170,
      49
     ],
     "text": "test.assert Jamoma/Modular/j.model/outputs_return_changes/a_generic_return_comes_out",
     "linecount": 3
    }
   },
   {
    "box": {
     "id": "v_bbb",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      830.0,
      212,
      35.0,
      22
     ],
     "text": "1 2 3"
    }
   },
   {
    "box": {
     "id": "s_bbb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      830.0,
      256,
      170,
      22
     ],
     "text": "j.return bbb @type array"
    }
   },
   {
    "box": {
     "id": "r_bbb",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      869.5,
      344,
      104.2,
      22
     ],
     "text": "r model_changes"
    }
   },
   {
    "box": {
     "id": "o_bbb",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      869.5,
      388,
      60.4,
      22
     ],
     "text": "route bbb"
    }
   },
   {
    "box": {
     "id": "c_bbb",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      869.5,
      432,
      100.2,
      22
     ],
     "text": "zl compare 1 2 3"
    }
   },
   {
    "box": {
     "id": "h_bbb",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      830.0,
      476,
      49.0,
      22
     ],
     "text": "int 0"
    }
   },
   {
    "box": {
     "id": "tg_bbb",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      830.0,
      520,
      24,
      24
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "a_bbb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      830.0,
      564,
      170,
      49
     ],
     "text": "test.assert Jamoma/Modular/j.model/outputs_return_changes/a_list_return_comes_out",
     "linecount": 3
    }
   },
   {
    "box": {
     "id": "v_aaa",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1030.0,
      212,
      25.0,
      22
     ],
     "text": "1.5"
    }
   },
   {
    "box": {
     "id": "s_aaa",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1030.0,
      256,
      170,
      22
     ],
     "text": "j.return aaa @type decimal"
    }
   },
   {
    "box": {
     "id": "r_aaa",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1069.5,
      344,
      104.2,
      22
     ],
     "text": "r model_changes"
    }
   },
   {
    "box": {
     "id": "o_aaa",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1069.5,
      388,
      60.4,
      22
     ],
     "text": "route aaa"
    }
   },
   {
    "box": {
     "id": "c_aaa",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1069.5,
      432,
      41.8,
      22
     ],
     "text": "== 1.5"
    }
   },
   {
    "box": {
     "id": "h_aaa",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1030.0,
      476,
      49.0,
      22
     ],
     "text": "int 0"
    }
   },
   {
    "box": {
     "id": "tg_aaa",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1030.0,
      520,
      24,
      24
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "a_aaa",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1030.0,
      564,
      170,
      49
     ],
     "text": "test.assert Jamoma/Modular/j.model/outputs_return_changes/a_return_comes_out",
     "linecount": 3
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
      640,
      103.2,
      22
     ],
     "text": "test.terminate"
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
      "settle",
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
      "tv",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m",
      0
     ],
     "destination": [
      "ms",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tv",
      0
     ],
     "destination": [
      "tr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tv",
      1
     ],
     "destination": [
      "v_arr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "v_arr",
      0
     ],
     "destination": [
      "s_arr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tr",
      1
     ],
     "destination": [
      "h_arr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r_arr",
      0
     ],
     "destination": [
      "o_arr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "o_arr",
      0
     ],
     "destination": [
      "c_arr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c_arr",
      0
     ],
     "destination": [
      "h_arr",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "h_arr",
      0
     ],
     "destination": [
      "tg_arr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_arr",
      0
     ],
     "destination": [
      "a_arr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tv",
      2
     ],
     "destination": [
      "v_hhh",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "v_hhh",
      0
     ],
     "destination": [
      "s_hhh",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tr",
      2
     ],
     "destination": [
      "h_hhh",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r_hhh",
      0
     ],
     "destination": [
      "o_hhh",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "o_hhh",
      0
     ],
     "destination": [
      "c_hhh",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c_hhh",
      0
     ],
     "destination": [
      "h_hhh",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "h_hhh",
      0
     ],
     "destination": [
      "tg_hhh",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_hhh",
      0
     ],
     "destination": [
      "a_hhh",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tv",
      3
     ],
     "destination": [
      "v_ggg",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "v_ggg",
      0
     ],
     "destination": [
      "s_ggg",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tr",
      3
     ],
     "destination": [
      "h_ggg",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r_ggg",
      0
     ],
     "destination": [
      "o_ggg",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "o_ggg",
      0
     ],
     "destination": [
      "c_ggg",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c_ggg",
      0
     ],
     "destination": [
      "h_ggg",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "h_ggg",
      0
     ],
     "destination": [
      "tg_ggg",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_ggg",
      0
     ],
     "destination": [
      "a_ggg",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tv",
      4
     ],
     "destination": [
      "v_bbb",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "v_bbb",
      0
     ],
     "destination": [
      "s_bbb",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tr",
      4
     ],
     "destination": [
      "h_bbb",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r_bbb",
      0
     ],
     "destination": [
      "o_bbb",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "o_bbb",
      0
     ],
     "destination": [
      "c_bbb",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c_bbb",
      0
     ],
     "destination": [
      "h_bbb",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "h_bbb",
      0
     ],
     "destination": [
      "tg_bbb",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_bbb",
      0
     ],
     "destination": [
      "a_bbb",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tv",
      5
     ],
     "destination": [
      "v_aaa",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "v_aaa",
      0
     ],
     "destination": [
      "s_aaa",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tr",
      5
     ],
     "destination": [
      "h_aaa",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r_aaa",
      0
     ],
     "destination": [
      "o_aaa",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "o_aaa",
      0
     ],
     "destination": [
      "c_aaa",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c_aaa",
      0
     ],
     "destination": [
      "h_aaa",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "h_aaa",
      0
     ],
     "destination": [
      "tg_aaa",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_aaa",
      0
     ],
     "destination": [
      "a_aaa",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tr",
      0
     ],
     "destination": [
      "term",
      0
     ]
    }
   }
  ]
 }
}