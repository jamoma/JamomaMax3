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
   953.0,
   800.0
  ],
  "boxes": [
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
      30.0,
      20.0,
      68.4,
      22.0
     ],
     "text": "loadbang"
    }
   },
   {
    "box": {
     "id": "step0",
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
      276.2,
      22.0
     ],
     "text": "p the_button_is_off",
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
       906.0,
       694.0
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
          276.0,
          512.0,
          68.4,
          22.0
         ],
         "text": "r viewok"
        }
       },
       {
        "box": {
         "id": "h0_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          264.0,
          556.0,
          68.4,
          22.0
         ],
         "text": "int -999"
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
          646.0,
          72.0,
          242.4,
          22.0
         ],
         "text": "r record%_view_the_button_is_off_begin"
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
          646.0,
          116.0,
          45.2,
          22.0
         ],
         "text": "-999"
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
          264.0,
          600.0,
          45.2,
          22.0
         ],
         "text": "== 0"
        }
       },
       {
        "box": {
         "id": "done",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          644.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out0",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          264.0,
          644.0,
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
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          72.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          388.0,
          116.0,
          242.4,
          22.0
         ],
         "text": "s record%_view_the_button_is_off_begin"
        }
       },
       {
        "box": {
         "id": "w0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20.0,
          116.0,
          80.0,
          22.0
         ],
         "text": "delay 2000"
        }
       },
       {
        "box": {
         "id": "w0_why",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          114.0,
          116.0,
          265.6,
          20.0
         ],
         "text": "the module and the OpenGL context are made"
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
          20.0,
          160.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s1_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          116.0,
          248.0,
          56.8,
          22.0
         ],
         "text": "s view"
        }
       },
       {
        "box": {
         "id": "m1_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          116.0,
          204.0,
          45.2,
          22.0
         ],
         "text": "make"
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
          20.0,
          204.0,
          68.4,
          22.0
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
          20.0,
          248.0,
          68.4,
          22.0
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
          20.0,
          292.0,
          68.4,
          22.0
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
          20.0,
          336.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t5",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          380.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s5_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          108.0,
          468.0,
          56.8,
          22.0
         ],
         "text": "s view"
        }
       },
       {
        "box": {
         "id": "m5_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          108.0,
          424.0,
          40.0,
          22.0
         ],
         "text": "on"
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
          20.0,
          424.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w6",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20.0,
          468.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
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
          20.0,
          512.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "r0_0",
          0
         ],
         "destination": [
          "h0_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "zr0_0",
          0
         ],
         "destination": [
          "zv0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "zv0_0",
          0
         ],
         "destination": [
          "h0_0",
          1
         ],
         "midpoints": [
          656.0,
          544.0,
          322.0,
          544.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h0_0",
          0
         ],
         "destination": [
          "c0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_0",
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
          "in",
          0
         ],
         "destination": [
          "t0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t0",
          1
         ],
         "destination": [
          "s0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t0",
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
          "t1",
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
          "m1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m1_0",
          0
         ],
         "destination": [
          "s1_0",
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
          "t5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t5",
          1
         ],
         "destination": [
          "m5_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m5_0",
          0
         ],
         "destination": [
          "s5_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t5",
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
          "w6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w6",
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
          "h0_0",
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
          "done",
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
     "id": "step0_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      287.2,
      152.0,
      304.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/record%/view/the_button_is_off",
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
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      211.0,
      249.2,
      22.0
     ],
     "text": "p it_goes_on_when_the_recording_starts",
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
       901.0,
       606.0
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
          170.0,
          424.0,
          68.4,
          22.0
         ],
         "text": "r viewok"
        }
       },
       {
        "box": {
         "id": "h0_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          158.0,
          468.0,
          68.4,
          22.0
         ],
         "text": "int -999"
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
          534.0,
          72.0,
          352.6,
          22.0
         ],
         "text": "r record%_view_it_goes_on_when_the_recording_starts_begin"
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
          534.0,
          116.0,
          45.2,
          22.0
         ],
         "text": "-999"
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
          158.0,
          512.0,
          45.2,
          22.0
         ],
         "text": "== 1"
        }
       },
       {
        "box": {
         "id": "done",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          556.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out0",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          158.0,
          556.0,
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
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          72.0,
          164.0,
          22.0
         ],
         "text": "t b b b"
        }
       },
       {
        "box": {
         "id": "s0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          166.0,
          116.0,
          352.6,
          22.0
         ],
         "text": "s record%_view_it_goes_on_when_the_recording_starts_begin"
        }
       },
       {
        "box": {
         "id": "s0_1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          104.0,
          160.0,
          56.8,
          22.0
         ],
         "text": "s file"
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
          104.0,
          116.0,
          45.2,
          22.0
         ],
         "text": "path"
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
          20.0,
          116.0,
          68.4,
          22.0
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
          20.0,
          160.0,
          68.4,
          22.0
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
          20.0,
          204.0,
          68.4,
          22.0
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
          20.0,
          248.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t4",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          292.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s4_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          108.0,
          380.0,
          56.8,
          22.0
         ],
         "text": "s view"
        }
       },
       {
        "box": {
         "id": "m4_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          108.0,
          336.0,
          40.0,
          22.0
         ],
         "text": "on"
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
          20.0,
          336.0,
          68.4,
          22.0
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
          20.0,
          380.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t6",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          424.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "r0_0",
          0
         ],
         "destination": [
          "h0_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "zr0_0",
          0
         ],
         "destination": [
          "zv0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "zv0_0",
          0
         ],
         "destination": [
          "h0_0",
          1
         ],
         "midpoints": [
          544.0,
          456.0,
          216.0,
          456.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h0_0",
          0
         ],
         "destination": [
          "c0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_0",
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
          "in",
          0
         ],
         "destination": [
          "t0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t0",
          2
         ],
         "destination": [
          "s0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t0",
          1
         ],
         "destination": [
          "m0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m0_1",
          0
         ],
         "destination": [
          "s0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t0",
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
          "t4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t4",
          1
         ],
         "destination": [
          "m4_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m4_0",
          0
         ],
         "destination": [
          "s4_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t4",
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
          "t6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t6",
          1
         ],
         "destination": [
          "h0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t6",
          0
         ],
         "destination": [
          "done",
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
     "id": "step1_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      260.2,
      299.0,
      430.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/record%/view/it_goes_on_when_the_recording_starts",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      358.0,
      187.4,
      22.0
     ],
     "text": "p and_shows_the_length",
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
       963.4,
       800.0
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
          563.2,
          12470.0,
          68.4,
          22.0
         ],
         "text": "r viewok"
        }
       },
       {
        "box": {
         "id": "h0_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          504.2,
          12510.0,
          78.0,
          22.0
         ],
         "text": "int -999"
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
          643.6,
          12430.0,
          259.8,
          22.0
         ],
         "text": "r record%_view_and_shows_the_length_begin"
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
          643.6,
          12470.0,
          45.2,
          22.0
         ],
         "text": "-999"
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
          504.2,
          12550.0,
          45.2,
          22.0
         ],
         "text": "== 1"
        }
       },
       {
        "box": {
         "id": "done",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          30.0,
          12630.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out0",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          504.2,
          12630.0,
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
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          70.0,
          62.6,
          22.0
         ],
         "text": "t b b b"
        }
       },
       {
        "box": {
         "id": "s0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          263.4,
          110.0,
          259.8,
          22.0
         ],
         "text": "s record%_view_and_shows_the_length_begin"
        }
       },
       {
        "box": {
         "id": "s0_1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          51.8,
          150.0,
          45.2,
          22.0
         ],
         "text": "s px"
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
          51.8,
          110.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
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
          30.0,
          190.0,
          68.4,
          22.0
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
          30.0,
          230.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          270.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s2_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          350.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m2_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          310.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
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
          30.0,
          390.0,
          68.4,
          22.0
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
          30.0,
          430.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t4",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          470.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s4_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          550.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m4_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          510.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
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
          30.0,
          590.0,
          68.4,
          22.0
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
          30.0,
          630.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t6",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          670.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s6_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          750.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m6_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          710.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w6",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          790.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w7",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          830.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          870.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s8_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          950.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m8_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          910.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          990.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w9",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1030.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t10",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          1070.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s10_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          1150.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m10_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          1110.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w10",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1190.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w11",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1230.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t12",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          1270.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s12_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          1350.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m12_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          1310.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w12",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1390.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w13",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1430.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t14",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          1470.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s14_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          1550.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m14_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          1510.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w14",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1590.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w15",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1630.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t16",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          1670.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s16_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          1750.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m16_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          1710.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w16",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1790.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w17",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1830.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t18",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          1870.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s18_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          1950.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m18_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          1910.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w18",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1990.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w19",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2030.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t20",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          2070.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s20_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          2150.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m20_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          2110.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w20",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2190.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w21",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2230.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t22",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          2270.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s22_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          2350.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m22_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          2310.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w22",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2390.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w23",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2430.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t24",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          2470.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s24_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          2550.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m24_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          2510.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w24",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2590.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w25",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2630.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t26",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          2670.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s26_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          2750.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m26_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          2710.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w26",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2790.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w27",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2830.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t28",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          2870.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s28_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          2950.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m28_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          2910.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w28",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2990.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w29",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3030.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t30",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          3070.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s30_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          3150.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m30_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          3110.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w30",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3190.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w31",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3230.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t32",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          3270.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s32_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          3350.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m32_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          3310.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w32",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3390.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w33",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3430.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t34",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          3470.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s34_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          3550.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m34_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          3510.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w34",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3590.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w35",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3630.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t36",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          3670.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s36_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          3750.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m36_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          3710.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w36",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3790.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w37",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3830.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t38",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          3870.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s38_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          3950.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m38_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          3910.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w38",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3990.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w39",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          4030.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t40",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          4070.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s40_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          4150.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m40_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          4110.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w40",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          4190.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w41",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          4230.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t42",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          4270.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s42_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          4350.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m42_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          4310.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w42",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          4390.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w43",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          4430.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t44",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          4470.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s44_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          4550.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m44_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          4510.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w44",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          4590.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w45",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          4630.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t46",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          4670.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s46_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          4750.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m46_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          4710.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w46",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          4790.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w47",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          4830.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t48",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          4870.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s48_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          4950.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m48_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          4910.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w48",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          4990.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w49",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          5030.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t50",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          5070.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s50_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          5150.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m50_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          5110.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w50",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          5190.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w51",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          5230.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t52",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          5270.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s52_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          5350.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m52_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          5310.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w52",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          5390.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w53",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          5430.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t54",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          5470.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s54_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          5550.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m54_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          5510.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w54",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          5590.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w55",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          5630.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t56",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          5670.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s56_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          5750.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m56_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          5710.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w56",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          5790.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w57",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          5830.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t58",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          5870.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s58_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          5950.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m58_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          5910.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w58",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          5990.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w59",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          6030.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t60",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          6070.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s60_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          6150.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m60_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          6110.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w60",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          6190.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w61",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          6230.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t62",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          6270.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s62_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          6350.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m62_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          6310.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w62",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          6390.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w63",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          6430.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t64",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          6470.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s64_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          6550.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m64_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          6510.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w64",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          6590.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w65",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          6630.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t66",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          6670.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s66_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          6750.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m66_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          6710.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w66",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          6790.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w67",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          6830.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t68",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          6870.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s68_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          6950.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m68_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          6910.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w68",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          6990.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w69",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          7030.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t70",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          7070.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s70_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          7150.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m70_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          7110.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w70",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          7190.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w71",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          7230.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t72",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          7270.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s72_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          7350.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m72_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          7310.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w72",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          7390.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w73",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          7430.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t74",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          7470.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s74_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          7550.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m74_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          7510.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w74",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          7590.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w75",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          7630.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t76",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          7670.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s76_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          7750.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m76_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          7710.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w76",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          7790.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w77",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          7830.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t78",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          7870.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s78_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          7950.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m78_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          7910.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w78",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          7990.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w79",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          8030.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t80",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          8070.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s80_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          8150.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m80_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          8110.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w80",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          8190.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w81",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          8230.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t82",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          8270.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s82_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          8350.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m82_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          8310.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w82",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          8390.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w83",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          8430.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t84",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          8470.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s84_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          8550.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m84_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          8510.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w84",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          8590.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w85",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          8630.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t86",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          8670.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s86_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          8750.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m86_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          8710.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w86",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          8790.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w87",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          8830.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t88",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          8870.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s88_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          8950.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m88_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          8910.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w88",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          8990.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w89",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          9030.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t90",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          9070.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s90_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          9150.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m90_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          9110.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w90",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          9190.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w91",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          9230.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t92",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          9270.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s92_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          9350.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m92_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          9310.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w92",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          9390.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w93",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          9430.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t94",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          9470.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s94_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          9550.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m94_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          9510.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w94",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          9590.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w95",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          9630.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t96",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          9670.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s96_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          9750.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m96_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          9710.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w96",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          9790.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w97",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          9830.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t98",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          9870.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s98_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          9950.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m98_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          9910.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w98",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          9990.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w99",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          10030.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t100",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          10070.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s100_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          10150.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m100_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          10110.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w100",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          10190.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w101",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          10230.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t102",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          10270.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s102_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          10350.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m102_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          10310.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w102",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          10390.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w103",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          10430.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t104",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          10470.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s104_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          10550.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m104_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          10510.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w104",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          10590.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w105",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          10630.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t106",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          10670.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s106_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          10750.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m106_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          10710.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w106",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          10790.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w107",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          10830.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t108",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          10870.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s108_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          10950.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m108_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          10910.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w108",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          10990.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w109",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          11030.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t110",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          11070.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s110_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          11150.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m110_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          11110.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w110",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          11190.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w111",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          11230.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t112",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          11270.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s112_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          11350.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m112_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          11310.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w112",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          11390.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w113",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          11430.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t114",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          11470.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s114_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          11550.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m114_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          11510.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w114",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          11590.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w115",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          11630.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t116",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          11670.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s116_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          11750.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m116_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          11710.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w116",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          11790.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w117",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          11830.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t118",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          11870.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s118_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          11950.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m118_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          11910.0,
          97.4,
          22.0
         ],
         "text": "solid 255 0 0"
        }
       },
       {
        "box": {
         "id": "w118",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          11990.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w119",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          12030.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w120",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          12070.0,
          74.2,
          22.0
         ],
         "text": "delay 800"
        }
       },
       {
        "box": {
         "id": "w120_why",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          12070.0,
          143.8,
          20.0
         ],
         "text": "the time is asked for"
        }
       },
       {
        "box": {
         "id": "w121",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          12110.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w122",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          12150.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w123",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          12190.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w124",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          12230.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t125",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          12270.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s125_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          106.4,
          12350.0,
          56.8,
          22.0
         ],
         "text": "s view"
        }
       },
       {
        "box": {
         "id": "m125_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          106.4,
          12310.0,
          103.2,
          22.0
         ],
         "text": "shows 00:00:02"
        }
       },
       {
        "box": {
         "id": "w125",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          12390.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w126",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          12430.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t127",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          12470.0,
          57.0,
          22.0
         ],
         "text": "t b b"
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
          12680.0,
          20.0,
          20.0
         ]
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "r0_0",
          0
         ],
         "destination": [
          "h0_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "zr0_0",
          0
         ],
         "destination": [
          "zv0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "zv0_0",
          0
         ],
         "destination": [
          "h0_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h0_0",
          0
         ],
         "destination": [
          "c0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_0",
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
          "in",
          0
         ],
         "destination": [
          "t0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t0",
          2
         ],
         "destination": [
          "s0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t0",
          1
         ],
         "destination": [
          "m0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m0_1",
          0
         ],
         "destination": [
          "s0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t0",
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
          "t2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t2",
          1
         ],
         "destination": [
          "m2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m2_0",
          0
         ],
         "destination": [
          "s2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t2",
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
          "t4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t4",
          1
         ],
         "destination": [
          "m4_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m4_0",
          0
         ],
         "destination": [
          "s4_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t4",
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
          "t6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t6",
          1
         ],
         "destination": [
          "m6_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m6_0",
          0
         ],
         "destination": [
          "s6_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t6",
          0
         ],
         "destination": [
          "w6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w6",
          0
         ],
         "destination": [
          "w7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w7",
          0
         ],
         "destination": [
          "t8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t8",
          1
         ],
         "destination": [
          "m8_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m8_0",
          0
         ],
         "destination": [
          "s8_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t8",
          0
         ],
         "destination": [
          "w8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w8",
          0
         ],
         "destination": [
          "w9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w9",
          0
         ],
         "destination": [
          "t10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t10",
          1
         ],
         "destination": [
          "m10_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m10_0",
          0
         ],
         "destination": [
          "s10_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t10",
          0
         ],
         "destination": [
          "w10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w10",
          0
         ],
         "destination": [
          "w11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w11",
          0
         ],
         "destination": [
          "t12",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t12",
          1
         ],
         "destination": [
          "m12_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m12_0",
          0
         ],
         "destination": [
          "s12_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t12",
          0
         ],
         "destination": [
          "w12",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w12",
          0
         ],
         "destination": [
          "w13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w13",
          0
         ],
         "destination": [
          "t14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t14",
          1
         ],
         "destination": [
          "m14_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m14_0",
          0
         ],
         "destination": [
          "s14_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t14",
          0
         ],
         "destination": [
          "w14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w14",
          0
         ],
         "destination": [
          "w15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w15",
          0
         ],
         "destination": [
          "t16",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t16",
          1
         ],
         "destination": [
          "m16_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m16_0",
          0
         ],
         "destination": [
          "s16_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t16",
          0
         ],
         "destination": [
          "w16",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w16",
          0
         ],
         "destination": [
          "w17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w17",
          0
         ],
         "destination": [
          "t18",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t18",
          1
         ],
         "destination": [
          "m18_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m18_0",
          0
         ],
         "destination": [
          "s18_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t18",
          0
         ],
         "destination": [
          "w18",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w18",
          0
         ],
         "destination": [
          "w19",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w19",
          0
         ],
         "destination": [
          "t20",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t20",
          1
         ],
         "destination": [
          "m20_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m20_0",
          0
         ],
         "destination": [
          "s20_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t20",
          0
         ],
         "destination": [
          "w20",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w20",
          0
         ],
         "destination": [
          "w21",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w21",
          0
         ],
         "destination": [
          "t22",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t22",
          1
         ],
         "destination": [
          "m22_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m22_0",
          0
         ],
         "destination": [
          "s22_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t22",
          0
         ],
         "destination": [
          "w22",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w22",
          0
         ],
         "destination": [
          "w23",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w23",
          0
         ],
         "destination": [
          "t24",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t24",
          1
         ],
         "destination": [
          "m24_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m24_0",
          0
         ],
         "destination": [
          "s24_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t24",
          0
         ],
         "destination": [
          "w24",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w24",
          0
         ],
         "destination": [
          "w25",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w25",
          0
         ],
         "destination": [
          "t26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t26",
          1
         ],
         "destination": [
          "m26_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m26_0",
          0
         ],
         "destination": [
          "s26_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t26",
          0
         ],
         "destination": [
          "w26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w26",
          0
         ],
         "destination": [
          "w27",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w27",
          0
         ],
         "destination": [
          "t28",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t28",
          1
         ],
         "destination": [
          "m28_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m28_0",
          0
         ],
         "destination": [
          "s28_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t28",
          0
         ],
         "destination": [
          "w28",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w28",
          0
         ],
         "destination": [
          "w29",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w29",
          0
         ],
         "destination": [
          "t30",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t30",
          1
         ],
         "destination": [
          "m30_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m30_0",
          0
         ],
         "destination": [
          "s30_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t30",
          0
         ],
         "destination": [
          "w30",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w30",
          0
         ],
         "destination": [
          "w31",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w31",
          0
         ],
         "destination": [
          "t32",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t32",
          1
         ],
         "destination": [
          "m32_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m32_0",
          0
         ],
         "destination": [
          "s32_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t32",
          0
         ],
         "destination": [
          "w32",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w32",
          0
         ],
         "destination": [
          "w33",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w33",
          0
         ],
         "destination": [
          "t34",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t34",
          1
         ],
         "destination": [
          "m34_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m34_0",
          0
         ],
         "destination": [
          "s34_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t34",
          0
         ],
         "destination": [
          "w34",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w34",
          0
         ],
         "destination": [
          "w35",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w35",
          0
         ],
         "destination": [
          "t36",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t36",
          1
         ],
         "destination": [
          "m36_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m36_0",
          0
         ],
         "destination": [
          "s36_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t36",
          0
         ],
         "destination": [
          "w36",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w36",
          0
         ],
         "destination": [
          "w37",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w37",
          0
         ],
         "destination": [
          "t38",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t38",
          1
         ],
         "destination": [
          "m38_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m38_0",
          0
         ],
         "destination": [
          "s38_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t38",
          0
         ],
         "destination": [
          "w38",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w38",
          0
         ],
         "destination": [
          "w39",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w39",
          0
         ],
         "destination": [
          "t40",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t40",
          1
         ],
         "destination": [
          "m40_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m40_0",
          0
         ],
         "destination": [
          "s40_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t40",
          0
         ],
         "destination": [
          "w40",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w40",
          0
         ],
         "destination": [
          "w41",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w41",
          0
         ],
         "destination": [
          "t42",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t42",
          1
         ],
         "destination": [
          "m42_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m42_0",
          0
         ],
         "destination": [
          "s42_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t42",
          0
         ],
         "destination": [
          "w42",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w42",
          0
         ],
         "destination": [
          "w43",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w43",
          0
         ],
         "destination": [
          "t44",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t44",
          1
         ],
         "destination": [
          "m44_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m44_0",
          0
         ],
         "destination": [
          "s44_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t44",
          0
         ],
         "destination": [
          "w44",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w44",
          0
         ],
         "destination": [
          "w45",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w45",
          0
         ],
         "destination": [
          "t46",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t46",
          1
         ],
         "destination": [
          "m46_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m46_0",
          0
         ],
         "destination": [
          "s46_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t46",
          0
         ],
         "destination": [
          "w46",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w46",
          0
         ],
         "destination": [
          "w47",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w47",
          0
         ],
         "destination": [
          "t48",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t48",
          1
         ],
         "destination": [
          "m48_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m48_0",
          0
         ],
         "destination": [
          "s48_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t48",
          0
         ],
         "destination": [
          "w48",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w48",
          0
         ],
         "destination": [
          "w49",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w49",
          0
         ],
         "destination": [
          "t50",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t50",
          1
         ],
         "destination": [
          "m50_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m50_0",
          0
         ],
         "destination": [
          "s50_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t50",
          0
         ],
         "destination": [
          "w50",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w50",
          0
         ],
         "destination": [
          "w51",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w51",
          0
         ],
         "destination": [
          "t52",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t52",
          1
         ],
         "destination": [
          "m52_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m52_0",
          0
         ],
         "destination": [
          "s52_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t52",
          0
         ],
         "destination": [
          "w52",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w52",
          0
         ],
         "destination": [
          "w53",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w53",
          0
         ],
         "destination": [
          "t54",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t54",
          1
         ],
         "destination": [
          "m54_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m54_0",
          0
         ],
         "destination": [
          "s54_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t54",
          0
         ],
         "destination": [
          "w54",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w54",
          0
         ],
         "destination": [
          "w55",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w55",
          0
         ],
         "destination": [
          "t56",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t56",
          1
         ],
         "destination": [
          "m56_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m56_0",
          0
         ],
         "destination": [
          "s56_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t56",
          0
         ],
         "destination": [
          "w56",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w56",
          0
         ],
         "destination": [
          "w57",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w57",
          0
         ],
         "destination": [
          "t58",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t58",
          1
         ],
         "destination": [
          "m58_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m58_0",
          0
         ],
         "destination": [
          "s58_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t58",
          0
         ],
         "destination": [
          "w58",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w58",
          0
         ],
         "destination": [
          "w59",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w59",
          0
         ],
         "destination": [
          "t60",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t60",
          1
         ],
         "destination": [
          "m60_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m60_0",
          0
         ],
         "destination": [
          "s60_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t60",
          0
         ],
         "destination": [
          "w60",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w60",
          0
         ],
         "destination": [
          "w61",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w61",
          0
         ],
         "destination": [
          "t62",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t62",
          1
         ],
         "destination": [
          "m62_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m62_0",
          0
         ],
         "destination": [
          "s62_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t62",
          0
         ],
         "destination": [
          "w62",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w62",
          0
         ],
         "destination": [
          "w63",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w63",
          0
         ],
         "destination": [
          "t64",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t64",
          1
         ],
         "destination": [
          "m64_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m64_0",
          0
         ],
         "destination": [
          "s64_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t64",
          0
         ],
         "destination": [
          "w64",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w64",
          0
         ],
         "destination": [
          "w65",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w65",
          0
         ],
         "destination": [
          "t66",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t66",
          1
         ],
         "destination": [
          "m66_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m66_0",
          0
         ],
         "destination": [
          "s66_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t66",
          0
         ],
         "destination": [
          "w66",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w66",
          0
         ],
         "destination": [
          "w67",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w67",
          0
         ],
         "destination": [
          "t68",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t68",
          1
         ],
         "destination": [
          "m68_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m68_0",
          0
         ],
         "destination": [
          "s68_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t68",
          0
         ],
         "destination": [
          "w68",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w68",
          0
         ],
         "destination": [
          "w69",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w69",
          0
         ],
         "destination": [
          "t70",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t70",
          1
         ],
         "destination": [
          "m70_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m70_0",
          0
         ],
         "destination": [
          "s70_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t70",
          0
         ],
         "destination": [
          "w70",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w70",
          0
         ],
         "destination": [
          "w71",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w71",
          0
         ],
         "destination": [
          "t72",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t72",
          1
         ],
         "destination": [
          "m72_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m72_0",
          0
         ],
         "destination": [
          "s72_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t72",
          0
         ],
         "destination": [
          "w72",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w72",
          0
         ],
         "destination": [
          "w73",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w73",
          0
         ],
         "destination": [
          "t74",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t74",
          1
         ],
         "destination": [
          "m74_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m74_0",
          0
         ],
         "destination": [
          "s74_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t74",
          0
         ],
         "destination": [
          "w74",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w74",
          0
         ],
         "destination": [
          "w75",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w75",
          0
         ],
         "destination": [
          "t76",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t76",
          1
         ],
         "destination": [
          "m76_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m76_0",
          0
         ],
         "destination": [
          "s76_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t76",
          0
         ],
         "destination": [
          "w76",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w76",
          0
         ],
         "destination": [
          "w77",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w77",
          0
         ],
         "destination": [
          "t78",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t78",
          1
         ],
         "destination": [
          "m78_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m78_0",
          0
         ],
         "destination": [
          "s78_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t78",
          0
         ],
         "destination": [
          "w78",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w78",
          0
         ],
         "destination": [
          "w79",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w79",
          0
         ],
         "destination": [
          "t80",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t80",
          1
         ],
         "destination": [
          "m80_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m80_0",
          0
         ],
         "destination": [
          "s80_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t80",
          0
         ],
         "destination": [
          "w80",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w80",
          0
         ],
         "destination": [
          "w81",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w81",
          0
         ],
         "destination": [
          "t82",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t82",
          1
         ],
         "destination": [
          "m82_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m82_0",
          0
         ],
         "destination": [
          "s82_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t82",
          0
         ],
         "destination": [
          "w82",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w82",
          0
         ],
         "destination": [
          "w83",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w83",
          0
         ],
         "destination": [
          "t84",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t84",
          1
         ],
         "destination": [
          "m84_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m84_0",
          0
         ],
         "destination": [
          "s84_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t84",
          0
         ],
         "destination": [
          "w84",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w84",
          0
         ],
         "destination": [
          "w85",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w85",
          0
         ],
         "destination": [
          "t86",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t86",
          1
         ],
         "destination": [
          "m86_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m86_0",
          0
         ],
         "destination": [
          "s86_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t86",
          0
         ],
         "destination": [
          "w86",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w86",
          0
         ],
         "destination": [
          "w87",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w87",
          0
         ],
         "destination": [
          "t88",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t88",
          1
         ],
         "destination": [
          "m88_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m88_0",
          0
         ],
         "destination": [
          "s88_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t88",
          0
         ],
         "destination": [
          "w88",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w88",
          0
         ],
         "destination": [
          "w89",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w89",
          0
         ],
         "destination": [
          "t90",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t90",
          1
         ],
         "destination": [
          "m90_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m90_0",
          0
         ],
         "destination": [
          "s90_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t90",
          0
         ],
         "destination": [
          "w90",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w90",
          0
         ],
         "destination": [
          "w91",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w91",
          0
         ],
         "destination": [
          "t92",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t92",
          1
         ],
         "destination": [
          "m92_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m92_0",
          0
         ],
         "destination": [
          "s92_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t92",
          0
         ],
         "destination": [
          "w92",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w92",
          0
         ],
         "destination": [
          "w93",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w93",
          0
         ],
         "destination": [
          "t94",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t94",
          1
         ],
         "destination": [
          "m94_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m94_0",
          0
         ],
         "destination": [
          "s94_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t94",
          0
         ],
         "destination": [
          "w94",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w94",
          0
         ],
         "destination": [
          "w95",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w95",
          0
         ],
         "destination": [
          "t96",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t96",
          1
         ],
         "destination": [
          "m96_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m96_0",
          0
         ],
         "destination": [
          "s96_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t96",
          0
         ],
         "destination": [
          "w96",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w96",
          0
         ],
         "destination": [
          "w97",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w97",
          0
         ],
         "destination": [
          "t98",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t98",
          1
         ],
         "destination": [
          "m98_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m98_0",
          0
         ],
         "destination": [
          "s98_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t98",
          0
         ],
         "destination": [
          "w98",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w98",
          0
         ],
         "destination": [
          "w99",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w99",
          0
         ],
         "destination": [
          "t100",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t100",
          1
         ],
         "destination": [
          "m100_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m100_0",
          0
         ],
         "destination": [
          "s100_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t100",
          0
         ],
         "destination": [
          "w100",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w100",
          0
         ],
         "destination": [
          "w101",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w101",
          0
         ],
         "destination": [
          "t102",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t102",
          1
         ],
         "destination": [
          "m102_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m102_0",
          0
         ],
         "destination": [
          "s102_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t102",
          0
         ],
         "destination": [
          "w102",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w102",
          0
         ],
         "destination": [
          "w103",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w103",
          0
         ],
         "destination": [
          "t104",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t104",
          1
         ],
         "destination": [
          "m104_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m104_0",
          0
         ],
         "destination": [
          "s104_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t104",
          0
         ],
         "destination": [
          "w104",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w104",
          0
         ],
         "destination": [
          "w105",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w105",
          0
         ],
         "destination": [
          "t106",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t106",
          1
         ],
         "destination": [
          "m106_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m106_0",
          0
         ],
         "destination": [
          "s106_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t106",
          0
         ],
         "destination": [
          "w106",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w106",
          0
         ],
         "destination": [
          "w107",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w107",
          0
         ],
         "destination": [
          "t108",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t108",
          1
         ],
         "destination": [
          "m108_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m108_0",
          0
         ],
         "destination": [
          "s108_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t108",
          0
         ],
         "destination": [
          "w108",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w108",
          0
         ],
         "destination": [
          "w109",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w109",
          0
         ],
         "destination": [
          "t110",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t110",
          1
         ],
         "destination": [
          "m110_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m110_0",
          0
         ],
         "destination": [
          "s110_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t110",
          0
         ],
         "destination": [
          "w110",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w110",
          0
         ],
         "destination": [
          "w111",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w111",
          0
         ],
         "destination": [
          "t112",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t112",
          1
         ],
         "destination": [
          "m112_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m112_0",
          0
         ],
         "destination": [
          "s112_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t112",
          0
         ],
         "destination": [
          "w112",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w112",
          0
         ],
         "destination": [
          "w113",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w113",
          0
         ],
         "destination": [
          "t114",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t114",
          1
         ],
         "destination": [
          "m114_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m114_0",
          0
         ],
         "destination": [
          "s114_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t114",
          0
         ],
         "destination": [
          "w114",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w114",
          0
         ],
         "destination": [
          "w115",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w115",
          0
         ],
         "destination": [
          "t116",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t116",
          1
         ],
         "destination": [
          "m116_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m116_0",
          0
         ],
         "destination": [
          "s116_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t116",
          0
         ],
         "destination": [
          "w116",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w116",
          0
         ],
         "destination": [
          "w117",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w117",
          0
         ],
         "destination": [
          "t118",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t118",
          1
         ],
         "destination": [
          "m118_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m118_0",
          0
         ],
         "destination": [
          "s118_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t118",
          0
         ],
         "destination": [
          "w118",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w118",
          0
         ],
         "destination": [
          "w119",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w119",
          0
         ],
         "destination": [
          "w120",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w120",
          0
         ],
         "destination": [
          "w121",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w121",
          0
         ],
         "destination": [
          "w122",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w122",
          0
         ],
         "destination": [
          "w123",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w123",
          0
         ],
         "destination": [
          "w124",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w124",
          0
         ],
         "destination": [
          "t125",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t125",
          1
         ],
         "destination": [
          "m125_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m125_0",
          0
         ],
         "destination": [
          "s125_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t125",
          0
         ],
         "destination": [
          "w125",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w125",
          0
         ],
         "destination": [
          "w126",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w126",
          0
         ],
         "destination": [
          "t127",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t127",
          1
         ],
         "destination": [
          "h0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t127",
          0
         ],
         "destination": [
          "done",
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
     "id": "step2_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      198.4,
      446.0,
      333.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/record%/view/and_shows_the_length",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      505.0,
      160.4,
      22.0
     ],
     "text": "p pressing_it_again_stops",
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
       793.0,
       650.0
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
          144.0,
          468.0,
          68.4,
          22.0
         ],
         "text": "r viewok"
        }
       },
       {
        "box": {
         "id": "h0_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          132.0,
          512.0,
          68.4,
          22.0
         ],
         "text": "int -999"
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
          500.0,
          72.0,
          277.2,
          22.0
         ],
         "text": "r record%_view_pressing_it_again_stops_begin"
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
          500.0,
          116.0,
          45.2,
          22.0
         ],
         "text": "-999"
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
          132.0,
          556.0,
          45.2,
          22.0
         ],
         "text": "== 0"
        }
       },
       {
        "box": {
         "id": "done",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          600.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out0",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          132.0,
          600.0,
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
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          72.0,
          204.0,
          22.0
         ],
         "text": "t b b b"
        }
       },
       {
        "box": {
         "id": "s0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          206.0,
          116.0,
          277.2,
          22.0
         ],
         "text": "s record%_view_pressing_it_again_stops_begin"
        }
       },
       {
        "box": {
         "id": "s0_1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          238.0,
          160.0,
          56.8,
          22.0
         ],
         "text": "s view"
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
          128.0,
          116.0,
          62.6,
          22.0
         ],
         "text": "press 0"
        }
       },
       {
        "box": {
         "id": "w0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20.0,
          116.0,
          74.2,
          22.0
         ],
         "text": "delay 800"
        }
       },
       {
        "box": {
         "id": "w0_why",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          104.0,
          160.0,
          126.4,
          20.0
         ],
         "text": "the file is closed"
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
          20.0,
          160.0,
          68.4,
          22.0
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
          20.0,
          204.0,
          68.4,
          22.0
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
          20.0,
          248.0,
          68.4,
          22.0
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
          20.0,
          292.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t5",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          336.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s5_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          108.0,
          424.0,
          56.8,
          22.0
         ],
         "text": "s view"
        }
       },
       {
        "box": {
         "id": "m5_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          108.0,
          380.0,
          40.0,
          22.0
         ],
         "text": "on"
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
          20.0,
          380.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w6",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20.0,
          424.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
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
          20.0,
          468.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "r0_0",
          0
         ],
         "destination": [
          "h0_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "zr0_0",
          0
         ],
         "destination": [
          "zv0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "zv0_0",
          0
         ],
         "destination": [
          "h0_0",
          1
         ],
         "midpoints": [
          510.0,
          500.0,
          190.0,
          500.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h0_0",
          0
         ],
         "destination": [
          "c0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_0",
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
          "in",
          0
         ],
         "destination": [
          "t0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t0",
          2
         ],
         "destination": [
          "s0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t0",
          1
         ],
         "destination": [
          "m0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m0_1",
          0
         ],
         "destination": [
          "s0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t0",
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
          "t5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t5",
          1
         ],
         "destination": [
          "m5_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m5_0",
          0
         ],
         "destination": [
          "s5_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t5",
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
          "w6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w6",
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
          "h0_0",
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
          "done",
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
     "id": "step3_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      171.4,
      593.0,
      342.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/record%/view/pressing_it_again_stops",
     "linecount": 2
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
      30.0,
      652.0,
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
      287.2,
      108.0,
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
      260.2,
      255.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      198.4,
      402.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step3_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      171.4,
      549.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "fixture",
     "maxclass": "newobj",
     "text": "p fixture",
     "numinlets": 0,
     "numoutlets": 0,
     "patching_rect": [
      30.0,
      718.0,
      70.0,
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
       884.6,
       150.0
      ],
      "boxes": [
       {
        "box": {
         "id": "px",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          734.2,
          64.0,
          126.4,
          22.0
         ],
         "text": "js video_pixels.js"
        }
       },
       {
        "box": {
         "id": "px_r0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          734.2,
          20.0,
          45.2,
          22.0
         ],
         "text": "r px"
        }
       },
       {
        "box": {
         "id": "up",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          260.0,
          64.0,
          80.0,
          22.0
         ],
         "text": "jit.gl.pix",
         "varname": "up"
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
          20.0,
          20.0,
          196.0,
          22.0
         ],
         "text": "jit.world @visible 0 @enable 1"
        }
       },
       {
        "box": {
         "id": "up_r0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          260.0,
          20.0,
          62.6,
          22.0
         ],
         "text": "r pxsrc"
        }
       },
       {
        "box": {
         "id": "px_s0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          734.2,
          108.0,
          62.6,
          22.0
         ],
         "text": "s pxsrc"
        }
       },
       {
        "box": {
         "id": "file_r0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          540.6,
          20.0,
          56.8,
          22.0
         ],
         "text": "r file"
        }
       },
       {
        "box": {
         "id": "view",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          378.0,
          64.0,
          120.6,
          22.0
         ],
         "text": "js record_view.js"
        }
       },
       {
        "box": {
         "id": "sw",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          540.6,
          108.0,
          138.0,
          22.0
         ],
         "text": "j.send /viewfx/write"
        }
       },
       {
        "box": {
         "id": "file",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          540.6,
          64.0,
          149.6,
          22.0
         ],
         "text": "js record_file.js view"
        }
       },
       {
        "box": {
         "id": "view_r0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          378.0,
          20.0,
          56.8,
          22.0
         ],
         "text": "r view"
        }
       },
       {
        "box": {
         "id": "view_s0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          378.0,
          108.0,
          68.4,
          22.0
         ],
         "text": "s viewok"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "view_r0",
          0
         ],
         "destination": [
          "view",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "view",
          0
         ],
         "destination": [
          "view_s0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "file_r0",
          0
         ],
         "destination": [
          "file",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "px_r0",
          0
         ],
         "destination": [
          "px",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "px",
          0
         ],
         "destination": [
          "px_s0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "up_r0",
          0
         ],
         "destination": [
          "up",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "file",
          0
         ],
         "destination": [
          "sw",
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
     "source": [
      "loadbang",
      0
     ],
     "destination": [
      "step0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step0",
      1
     ],
     "destination": [
      "tg_step0_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step0",
      0
     ],
     "destination": [
      "step1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step1",
      1
     ],
     "destination": [
      "tg_step1_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step1",
      0
     ],
     "destination": [
      "step2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      1
     ],
     "destination": [
      "tg_step2_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      0
     ],
     "destination": [
      "step3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step3",
      1
     ],
     "destination": [
      "tg_step3_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step3",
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
      "tg_step0_a0",
      0
     ],
     "destination": [
      "step0_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step1_a0",
      0
     ],
     "destination": [
      "step1_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step2_a0",
      0
     ],
     "destination": [
      "step2_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step3_a0",
      0
     ],
     "destination": [
      "step3_a0",
      0
     ]
    }
   }
  ]
 }
}