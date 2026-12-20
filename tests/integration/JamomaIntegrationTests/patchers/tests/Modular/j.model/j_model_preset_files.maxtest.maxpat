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
   814.2,
   720.0
  ],
  "boxes": [
   {
    "box": {
     "id": "about",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      30.0,
      20.0,
      462.8,
      20.0
     ],
     "text": "Presets are written to a file and read back; a missing file changes nothing."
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
      176.4,
      604.0,
      80.0,
      22.0
     ],
     "text": "j.model pm"
    }
   },
   {
    "box": {
     "id": "m_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      176.4,
      476.0,
      126.4,
      22.0
     ],
     "text": "r mod_fil_to_model"
    }
   },
   {
    "box": {
     "id": "m_s1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      237.4,
      668.0,
      132.2,
      22.0
     ],
     "text": "s mod_fil_from_dump"
    }
   },
   {
    "box": {
     "id": "pa",
     "linecount": 3,
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      540.0,
      116.4,
      49.0
     ],
     "text": "j.parameter a @type integer @default 1"
    }
   },
   {
    "box": {
     "id": "pa_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      476.0,
      103.2,
      22.0
     ],
     "text": "r mod_fil_to_a"
    }
   },
   {
    "box": {
     "id": "pa_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      30.0,
      604.0,
      114.8,
      22.0
     ],
     "text": "s mod_fil_from_a"
    }
   },
   {
    "box": {
     "id": "pb",
     "linecount": 3,
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      637.8,
      476.0,
      116.4,
      49.0
     ],
     "text": "j.parameter b @type integer @default 2"
    }
   },
   {
    "box": {
     "id": "pb_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      637.8,
      540.0,
      114.8,
      22.0
     ],
     "text": "s mod_fil_from_b"
    }
   },
   {
    "box": {
     "id": "recall_r",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      475.6,
      476.0,
      132.2,
      22.0
     ],
     "text": "r mod_fil_to_recall"
    }
   },
   {
    "box": {
     "id": "recall",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      475.6,
      540.0,
      103.2,
      22.0
     ],
     "text": "prepend preset"
    }
   },
   {
    "box": {
     "id": "ji",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      64.0,
      56.8,
      22.0
     ],
     "text": "j.init"
    }
   },
   {
    "box": {
     "id": "step0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "int"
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
       34.0,
       96.0,
       1200.0,
       342.0
      ],
      "boxes": [
       {
        "box": {
         "comment": "",
         "id": "in",
         "index": 1,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20.0,
          20.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "r0_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          866.0,
          116.0,
          114.8,
          22.0
         ],
         "text": "r mod_fil_from_a"
        }
       },
       {
        "box": {
         "id": "h0_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          798.0,
          160.0,
          56.8,
          22.0
         ],
         "text": "int -1"
        }
       },
       {
        "box": {
         "id": "zr0_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1256.0,
          72.0,
          196.0,
          22.0
         ],
         "text": "r mod_fil_write_and_read_begin"
        }
       },
       {
        "box": {
         "id": "zv0_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1328.0,
          116.0,
          40.0,
          22.0
         ],
         "text": "-1"
        }
       },
       {
        "box": {
         "id": "r0_1",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1466.0,
          72.0,
          114.8,
          22.0
         ],
         "text": "r mod_fil_from_b"
        }
       },
       {
        "box": {
         "id": "h0_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          1384.0,
          116.0,
          56.8,
          22.0
         ],
         "text": "int -1"
        }
       },
       {
        "box": {
         "id": "c0_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          678.0,
          204.0,
          109.0,
          22.0
         ],
         "text": "expr $i1*10+$i2"
        }
       },
       {
        "box": {
         "id": "c0_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          678.0,
          248.0,
          51.0,
          22.0
         ],
         "text": "== 12"
        }
       },
       {
        "box": {
         "comment": "",
         "id": "done",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          78.0,
          292.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "",
         "id": "out0",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          678.0,
          292.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "t0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 10,
         "outlettype": [
          "bang",
          "bang",
          "bang",
          "bang",
          "int",
          "bang",
          "bang",
          "bang",
          "bang",
          "bang"
         ],
         "patching_rect": [
          20.0,
          72.0,
          1116.0,
          22.0
         ],
         "text": "t b b b b 11 b b b b b"
        }
       },
       {
        "box": {
         "id": "s0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1116.0,
          116.0,
          196.0,
          22.0
         ],
         "text": "s mod_fil_write_and_read_begin"
        }
       },
       {
        "box": {
         "id": "s0_1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          996.0,
          160.0,
          126.4,
          22.0
         ],
         "text": "s mod_fil_to_model"
        }
       },
       {
        "box": {
         "id": "m0_1",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          996.0,
          116.0,
          103.2,
          22.0
         ],
         "text": "preset:new one"
        }
       },
       {
        "box": {
         "id": "s0_2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          656.0,
          160.0,
          126.4,
          22.0
         ],
         "text": "s mod_fil_to_model"
        }
       },
       {
        "box": {
         "id": "m0_2",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          602.0,
          116.0,
          248.2,
          22.0
         ],
         "text": "preset:write /tmp/jamoma_m3_presets.txt"
        }
       },
       {
        "box": {
         "id": "s0_3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          494.0,
          160.0,
          126.4,
          22.0
         ],
         "text": "s mod_fil_to_model"
        }
       },
       {
        "box": {
         "id": "m0_3",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          494.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "preset:clear"
        }
       },
       {
        "box": {
         "id": "s0_4",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          236.0,
          160.0,
          126.4,
          22.0
         ],
         "text": "s mod_fil_to_model"
        }
       },
       {
        "box": {
         "id": "m0_4",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          236.0,
          116.0,
          242.4,
          22.0
         ],
         "text": "preset:read /tmp/jamoma_m3_presets.txt"
        }
       },
       {
        "box": {
         "id": "s0_5",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          118.0,
          116.0,
          103.2,
          22.0
         ],
         "text": "s mod_fil_to_a"
        }
       },
       {
        "box": {
         "id": "s0_6",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          64.0,
          160.0,
          132.2,
          22.0
         ],
         "text": "s mod_fil_to_recall"
        }
       },
       {
        "box": {
         "id": "m0_6",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          64.0,
          116.0,
          40.0,
          22.0
         ],
         "text": "one"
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
          1600.8,
          20.0,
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
          "c0_1",
          0
         ],
         "source": [
          "c0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "out0",
          0
         ],
         "source": [
          "c0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "c0_0",
          0
         ],
         "source": [
          "h0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "c0_0",
          1
         ],
         "source": [
          "h0_1",
          0
         ],
         "midpoints": [
          1394.0,
          192.0,
          778.0,
          192.0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "t0",
          0
         ],
         "source": [
          "in",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s0_1",
          0
         ],
         "source": [
          "m0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s0_2",
          0
         ],
         "source": [
          "m0_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s0_3",
          0
         ],
         "source": [
          "m0_3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s0_4",
          0
         ],
         "source": [
          "m0_4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s0_6",
          0
         ],
         "source": [
          "m0_6",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "h0_0",
          1
         ],
         "source": [
          "r0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "h0_1",
          1
         ],
         "source": [
          "r0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "done",
          0
         ],
         "source": [
          "t0",
          0
         ],
         "midpoints": [
          30.0,
          280.0,
          88.0,
          280.0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "h0_0",
          0
         ],
         "source": [
          "t0",
          1
         ],
         "midpoints": [
          152.0,
          148.0,
          808.0,
          148.0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "h0_1",
          0
         ],
         "source": [
          "t0",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "m0_1",
          0
         ],
         "source": [
          "t0",
          8
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "m0_2",
          0
         ],
         "source": [
          "t0",
          7
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "m0_3",
          0
         ],
         "source": [
          "t0",
          6
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "m0_4",
          0
         ],
         "source": [
          "t0",
          5
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "m0_6",
          0
         ],
         "source": [
          "t0",
          3
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s0_0",
          0
         ],
         "source": [
          "t0",
          9
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s0_5",
          0
         ],
         "source": [
          "t0",
          4
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "zv0_0",
          0
         ],
         "source": [
          "zr0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "h0_0",
          1
         ],
         "source": [
          "zv0_0",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      67.8,
      108.0,
      116.2,
      22.0
     ],
     "text": "p write_and_read"
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "id": "step0_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      165.0,
      196.0,
      416.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.model/preset_files/read_brings_the_presets_back",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "int"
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
       34.0,
       96.0,
       1162.8,
       370.0
      ],
      "boxes": [
       {
        "box": {
         "comment": "",
         "id": "in",
         "index": 1,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "bang"
         ],
         "patching_rect": [
          30.0,
          30.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "r0_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          804.2,
          70.0,
          132.2,
          22.0
         ],
         "text": "r mod_fil_from_dump"
        }
       },
       {
        "box": {
         "id": "o0_0_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          804.2,
          110.0,
          126.4,
          22.0
         ],
         "text": "route preset:names"
        }
       },
       {
        "box": {
         "id": "o0_0_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          804.2,
          150.0,
          56.8,
          22.0
         ],
         "text": "zl len"
        }
       },
       {
        "box": {
         "id": "h0_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          854.6,
          190.0,
          112.8,
          22.0
         ],
         "text": "int 0"
        }
       },
       {
        "box": {
         "id": "zr0_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          948.4,
          110.0,
          184.4,
          22.0
         ],
         "text": "r mod_fil_missing_file_begin"
        }
       },
       {
        "box": {
         "id": "zv0_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          948.4,
          150.0,
          40.0,
          22.0
         ],
         "text": "0"
        }
       },
       {
        "box": {
         "id": "c0_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          854.6,
          230.0,
          45.2,
          22.0
         ],
         "text": "== 1"
        }
       },
       {
        "box": {
         "comment": "",
         "id": "done",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          30.0,
          310.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "",
         "id": "out0",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          854.6,
          310.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "t0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 5,
         "outlettype": [
          "bang",
          "bang",
          "bang",
          "bang",
          "bang"
         ],
         "patching_rect": [
          30.0,
          150.0,
          85.8,
          22.0
         ],
         "text": "t b b b b b"
        }
       },
       {
        "box": {
         "id": "s0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          579.8,
          190.0,
          184.4,
          22.0
         ],
         "text": "s mod_fil_missing_file_begin"
        }
       },
       {
        "box": {
         "id": "s0_1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          292.4,
          230.0,
          126.4,
          22.0
         ],
         "text": "s mod_fil_to_model"
        }
       },
       {
        "box": {
         "id": "m0_1",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          292.4,
          190.0,
          271.4,
          22.0
         ],
         "text": "preset:read /tmp/jamoma_m3_missing_file.txt"
        }
       },
       {
        "box": {
         "id": "s0_2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          63.4,
          230.0,
          126.4,
          22.0
         ],
         "text": "s mod_fil_to_model"
        }
       },
       {
        "box": {
         "id": "m0_2",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          63.4,
          190.0,
          91.6,
          22.0
         ],
         "text": "preset:names"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "out0",
          0
         ],
         "source": [
          "c0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "c0_0",
          0
         ],
         "source": [
          "h0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "t0",
          0
         ],
         "source": [
          "in",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s0_1",
          0
         ],
         "source": [
          "m0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s0_2",
          0
         ],
         "source": [
          "m0_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "o0_0_1",
          0
         ],
         "source": [
          "o0_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "h0_0",
          1
         ],
         "source": [
          "o0_0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "o0_0_0",
          0
         ],
         "source": [
          "r0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "done",
          0
         ],
         "source": [
          "t0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "h0_0",
          0
         ],
         "source": [
          "t0",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "m0_1",
          0
         ],
         "source": [
          "t0",
          3
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "m0_2",
          0
         ],
         "source": [
          "t0",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s0_0",
          0
         ],
         "source": [
          "t0",
          4
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "zv0_0",
          0
         ],
         "source": [
          "zr0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "h0_0",
          1
         ],
         "source": [
          "zv0_0",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      67.8,
      255.0,
      130.2,
      22.0
     ],
     "text": "p missing_file"
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "id": "step1_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      165.0,
      343.0,
      416.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.model/preset_files/missing_file_changes_nothing",
     "linecount": 2
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "id": "term",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      67.8,
      402.0,
      103.2,
      22.0
     ],
     "text": "test.terminate"
    }
   },
   {
    "box": {
     "id": "tg_step0_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      165.0,
      152.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step1_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      165.0,
      299.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "fixture_note",
     "maxclass": "comment",
     "text": "The objects under test stay on this level, in the area below, because they are wired to the steps and the assertions.",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      30.0,
      710.0,
      640.0,
      20.0
     ],
     "linecount": 1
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
      750.0,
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
      "step0",
      0
     ],
     "source": [
      "ji",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "m_s1",
      0
     ],
     "source": [
      "m",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "m",
      0
     ],
     "source": [
      "m_r0",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "pa_s0",
      0
     ],
     "source": [
      "pa",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "pa",
      0
     ],
     "source": [
      "pa_r0",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "pb_s0",
      0
     ],
     "source": [
      "pb",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "m",
      0
     ],
     "source": [
      "recall",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "recall",
      0
     ],
     "source": [
      "recall_r",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "step1",
      0
     ],
     "source": [
      "step0",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "tg_step0_a0",
      0
     ],
     "source": [
      "step0",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "term",
      0
     ],
     "source": [
      "step1",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "tg_step1_a0",
      0
     ],
     "source": [
      "step1",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "step0_a0",
      0
     ],
     "source": [
      "tg_step0_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "step1_a0",
      0
     ],
     "source": [
      "tg_step1_a0",
      0
     ]
    }
   }
  ],
  "autosave": 0
 }
}