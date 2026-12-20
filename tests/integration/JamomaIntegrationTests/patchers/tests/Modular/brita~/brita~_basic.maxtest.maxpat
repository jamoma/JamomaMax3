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
   1200.0,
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
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      64.0,
      45.2,
      22.0
     ],
     "text": "p start",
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
       680.0,
       386.0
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
          354.0,
          20.0,
          30.0,
          30.0
         ]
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
          444.0,
          336.0,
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
          354.0,
          72.0,
          51.0,
          22.0
         ],
         "text": "t b 1"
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
          386.0,
          116.0,
          62.6,
          22.0
         ],
         "text": "s a_dsp"
        }
       },
       {
        "box": {
         "id": "w0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          464.0,
          72.0,
          74.2,
          22.0
         ],
         "text": "dspstate~"
        }
       },
       {
        "box": {
         "id": "w0_sel",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "bang",
          ""
         ],
         "patching_rect": [
          464.0,
          116.0,
          39.0,
          22.0
         ],
         "text": "sel 1"
        }
       },
       {
        "box": {
         "id": "w0_once",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "bang",
          "bang"
         ],
         "patching_rect": [
          408.0,
          160.0,
          60.0,
          22.0
         ],
         "text": "onebang 1"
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
          20.0,
          116.0,
          330.0,
          20.0
         ],
         "text": "dspstate~ sends 1 when audio runs: a delay would end before it on the scheduler thread (Overdrive)"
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
          408.0,
          204.0,
          101.2,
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
          586.0,
          248.0,
          74.2,
          22.0
         ],
         "text": "s a_count"
        }
       },
       {
        "box": {
         "id": "w1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          408.0,
          248.0,
          74.2,
          22.0
         ],
         "text": "delay 100"
        }
       },
       {
        "box": {
         "id": "w1_why",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          498.0,
          248.0,
          80.0,
          20.0
         ],
         "text": "audio runs"
        }
       },
       {
        "box": {
         "id": "w2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          444.0,
          292.0,
          80.0,
          22.0
         ],
         "text": "delay 2000"
        }
       },
       {
        "box": {
         "id": "w2_why",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          264.0,
          292.0,
          172.8,
          20.0
         ],
         "text": "the models and views start"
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
          "w0",
          0
         ],
         "destination": [
          "w0_sel",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w0_sel",
          0
         ],
         "destination": [
          "w0_once",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w0_once",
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
     "id": "step1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 7,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      108.0,
      118.0,
      22.0
     ],
     "text": "p preset_default",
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
       940.0,
       430.0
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
          188.0,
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
          20.0,
          160.0,
          97.4,
          22.0
         ],
         "text": "r zzbr_offset"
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
          174.0,
          204.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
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
          174.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.000000"
        }
       },
       {
        "box": {
         "id": "c0_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          174.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c0_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          174.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r1_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          82.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzbr_puck"
        }
       },
       {
        "box": {
         "id": "o1_0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          82.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "unpack 0. 0."
        }
       },
       {
        "box": {
         "id": "h1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          286.0,
          204.0,
          74.2,
          22.0
         ],
         "text": "float -9."
        }
       },
       {
        "box": {
         "id": "c1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          286.0,
          248.0,
          85.8,
          22.0
         ],
         "text": "- -0.118644"
        }
       },
       {
        "box": {
         "id": "c1_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          286.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c1_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          286.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r2_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          642.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzbr_puck"
        }
       },
       {
        "box": {
         "id": "o2_0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          642.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "unpack 0. 0."
        }
       },
       {
        "box": {
         "id": "h2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          380.0,
          204.0,
          74.2,
          22.0
         ],
         "text": "float -9."
        }
       },
       {
        "box": {
         "id": "c2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          380.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.211864"
        }
       },
       {
        "box": {
         "id": "c2_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          380.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c2_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          380.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r3_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          648.0,
          160.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_thr"
        }
       },
       {
        "box": {
         "id": "h3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          470.0,
          204.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          470.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 1.499575"
        }
       },
       {
        "box": {
         "id": "c3_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          470.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c3_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          470.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r4_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          744.0,
          160.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_att"
        }
       },
       {
        "box": {
         "id": "h4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          584.0,
          204.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          584.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.535465"
        }
       },
       {
        "box": {
         "id": "c4_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          584.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c4_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          584.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r5_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          840.0,
          160.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_dec"
        }
       },
       {
        "box": {
         "id": "h5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          204.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.535465"
        }
       },
       {
        "box": {
         "id": "c5_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c5_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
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
          136.0,
          380.0,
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
          174.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out1",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          286.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out2",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          380.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out3",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          470.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out4",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          584.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out5",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          761.6,
          380.0,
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
          188.0,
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
          546.0,
          160.0,
          68.4,
          22.0
         ],
         "text": "s br_msg"
        }
       },
       {
        "box": {
         "id": "m0_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          448.0,
          116.0,
          178.6,
          22.0
         ],
         "text": "menu:choose presets default"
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
          188.0,
          116.0,
          74.2,
          22.0
         ],
         "text": "deferlow"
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
          272.0,
          160.0,
          265.6,
          20.0
         ],
         "text": "the preset is recalled and the mix is made"
        }
       },
       {
        "box": {
         "id": "t1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 7,
         "outlettype": [
          "",
          "",
          "",
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          148.0,
          160.0,
          109.0,
          22.0
         ],
         "text": "t b b b b b b b"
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
          "c0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_1",
          0
         ],
         "destination": [
          "c0_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r1_0",
          0
         ],
         "destination": [
          "o1_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o1_0_0",
          0
         ],
         "destination": [
          "h1_0",
          1
         ],
         "midpoints": [
          92.0,
          148.0,
          350.0,
          148.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h1_0",
          0
         ],
         "destination": [
          "c1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c1_0",
          0
         ],
         "destination": [
          "c1_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c1_1",
          0
         ],
         "destination": [
          "c1_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r2_0",
          0
         ],
         "destination": [
          "o2_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o2_0_0",
          1
         ],
         "destination": [
          "h2_0",
          1
         ],
         "midpoints": [
          724.0,
          148.0,
          444.0,
          148.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h2_0",
          0
         ],
         "destination": [
          "c2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_0",
          0
         ],
         "destination": [
          "c2_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_1",
          0
         ],
         "destination": [
          "c2_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r3_0",
          0
         ],
         "destination": [
          "h3_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h3_0",
          0
         ],
         "destination": [
          "c3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_0",
          0
         ],
         "destination": [
          "c3_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_1",
          0
         ],
         "destination": [
          "c3_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r4_0",
          0
         ],
         "destination": [
          "h4_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h4_0",
          0
         ],
         "destination": [
          "c4_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_0",
          0
         ],
         "destination": [
          "c4_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_1",
          0
         ],
         "destination": [
          "c4_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r5_0",
          0
         ],
         "destination": [
          "h5_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h5_0",
          0
         ],
         "destination": [
          "c5_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_0",
          0
         ],
         "destination": [
          "c5_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_1",
          0
         ],
         "destination": [
          "c5_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_2",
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
          "c1_2",
          0
         ],
         "destination": [
          "out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_2",
          0
         ],
         "destination": [
          "out2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_2",
          0
         ],
         "destination": [
          "out3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_2",
          0
         ],
         "destination": [
          "out4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_2",
          0
         ],
         "destination": [
          "out5",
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
          "m0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m0_0",
          0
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
          6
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
          "t1",
          5
         ],
         "destination": [
          "h1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          4
         ],
         "destination": [
          "h2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          3
         ],
         "destination": [
          "h3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          2
         ],
         "destination": [
          "h4_0",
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
          "h5_0",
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
          "done",
          0
         ],
         "midpoints": [
          158.0,
          368.0,
          146.0,
          368.0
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
      46.5,
      481.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/default_offset",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step1_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      803.6,
      481.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/default_puck_x",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step1_a2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      79.5,
      386.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/default_puck_y",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step1_a3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      738.4,
      386.0,
      365.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/default_threshold_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step1_a4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      696.4,
      291.0,
      407.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/default_response_attack_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step1_a5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      699.0,
      196.0,
      404.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/default_response_decay_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 7,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      540.0,
      187.8,
      22.0
     ],
     "text": "p preset_Barking_Flange_Tube",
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
       1190.0,
       530.0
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
          455.6,
          230.0,
          97.4,
          22.0
         ],
         "text": "r zzbr_offset"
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
          377.2,
          270.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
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
          377.2,
          310.0,
          80.0,
          22.0
         ],
         "text": "- 1.000000"
        }
       },
       {
        "box": {
         "id": "c0_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          377.2,
          350.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c0_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          377.2,
          390.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r1_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          577.0,
          190.0,
          85.8,
          22.0
         ],
         "text": "r zzbr_puck"
        }
       },
       {
        "box": {
         "id": "o1_0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          577.0,
          230.0,
          91.6,
          22.0
         ],
         "text": "unpack 0. 0."
        }
       },
       {
        "box": {
         "id": "h1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          521.8,
          270.0,
          74.2,
          22.0
         ],
         "text": "float -9."
        }
       },
       {
        "box": {
         "id": "c1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          521.8,
          310.0,
          80.0,
          22.0
         ],
         "text": "- 0.000000"
        }
       },
       {
        "box": {
         "id": "c1_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          521.8,
          350.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c1_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          521.8,
          390.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r2_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          692.6,
          190.0,
          85.8,
          22.0
         ],
         "text": "r zzbr_puck"
        }
       },
       {
        "box": {
         "id": "o2_0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          692.6,
          230.0,
          91.6,
          22.0
         ],
         "text": "unpack 0. 0."
        }
       },
       {
        "box": {
         "id": "h2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          692.6,
          270.0,
          74.2,
          22.0
         ],
         "text": "float -9."
        }
       },
       {
        "box": {
         "id": "c2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          692.6,
          310.0,
          80.0,
          22.0
         ],
         "text": "- 0.000000"
        }
       },
       {
        "box": {
         "id": "c2_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          692.6,
          350.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c2_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          692.6,
          390.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r3_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          886.6,
          230.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_thr"
        }
       },
       {
        "box": {
         "id": "h3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          808.2,
          270.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          808.2,
          310.0,
          91.6,
          22.0
         ],
         "text": "- -17.461552"
        }
       },
       {
        "box": {
         "id": "c3_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          808.2,
          350.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c3_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          808.2,
          390.0,
          109.0,
          22.0
         ],
         "text": "< 0.00174615525"
        }
       },
       {
        "box": {
         "id": "r4_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1019.6,
          230.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_att"
        }
       },
       {
        "box": {
         "id": "h4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          941.2,
          270.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          941.2,
          310.0,
          80.0,
          22.0
         ],
         "text": "- 0.500112"
        }
       },
       {
        "box": {
         "id": "c4_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          941.2,
          350.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c4_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          941.2,
          390.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r5_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1141.0,
          230.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_dec"
        }
       },
       {
        "box": {
         "id": "h5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1062.6,
          270.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1062.6,
          310.0,
          80.0,
          22.0
         ],
         "text": "- 0.500112"
        }
       },
       {
        "box": {
         "id": "c5_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1062.6,
          350.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c5_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          1062.6,
          390.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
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
          470.0,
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
          377.2,
          470.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out1",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          521.8,
          470.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out2",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          692.6,
          470.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out3",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          808.2,
          470.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out4",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          941.2,
          470.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out5",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          1062.6,
          470.0,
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
          30.0,
          70.0,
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
          62.0,
          150.0,
          68.4,
          22.0
         ],
         "text": "s br_msg"
        }
       },
       {
        "box": {
         "id": "m0_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          62.0,
          110.0,
          248.2,
          22.0
         ],
         "text": "menu:choose presets Barking_Flange_Tube"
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
          74.2,
          22.0
         ],
         "text": "deferlow"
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
          150.0,
          190.0,
          265.6,
          20.0
         ],
         "text": "the preset is recalled and the mix is made"
        }
       },
       {
        "box": {
         "id": "t1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 7,
         "outlettype": [
          "",
          "",
          "",
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          230.0,
          109.0,
          22.0
         ],
         "text": "t b b b b b b b"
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
          1241.0,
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
          "c0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_1",
          0
         ],
         "destination": [
          "c0_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r1_0",
          0
         ],
         "destination": [
          "o1_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o1_0_0",
          0
         ],
         "destination": [
          "h1_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h1_0",
          0
         ],
         "destination": [
          "c1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c1_0",
          0
         ],
         "destination": [
          "c1_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c1_1",
          0
         ],
         "destination": [
          "c1_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r2_0",
          0
         ],
         "destination": [
          "o2_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o2_0_0",
          1
         ],
         "destination": [
          "h2_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h2_0",
          0
         ],
         "destination": [
          "c2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_0",
          0
         ],
         "destination": [
          "c2_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_1",
          0
         ],
         "destination": [
          "c2_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r3_0",
          0
         ],
         "destination": [
          "h3_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h3_0",
          0
         ],
         "destination": [
          "c3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_0",
          0
         ],
         "destination": [
          "c3_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_1",
          0
         ],
         "destination": [
          "c3_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r4_0",
          0
         ],
         "destination": [
          "h4_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h4_0",
          0
         ],
         "destination": [
          "c4_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_0",
          0
         ],
         "destination": [
          "c4_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_1",
          0
         ],
         "destination": [
          "c4_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r5_0",
          0
         ],
         "destination": [
          "h5_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h5_0",
          0
         ],
         "destination": [
          "c5_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_0",
          0
         ],
         "destination": [
          "c5_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_1",
          0
         ],
         "destination": [
          "c5_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_2",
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
          "c1_2",
          0
         ],
         "destination": [
          "out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_2",
          0
         ],
         "destination": [
          "out2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_2",
          0
         ],
         "destination": [
          "out3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_2",
          0
         ],
         "destination": [
          "out4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_2",
          0
         ],
         "destination": [
          "out5",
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
          "m0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m0_0",
          0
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
          6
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
          "t1",
          5
         ],
         "destination": [
          "h1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          4
         ],
         "destination": [
          "h2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          3
         ],
         "destination": [
          "h3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          2
         ],
         "destination": [
          "h4_0",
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
          "h5_0",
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
      58.1,
      1008.0,
      359.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Barking_Flange_Tube_offset",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      86.3,
      913.0,
      367.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Barking_Flange_Tube_puck_x",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      805.4,
      913.0,
      367.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Barking_Flange_Tube_puck_y",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      720.8,
      818.0,
      451.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Barking_Flange_Tube_threshold_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      678.8,
      723.0,
      493.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Barking_Flange_Tube_response_attack_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      681.4,
      628.0,
      491.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Barking_Flange_Tube_response_decay_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 7,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      1067.0,
      212.0,
      22.0
     ],
     "text": "p preset_Cricket_Choir_Percussion",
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
       940.0,
       458.0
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
          188.0,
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
          20.0,
          188.0,
          97.4,
          22.0
         ],
         "text": "r zzbr_offset"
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
          168.0,
          232.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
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
          178.0,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 2.000000"
        }
       },
       {
        "box": {
         "id": "c0_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          178.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c0_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          178.0,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r1_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          82.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzbr_puck"
        }
       },
       {
        "box": {
         "id": "o1_0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          82.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "unpack 0. 0."
        }
       },
       {
        "box": {
         "id": "h1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          280.0,
          232.0,
          74.2,
          22.0
         ],
         "text": "float -9."
        }
       },
       {
        "box": {
         "id": "c1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          280.0,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 0.347458"
        }
       },
       {
        "box": {
         "id": "c1_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          280.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c1_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          280.0,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r2_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          694.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzbr_puck"
        }
       },
       {
        "box": {
         "id": "o2_0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          694.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "unpack 0. 0."
        }
       },
       {
        "box": {
         "id": "h2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          370.0,
          232.0,
          74.2,
          22.0
         ],
         "text": "float -9."
        }
       },
       {
        "box": {
         "id": "c2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          370.0,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 0.025424"
        }
       },
       {
        "box": {
         "id": "c2_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          370.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c2_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          370.0,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r3_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          648.0,
          188.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_thr"
        }
       },
       {
        "box": {
         "id": "h3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          460.0,
          232.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          460.0,
          276.0,
          91.6,
          22.0
         ],
         "text": "- -15.270429"
        }
       },
       {
        "box": {
         "id": "c3_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          444.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c3_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          444.0,
          364.0,
          155.4,
          22.0
         ],
         "text": "< 0.0015270429007452416"
        }
       },
       {
        "box": {
         "id": "r4_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          744.0,
          188.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_att"
        }
       },
       {
        "box": {
         "id": "h4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          596.0,
          232.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          596.0,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 0.742792"
        }
       },
       {
        "box": {
         "id": "c4_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          604.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c4_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          608.0,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r5_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          840.0,
          188.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_dec"
        }
       },
       {
        "box": {
         "id": "h5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          232.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 0.742792"
        }
       },
       {
        "box": {
         "id": "c5_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c5_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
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
          138.0,
          408.0,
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
          178.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out1",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          280.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out2",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          370.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out3",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          444.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out4",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          608.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out5",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          761.6,
          408.0,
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
          188.0,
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
          546.0,
          188.0,
          68.4,
          22.0
         ],
         "text": "s br_msg"
        }
       },
       {
        "box": {
         "id": "m0_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          400.0,
          116.0,
          277.2,
          22.0
         ],
         "text": "menu:choose presets Cricket_Choir_Percussion"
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
          188.0,
          116.0,
          74.2,
          22.0
         ],
         "text": "deferlow"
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
          272.0,
          188.0,
          265.6,
          20.0
         ],
         "text": "the preset is recalled and the mix is made"
        }
       },
       {
        "box": {
         "id": "t1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 7,
         "outlettype": [
          "",
          "",
          "",
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          148.0,
          188.0,
          109.0,
          22.0
         ],
         "text": "t b b b b b b b"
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
          "c0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_1",
          0
         ],
         "destination": [
          "c0_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r1_0",
          0
         ],
         "destination": [
          "o1_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o1_0_0",
          0
         ],
         "destination": [
          "h1_0",
          1
         ],
         "midpoints": [
          92.0,
          164.0,
          344.0,
          164.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h1_0",
          0
         ],
         "destination": [
          "c1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c1_0",
          0
         ],
         "destination": [
          "c1_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c1_1",
          0
         ],
         "destination": [
          "c1_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r2_0",
          0
         ],
         "destination": [
          "o2_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o2_0_0",
          1
         ],
         "destination": [
          "h2_0",
          1
         ],
         "midpoints": [
          776.0,
          164.0,
          434.0,
          164.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h2_0",
          0
         ],
         "destination": [
          "c2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_0",
          0
         ],
         "destination": [
          "c2_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_1",
          0
         ],
         "destination": [
          "c2_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r3_0",
          0
         ],
         "destination": [
          "h3_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h3_0",
          0
         ],
         "destination": [
          "c3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_0",
          0
         ],
         "destination": [
          "c3_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_1",
          0
         ],
         "destination": [
          "c3_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r4_0",
          0
         ],
         "destination": [
          "h4_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h4_0",
          0
         ],
         "destination": [
          "c4_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_0",
          0
         ],
         "destination": [
          "c4_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_1",
          0
         ],
         "destination": [
          "c4_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r5_0",
          0
         ],
         "destination": [
          "h5_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h5_0",
          0
         ],
         "destination": [
          "c5_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_0",
          0
         ],
         "destination": [
          "c5_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_1",
          0
         ],
         "destination": [
          "c5_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_2",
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
          "c1_2",
          0
         ],
         "destination": [
          "out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_2",
          0
         ],
         "destination": [
          "out2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_2",
          0
         ],
         "destination": [
          "out3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_2",
          0
         ],
         "destination": [
          "out4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_2",
          0
         ],
         "destination": [
          "out5",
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
          "m0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m0_0",
          0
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
          6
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
          "t1",
          5
         ],
         "destination": [
          "h1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          4
         ],
         "destination": [
          "h2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          3
         ],
         "destination": [
          "h3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          2
         ],
         "destination": [
          "h4_0",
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
          "h5_0",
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
          "done",
          0
         ],
         "midpoints": [
          158.0,
          396.0,
          148.0,
          396.0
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
      62.2,
      1630.0,
      383.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Cricket_Choir_Percussion_offset",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step3_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      94.3,
      1535.0,
      391.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Cricket_Choir_Percussion_puck_x",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step3_a2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      126.5,
      1440.0,
      391.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Cricket_Choir_Percussion_puck_y",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step3_a3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      158.7,
      1345.0,
      475.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Cricket_Choir_Percussion_threshold_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step3_a4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190.8,
      1250.0,
      517.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Cricket_Choir_Percussion_response_attack_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step3_a5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      223.0,
      1155.0,
      515.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Cricket_Choir_Percussion_response_decay_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 7,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      1689.0,
      142.4,
      22.0
     ],
     "text": "p preset_Murk_Indicies",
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
       940.0,
       458.0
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
          188.0,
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
          20.0,
          188.0,
          97.4,
          22.0
         ],
         "text": "r zzbr_offset"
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
          166.0,
          232.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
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
          176.0,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 3.000000"
        }
       },
       {
        "box": {
         "id": "c0_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          176.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c0_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          176.0,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r1_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          82.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzbr_puck"
        }
       },
       {
        "box": {
         "id": "o1_0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          82.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "unpack 0. 0."
        }
       },
       {
        "box": {
         "id": "h1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          278.0,
          232.0,
          74.2,
          22.0
         ],
         "text": "float -9."
        }
       },
       {
        "box": {
         "id": "c1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          278.0,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 0.415254"
        }
       },
       {
        "box": {
         "id": "c1_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          278.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c1_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          278.0,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r2_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          658.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzbr_puck"
        }
       },
       {
        "box": {
         "id": "o2_0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          658.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "unpack 0. 0."
        }
       },
       {
        "box": {
         "id": "h2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          368.0,
          232.0,
          74.2,
          22.0
         ],
         "text": "float -9."
        }
       },
       {
        "box": {
         "id": "c2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          368.0,
          276.0,
          85.8,
          22.0
         ],
         "text": "- -0.474576"
        }
       },
       {
        "box": {
         "id": "c2_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          368.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c2_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          368.0,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r3_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          648.0,
          188.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_thr"
        }
       },
       {
        "box": {
         "id": "h3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          464.0,
          232.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          464.0,
          276.0,
          91.6,
          22.0
         ],
         "text": "- -29.631855"
        }
       },
       {
        "box": {
         "id": "c3_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          446.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c3_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          446.0,
          364.0,
          155.4,
          22.0
         ],
         "text": "< 0.0029631854598432387"
        }
       },
       {
        "box": {
         "id": "r4_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          744.0,
          188.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_att"
        }
       },
       {
        "box": {
         "id": "h4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          598.0,
          232.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          598.0,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 0.109005"
        }
       },
       {
        "box": {
         "id": "c4_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          606.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c4_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          610.0,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r5_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          840.0,
          188.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_dec"
        }
       },
       {
        "box": {
         "id": "h5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          232.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 0.109005"
        }
       },
       {
        "box": {
         "id": "c5_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c5_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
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
          138.0,
          408.0,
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
          176.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out1",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          278.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out2",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          368.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out3",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          446.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out4",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          610.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out5",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          761.6,
          408.0,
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
          188.0,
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
          546.0,
          188.0,
          68.4,
          22.0
         ],
         "text": "s br_msg"
        }
       },
       {
        "box": {
         "id": "m0_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          430.0,
          116.0,
          213.4,
          22.0
         ],
         "text": "menu:choose presets Murk_Indicies"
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
          188.0,
          116.0,
          74.2,
          22.0
         ],
         "text": "deferlow"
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
          272.0,
          188.0,
          265.6,
          20.0
         ],
         "text": "the preset is recalled and the mix is made"
        }
       },
       {
        "box": {
         "id": "t1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 7,
         "outlettype": [
          "",
          "",
          "",
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          148.0,
          188.0,
          109.0,
          22.0
         ],
         "text": "t b b b b b b b"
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
          "c0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_1",
          0
         ],
         "destination": [
          "c0_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r1_0",
          0
         ],
         "destination": [
          "o1_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o1_0_0",
          0
         ],
         "destination": [
          "h1_0",
          1
         ],
         "midpoints": [
          92.0,
          164.0,
          342.0,
          164.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h1_0",
          0
         ],
         "destination": [
          "c1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c1_0",
          0
         ],
         "destination": [
          "c1_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c1_1",
          0
         ],
         "destination": [
          "c1_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r2_0",
          0
         ],
         "destination": [
          "o2_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o2_0_0",
          1
         ],
         "destination": [
          "h2_0",
          1
         ],
         "midpoints": [
          740.0,
          220.0,
          432.0,
          220.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h2_0",
          0
         ],
         "destination": [
          "c2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_0",
          0
         ],
         "destination": [
          "c2_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_1",
          0
         ],
         "destination": [
          "c2_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r3_0",
          0
         ],
         "destination": [
          "h3_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h3_0",
          0
         ],
         "destination": [
          "c3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_0",
          0
         ],
         "destination": [
          "c3_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_1",
          0
         ],
         "destination": [
          "c3_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r4_0",
          0
         ],
         "destination": [
          "h4_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h4_0",
          0
         ],
         "destination": [
          "c4_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_0",
          0
         ],
         "destination": [
          "c4_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_1",
          0
         ],
         "destination": [
          "c4_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r5_0",
          0
         ],
         "destination": [
          "h5_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h5_0",
          0
         ],
         "destination": [
          "c5_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_0",
          0
         ],
         "destination": [
          "c5_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_1",
          0
         ],
         "destination": [
          "c5_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_2",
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
          "c1_2",
          0
         ],
         "destination": [
          "out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_2",
          0
         ],
         "destination": [
          "out2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_2",
          0
         ],
         "destination": [
          "out3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_2",
          0
         ],
         "destination": [
          "out4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_2",
          0
         ],
         "destination": [
          "out5",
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
          "m0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m0_0",
          0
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
          6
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
          "t1",
          5
         ],
         "destination": [
          "h1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          4
         ],
         "destination": [
          "h2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          3
         ],
         "destination": [
          "h3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          2
         ],
         "destination": [
          "h4_0",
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
          "h5_0",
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
          "done",
          0
         ],
         "midpoints": [
          158.0,
          396.0,
          148.0,
          396.0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "step4_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      50.6,
      2062.0,
      314.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Murk_Indicies_offset",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step4_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      844.6,
      2062.0,
      321.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Murk_Indicies_puck_x",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step4_a2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      91.7,
      1967.0,
      321.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Murk_Indicies_puck_y",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step4_a3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      760.0,
      1967.0,
      406.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Murk_Indicies_threshold_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step4_a4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      718.0,
      1872.0,
      448.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Murk_Indicies_response_attack_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step4_a5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      720.6,
      1777.0,
      445.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Murk_Indicies_response_decay_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 7,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      2121.0,
      199.8,
      22.0
     ],
     "text": "p preset_Platonic_Radio_4_Pads",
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
       940.0,
       458.0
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
          188.0,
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
          20.0,
          188.0,
          97.4,
          22.0
         ],
         "text": "r zzbr_offset"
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
          166.0,
          232.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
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
          174.0,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 4.000000"
        }
       },
       {
        "box": {
         "id": "c0_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          182.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c0_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          182.0,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r1_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          82.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzbr_puck"
        }
       },
       {
        "box": {
         "id": "o1_0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          82.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "unpack 0. 0."
        }
       },
       {
        "box": {
         "id": "h1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          278.0,
          232.0,
          74.2,
          22.0
         ],
         "text": "float -9."
        }
       },
       {
        "box": {
         "id": "c1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          268.0,
          276.0,
          85.8,
          22.0
         ],
         "text": "- -0.194915"
        }
       },
       {
        "box": {
         "id": "c1_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          268.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c1_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          268.0,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r2_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          682.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzbr_puck"
        }
       },
       {
        "box": {
         "id": "o2_0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          682.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "unpack 0. 0."
        }
       },
       {
        "box": {
         "id": "h2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          368.0,
          232.0,
          74.2,
          22.0
         ],
         "text": "float -9."
        }
       },
       {
        "box": {
         "id": "c2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          368.0,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 0.703390"
        }
       },
       {
        "box": {
         "id": "c2_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          368.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c2_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          368.0,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r3_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          648.0,
          188.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_thr"
        }
       },
       {
        "box": {
         "id": "h3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          462.0,
          232.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          462.0,
          276.0,
          91.6,
          22.0
         ],
         "text": "- -21.462050"
        }
       },
       {
        "box": {
         "id": "c3_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          446.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c3_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          446.0,
          364.0,
          155.4,
          22.0
         ],
         "text": "< 0.0021462049575305298"
        }
       },
       {
        "box": {
         "id": "r4_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          744.0,
          188.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_att"
        }
       },
       {
        "box": {
         "id": "h4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          598.0,
          232.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          598.0,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 0.003355"
        }
       },
       {
        "box": {
         "id": "c4_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          606.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c4_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          610.0,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r5_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          840.0,
          188.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_dec"
        }
       },
       {
        "box": {
         "id": "h5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          232.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 0.003355"
        }
       },
       {
        "box": {
         "id": "c5_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c5_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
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
          138.0,
          408.0,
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
          182.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out1",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          268.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out2",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          368.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out3",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          446.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out4",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          610.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out5",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          761.6,
          408.0,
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
          188.0,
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
          546.0,
          188.0,
          68.4,
          22.0
         ],
         "text": "s br_msg"
        }
       },
       {
        "box": {
         "id": "m0_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          408.0,
          116.0,
          259.8,
          22.0
         ],
         "text": "menu:choose presets Platonic_Radio_4_Pads"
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
          188.0,
          116.0,
          74.2,
          22.0
         ],
         "text": "deferlow"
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
          272.0,
          188.0,
          265.6,
          20.0
         ],
         "text": "the preset is recalled and the mix is made"
        }
       },
       {
        "box": {
         "id": "t1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 7,
         "outlettype": [
          "",
          "",
          "",
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          148.0,
          188.0,
          109.0,
          22.0
         ],
         "text": "t b b b b b b b"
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
          "c0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_1",
          0
         ],
         "destination": [
          "c0_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r1_0",
          0
         ],
         "destination": [
          "o1_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o1_0_0",
          0
         ],
         "destination": [
          "h1_0",
          1
         ],
         "midpoints": [
          92.0,
          164.0,
          342.0,
          164.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h1_0",
          0
         ],
         "destination": [
          "c1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c1_0",
          0
         ],
         "destination": [
          "c1_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c1_1",
          0
         ],
         "destination": [
          "c1_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r2_0",
          0
         ],
         "destination": [
          "o2_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o2_0_0",
          1
         ],
         "destination": [
          "h2_0",
          1
         ],
         "midpoints": [
          764.0,
          164.0,
          432.0,
          164.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h2_0",
          0
         ],
         "destination": [
          "c2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_0",
          0
         ],
         "destination": [
          "c2_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_1",
          0
         ],
         "destination": [
          "c2_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r3_0",
          0
         ],
         "destination": [
          "h3_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h3_0",
          0
         ],
         "destination": [
          "c3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_0",
          0
         ],
         "destination": [
          "c3_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_1",
          0
         ],
         "destination": [
          "c3_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r4_0",
          0
         ],
         "destination": [
          "h4_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h4_0",
          0
         ],
         "destination": [
          "c4_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_0",
          0
         ],
         "destination": [
          "c4_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_1",
          0
         ],
         "destination": [
          "c4_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r5_0",
          0
         ],
         "destination": [
          "h5_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h5_0",
          0
         ],
         "destination": [
          "c5_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_0",
          0
         ],
         "destination": [
          "c5_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_1",
          0
         ],
         "destination": [
          "c5_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_2",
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
          "c1_2",
          0
         ],
         "destination": [
          "out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_2",
          0
         ],
         "destination": [
          "out2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_2",
          0
         ],
         "destination": [
          "out3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_2",
          0
         ],
         "destination": [
          "out4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_2",
          0
         ],
         "destination": [
          "out5",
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
          "m0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m0_0",
          0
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
          6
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
          "t1",
          5
         ],
         "destination": [
          "h1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          4
         ],
         "destination": [
          "h2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          3
         ],
         "destination": [
          "h3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          2
         ],
         "destination": [
          "h4_0",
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
          "h5_0",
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
          "done",
          0
         ],
         "midpoints": [
          158.0,
          396.0,
          148.0,
          396.0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "step5_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      60.1,
      2684.0,
      371.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Platonic_Radio_4_Pads_offset",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step5_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      90.3,
      2589.0,
      379.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Platonic_Radio_4_Pads_puck_x",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step5_a2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      120.4,
      2494.0,
      379.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Platonic_Radio_4_Pads_puck_y",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step5_a3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      150.5,
      2399.0,
      463.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Platonic_Radio_4_Pads_threshold_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step5_a4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      180.7,
      2304.0,
      505.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Platonic_Radio_4_Pads_response_attack_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step5_a5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      210.8,
      2209.0,
      503.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Platonic_Radio_4_Pads_response_decay_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step6",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 7,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      2743.0,
      118.0,
      22.0
     ],
     "text": "p preset_Sheener",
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
       940.0,
       430.0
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
          188.0,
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
          20.0,
          160.0,
          97.4,
          22.0
         ],
         "text": "r zzbr_offset"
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
          176.0,
          204.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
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
          176.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 5.000000"
        }
       },
       {
        "box": {
         "id": "c0_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          176.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c0_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          176.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r1_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          82.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzbr_puck"
        }
       },
       {
        "box": {
         "id": "o1_0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          82.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "unpack 0. 0."
        }
       },
       {
        "box": {
         "id": "h1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          288.0,
          204.0,
          74.2,
          22.0
         ],
         "text": "float -9."
        }
       },
       {
        "box": {
         "id": "c1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          288.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.296610"
        }
       },
       {
        "box": {
         "id": "c1_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          288.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c1_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          288.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r2_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          642.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzbr_puck"
        }
       },
       {
        "box": {
         "id": "o2_0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          642.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "unpack 0. 0."
        }
       },
       {
        "box": {
         "id": "h2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          378.0,
          204.0,
          74.2,
          22.0
         ],
         "text": "float -9."
        }
       },
       {
        "box": {
         "id": "c2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          378.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.500000"
        }
       },
       {
        "box": {
         "id": "c2_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          378.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c2_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          378.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r3_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          648.0,
          160.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_thr"
        }
       },
       {
        "box": {
         "id": "h3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          468.0,
          204.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          468.0,
          248.0,
          85.8,
          22.0
         ],
         "text": "- -2.577945"
        }
       },
       {
        "box": {
         "id": "c3_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          468.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c3_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          468.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r4_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          744.0,
          160.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_att"
        }
       },
       {
        "box": {
         "id": "h4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          582.0,
          204.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          582.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.310401"
        }
       },
       {
        "box": {
         "id": "c4_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          582.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c4_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          582.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r5_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          840.0,
          160.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_dec"
        }
       },
       {
        "box": {
         "id": "h5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          204.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.310401"
        }
       },
       {
        "box": {
         "id": "c5_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c5_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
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
          136.0,
          380.0,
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
          176.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out1",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          288.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out2",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          378.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out3",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          468.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out4",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          582.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out5",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          761.6,
          380.0,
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
          188.0,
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
          546.0,
          160.0,
          68.4,
          22.0
         ],
         "text": "s br_msg"
        }
       },
       {
        "box": {
         "id": "m0_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          448.0,
          116.0,
          178.6,
          22.0
         ],
         "text": "menu:choose presets Sheener"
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
          188.0,
          116.0,
          74.2,
          22.0
         ],
         "text": "deferlow"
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
          272.0,
          160.0,
          265.6,
          20.0
         ],
         "text": "the preset is recalled and the mix is made"
        }
       },
       {
        "box": {
         "id": "t1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 7,
         "outlettype": [
          "",
          "",
          "",
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          148.0,
          160.0,
          109.0,
          22.0
         ],
         "text": "t b b b b b b b"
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
          "c0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_1",
          0
         ],
         "destination": [
          "c0_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r1_0",
          0
         ],
         "destination": [
          "o1_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o1_0_0",
          0
         ],
         "destination": [
          "h1_0",
          1
         ],
         "midpoints": [
          92.0,
          148.0,
          352.0,
          148.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h1_0",
          0
         ],
         "destination": [
          "c1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c1_0",
          0
         ],
         "destination": [
          "c1_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c1_1",
          0
         ],
         "destination": [
          "c1_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r2_0",
          0
         ],
         "destination": [
          "o2_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o2_0_0",
          1
         ],
         "destination": [
          "h2_0",
          1
         ],
         "midpoints": [
          724.0,
          148.0,
          442.0,
          148.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h2_0",
          0
         ],
         "destination": [
          "c2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_0",
          0
         ],
         "destination": [
          "c2_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_1",
          0
         ],
         "destination": [
          "c2_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r3_0",
          0
         ],
         "destination": [
          "h3_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h3_0",
          0
         ],
         "destination": [
          "c3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_0",
          0
         ],
         "destination": [
          "c3_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_1",
          0
         ],
         "destination": [
          "c3_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r4_0",
          0
         ],
         "destination": [
          "h4_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h4_0",
          0
         ],
         "destination": [
          "c4_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_0",
          0
         ],
         "destination": [
          "c4_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_1",
          0
         ],
         "destination": [
          "c4_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r5_0",
          0
         ],
         "destination": [
          "h5_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h5_0",
          0
         ],
         "destination": [
          "c5_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_0",
          0
         ],
         "destination": [
          "c5_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_1",
          0
         ],
         "destination": [
          "c5_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_2",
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
          "c1_2",
          0
         ],
         "destination": [
          "out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_2",
          0
         ],
         "destination": [
          "out2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_2",
          0
         ],
         "destination": [
          "out3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_2",
          0
         ],
         "destination": [
          "out4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_2",
          0
         ],
         "destination": [
          "out5",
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
          "m0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m0_0",
          0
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
          6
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
          "t1",
          5
         ],
         "destination": [
          "h1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          4
         ],
         "destination": [
          "h2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          3
         ],
         "destination": [
          "h3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          2
         ],
         "destination": [
          "h4_0",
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
          "h5_0",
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
          "done",
          0
         ],
         "midpoints": [
          158.0,
          368.0,
          146.0,
          368.0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "step6_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      3116.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Sheener_offset",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step6_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      810.0,
      3116.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Sheener_puck_x",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step6_a2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      79.5,
      3021.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Sheener_puck_y",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step6_a3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      738.4,
      3021.0,
      371.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Sheener_threshold_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step6_a4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      696.4,
      2926.0,
      413.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Sheener_response_attack_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step6_a5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      699.0,
      2831.0,
      411.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Sheener_response_decay_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step7",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 7,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      3175.0,
      162.8,
      22.0
     ],
     "text": "p preset_Sudden_Whispers",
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
       940.0,
       430.0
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
          188.0,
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
          20.0,
          160.0,
          97.4,
          22.0
         ],
         "text": "r zzbr_offset"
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
          170.0,
          204.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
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
          180.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 6.000000"
        }
       },
       {
        "box": {
         "id": "c0_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          180.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c0_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          180.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r1_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          82.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzbr_puck"
        }
       },
       {
        "box": {
         "id": "o1_0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          82.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "unpack 0. 0."
        }
       },
       {
        "box": {
         "id": "h1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          282.0,
          204.0,
          74.2,
          22.0
         ],
         "text": "float -9."
        }
       },
       {
        "box": {
         "id": "c1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          282.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.559322"
        }
       },
       {
        "box": {
         "id": "c1_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          282.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c1_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          282.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r2_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          666.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzbr_puck"
        }
       },
       {
        "box": {
         "id": "o2_0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          666.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "unpack 0. 0."
        }
       },
       {
        "box": {
         "id": "h2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          372.0,
          204.0,
          74.2,
          22.0
         ],
         "text": "float -9."
        }
       },
       {
        "box": {
         "id": "c2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          372.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.355932"
        }
       },
       {
        "box": {
         "id": "c2_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          372.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c2_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          372.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r3_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          648.0,
          160.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_thr"
        }
       },
       {
        "box": {
         "id": "h3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          462.0,
          204.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          462.0,
          248.0,
          91.6,
          22.0
         ],
         "text": "- -31.803990"
        }
       },
       {
        "box": {
         "id": "c3_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          446.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c3_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          446.0,
          336.0,
          149.6,
          22.0
         ],
         "text": "< 0.003180398975839102"
        }
       },
       {
        "box": {
         "id": "r4_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          744.0,
          160.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_att"
        }
       },
       {
        "box": {
         "id": "h4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          594.0,
          204.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          594.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.010795"
        }
       },
       {
        "box": {
         "id": "c4_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          602.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c4_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          606.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r5_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          840.0,
          160.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_dec"
        }
       },
       {
        "box": {
         "id": "h5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          204.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.010795"
        }
       },
       {
        "box": {
         "id": "c5_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c5_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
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
          138.0,
          380.0,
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
          180.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out1",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          282.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out2",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          372.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out3",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          446.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out4",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          606.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out5",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          761.6,
          380.0,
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
          188.0,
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
          546.0,
          160.0,
          68.4,
          22.0
         ],
         "text": "s br_msg"
        }
       },
       {
        "box": {
         "id": "m0_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          426.0,
          116.0,
          225.0,
          22.0
         ],
         "text": "menu:choose presets Sudden_Whispers"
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
          188.0,
          116.0,
          74.2,
          22.0
         ],
         "text": "deferlow"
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
          272.0,
          160.0,
          265.6,
          20.0
         ],
         "text": "the preset is recalled and the mix is made"
        }
       },
       {
        "box": {
         "id": "t1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 7,
         "outlettype": [
          "",
          "",
          "",
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          148.0,
          160.0,
          109.0,
          22.0
         ],
         "text": "t b b b b b b b"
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
          "c0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_1",
          0
         ],
         "destination": [
          "c0_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r1_0",
          0
         ],
         "destination": [
          "o1_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o1_0_0",
          0
         ],
         "destination": [
          "h1_0",
          1
         ],
         "midpoints": [
          92.0,
          148.0,
          346.0,
          148.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h1_0",
          0
         ],
         "destination": [
          "c1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c1_0",
          0
         ],
         "destination": [
          "c1_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c1_1",
          0
         ],
         "destination": [
          "c1_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r2_0",
          0
         ],
         "destination": [
          "o2_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o2_0_0",
          1
         ],
         "destination": [
          "h2_0",
          1
         ],
         "midpoints": [
          748.0,
          148.0,
          436.0,
          148.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h2_0",
          0
         ],
         "destination": [
          "c2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_0",
          0
         ],
         "destination": [
          "c2_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_1",
          0
         ],
         "destination": [
          "c2_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r3_0",
          0
         ],
         "destination": [
          "h3_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h3_0",
          0
         ],
         "destination": [
          "c3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_0",
          0
         ],
         "destination": [
          "c3_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_1",
          0
         ],
         "destination": [
          "c3_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r4_0",
          0
         ],
         "destination": [
          "h4_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h4_0",
          0
         ],
         "destination": [
          "c4_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_0",
          0
         ],
         "destination": [
          "c4_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_1",
          0
         ],
         "destination": [
          "c4_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r5_0",
          0
         ],
         "destination": [
          "h5_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h5_0",
          0
         ],
         "destination": [
          "c5_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_0",
          0
         ],
         "destination": [
          "c5_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_1",
          0
         ],
         "destination": [
          "c5_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_2",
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
          "c1_2",
          0
         ],
         "destination": [
          "out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_2",
          0
         ],
         "destination": [
          "out2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_2",
          0
         ],
         "destination": [
          "out3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_2",
          0
         ],
         "destination": [
          "out4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_2",
          0
         ],
         "destination": [
          "out5",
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
          "m0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m0_0",
          0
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
          6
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
          "t1",
          5
         ],
         "destination": [
          "h1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          4
         ],
         "destination": [
          "h2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          3
         ],
         "destination": [
          "h3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          2
         ],
         "destination": [
          "h4_0",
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
          "h5_0",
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
          "done",
          0
         ],
         "midpoints": [
          158.0,
          368.0,
          148.0,
          368.0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "step7_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      54.0,
      3643.0,
      334.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Sudden_Whispers_offset",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step7_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      77.9,
      3548.0,
      342.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Sudden_Whispers_puck_x",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step7_a2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      780.4,
      3548.0,
      342.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Sudden_Whispers_puck_y",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step7_a3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      695.8,
      3453.0,
      426.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Sudden_Whispers_threshold_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step7_a4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      653.8,
      3358.0,
      468.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Sudden_Whispers_response_attack_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step7_a5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      656.4,
      3263.0,
      466.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Sudden_Whispers_response_decay_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step8",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 7,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      3702.0,
      144.0,
      22.0
     ],
     "text": "p preset_Trapped_Gaps",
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
       940.0,
       458.0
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
          188.0,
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
          20.0,
          188.0,
          97.4,
          22.0
         ],
         "text": "r zzbr_offset"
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
          166.0,
          232.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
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
          174.0,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 7.000000"
        }
       },
       {
        "box": {
         "id": "c0_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          182.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c0_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          182.0,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r1_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          82.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzbr_puck"
        }
       },
       {
        "box": {
         "id": "o1_0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          82.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "unpack 0. 0."
        }
       },
       {
        "box": {
         "id": "h1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          278.0,
          232.0,
          74.2,
          22.0
         ],
         "text": "float -9."
        }
       },
       {
        "box": {
         "id": "c1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          268.0,
          276.0,
          85.8,
          22.0
         ],
         "text": "- -0.008475"
        }
       },
       {
        "box": {
         "id": "c1_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          268.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c1_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          268.0,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r2_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          656.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzbr_puck"
        }
       },
       {
        "box": {
         "id": "o2_0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          656.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "unpack 0. 0."
        }
       },
       {
        "box": {
         "id": "h2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          368.0,
          232.0,
          74.2,
          22.0
         ],
         "text": "float -9."
        }
       },
       {
        "box": {
         "id": "c2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          368.0,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 0.889831"
        }
       },
       {
        "box": {
         "id": "c2_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          368.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c2_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          368.0,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r3_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          648.0,
          188.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_thr"
        }
       },
       {
        "box": {
         "id": "h3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          462.0,
          232.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          462.0,
          276.0,
          91.6,
          22.0
         ],
         "text": "- -30.000018"
        }
       },
       {
        "box": {
         "id": "c3_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          446.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c3_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          446.0,
          364.0,
          155.4,
          22.0
         ],
         "text": "< 0.0030000018000000002"
        }
       },
       {
        "box": {
         "id": "r4_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          744.0,
          188.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_att"
        }
       },
       {
        "box": {
         "id": "h4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          598.0,
          232.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          598.0,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 0.001650"
        }
       },
       {
        "box": {
         "id": "c4_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          606.0,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c4_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          610.0,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r5_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          840.0,
          188.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_dec"
        }
       },
       {
        "box": {
         "id": "h5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          232.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 0.001650"
        }
       },
       {
        "box": {
         "id": "c5_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          320.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c5_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          364.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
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
          138.0,
          408.0,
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
          182.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out1",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          268.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out2",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          368.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out3",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          446.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out4",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          610.0,
          408.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out5",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          761.6,
          408.0,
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
          188.0,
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
          546.0,
          188.0,
          68.4,
          22.0
         ],
         "text": "s br_msg"
        }
       },
       {
        "box": {
         "id": "m0_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          434.0,
          116.0,
          207.6,
          22.0
         ],
         "text": "menu:choose presets Trapped_Gaps"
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
          188.0,
          116.0,
          74.2,
          22.0
         ],
         "text": "deferlow"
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
          272.0,
          188.0,
          265.6,
          20.0
         ],
         "text": "the preset is recalled and the mix is made"
        }
       },
       {
        "box": {
         "id": "t1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 7,
         "outlettype": [
          "",
          "",
          "",
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          148.0,
          188.0,
          109.0,
          22.0
         ],
         "text": "t b b b b b b b"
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
          "c0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_1",
          0
         ],
         "destination": [
          "c0_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r1_0",
          0
         ],
         "destination": [
          "o1_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o1_0_0",
          0
         ],
         "destination": [
          "h1_0",
          1
         ],
         "midpoints": [
          92.0,
          164.0,
          342.0,
          164.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h1_0",
          0
         ],
         "destination": [
          "c1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c1_0",
          0
         ],
         "destination": [
          "c1_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c1_1",
          0
         ],
         "destination": [
          "c1_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r2_0",
          0
         ],
         "destination": [
          "o2_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o2_0_0",
          1
         ],
         "destination": [
          "h2_0",
          1
         ],
         "midpoints": [
          738.0,
          220.0,
          432.0,
          220.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h2_0",
          0
         ],
         "destination": [
          "c2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_0",
          0
         ],
         "destination": [
          "c2_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_1",
          0
         ],
         "destination": [
          "c2_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r3_0",
          0
         ],
         "destination": [
          "h3_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h3_0",
          0
         ],
         "destination": [
          "c3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_0",
          0
         ],
         "destination": [
          "c3_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_1",
          0
         ],
         "destination": [
          "c3_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r4_0",
          0
         ],
         "destination": [
          "h4_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h4_0",
          0
         ],
         "destination": [
          "c4_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_0",
          0
         ],
         "destination": [
          "c4_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_1",
          0
         ],
         "destination": [
          "c4_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r5_0",
          0
         ],
         "destination": [
          "h5_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h5_0",
          0
         ],
         "destination": [
          "c5_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_0",
          0
         ],
         "destination": [
          "c5_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_1",
          0
         ],
         "destination": [
          "c5_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_2",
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
          "c1_2",
          0
         ],
         "destination": [
          "out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_2",
          0
         ],
         "destination": [
          "out2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_2",
          0
         ],
         "destination": [
          "out3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_2",
          0
         ],
         "destination": [
          "out4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_2",
          0
         ],
         "destination": [
          "out5",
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
          "m0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m0_0",
          0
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
          6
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
          "t1",
          5
         ],
         "destination": [
          "h1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          4
         ],
         "destination": [
          "h2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          3
         ],
         "destination": [
          "h3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          2
         ],
         "destination": [
          "h4_0",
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
          "h5_0",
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
          "done",
          0
         ],
         "midpoints": [
          158.0,
          396.0,
          148.0,
          396.0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "step8_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      50.8,
      4075.0,
      315.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Trapped_Gaps_offset",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step8_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      846.2,
      4075.0,
      323.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Trapped_Gaps_puck_x",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step8_a2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      92.5,
      3980.0,
      323.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Trapped_Gaps_puck_y",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step8_a3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      761.6,
      3980.0,
      407.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Trapped_Gaps_threshold_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step8_a4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      719.6,
      3885.0,
      449.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Trapped_Gaps_response_attack_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step8_a5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      722.2,
      3790.0,
      447.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Trapped_Gaps_response_decay_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step9",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 7,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      4134.0,
      194.0,
      22.0
     ],
     "text": "p preset_Angry_Hornet_Suburbs",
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
       940.0,
       430.0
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
          188.0,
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
          20.0,
          160.0,
          97.4,
          22.0
         ],
         "text": "r zzbr_offset"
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
          176.0,
          204.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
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
          176.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 8.000000"
        }
       },
       {
        "box": {
         "id": "c0_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          176.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c0_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          176.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r1_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          82.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzbr_puck"
        }
       },
       {
        "box": {
         "id": "o1_0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          82.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "unpack 0. 0."
        }
       },
       {
        "box": {
         "id": "h1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          288.0,
          204.0,
          74.2,
          22.0
         ],
         "text": "float -9."
        }
       },
       {
        "box": {
         "id": "c1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          288.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.610169"
        }
       },
       {
        "box": {
         "id": "c1_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          288.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c1_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          288.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r2_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          678.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzbr_puck"
        }
       },
       {
        "box": {
         "id": "o2_0_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          678.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "unpack 0. 0."
        }
       },
       {
        "box": {
         "id": "h2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          378.0,
          204.0,
          74.2,
          22.0
         ],
         "text": "float -9."
        }
       },
       {
        "box": {
         "id": "c2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          378.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.186441"
        }
       },
       {
        "box": {
         "id": "c2_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          378.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c2_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          378.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r3_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          648.0,
          160.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_thr"
        }
       },
       {
        "box": {
         "id": "h3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          468.0,
          204.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          468.0,
          248.0,
          85.8,
          22.0
         ],
         "text": "- -6.898882"
        }
       },
       {
        "box": {
         "id": "c3_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          468.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c3_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          468.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r4_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          744.0,
          160.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_att"
        }
       },
       {
        "box": {
         "id": "h4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          580.0,
          204.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          580.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.749246"
        }
       },
       {
        "box": {
         "id": "c4_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          580.0,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c4_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          580.0,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
        }
       },
       {
        "box": {
         "id": "r5_0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          840.0,
          160.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_dec"
        }
       },
       {
        "box": {
         "id": "h5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          204.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
        }
       },
       {
        "box": {
         "id": "c5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.749246"
        }
       },
       {
        "box": {
         "id": "c5_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c5_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          761.6,
          336.0,
          62.6,
          22.0
         ],
         "text": "< 0.001"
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
          138.0,
          380.0,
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
          176.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out1",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          288.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out2",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          378.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out3",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          468.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out4",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          580.0,
          380.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out5",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          761.6,
          380.0,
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
          188.0,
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
          546.0,
          160.0,
          68.4,
          22.0
         ],
         "text": "s br_msg"
        }
       },
       {
        "box": {
         "id": "m0_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          410.0,
          116.0,
          254.0,
          22.0
         ],
         "text": "menu:choose presets Angry_Hornet_Suburbs"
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
          188.0,
          116.0,
          74.2,
          22.0
         ],
         "text": "deferlow"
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
          272.0,
          160.0,
          265.6,
          20.0
         ],
         "text": "the preset is recalled and the mix is made"
        }
       },
       {
        "box": {
         "id": "t1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 7,
         "outlettype": [
          "",
          "",
          "",
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          148.0,
          160.0,
          109.0,
          22.0
         ],
         "text": "t b b b b b b b"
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
          "c0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_1",
          0
         ],
         "destination": [
          "c0_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r1_0",
          0
         ],
         "destination": [
          "o1_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o1_0_0",
          0
         ],
         "destination": [
          "h1_0",
          1
         ],
         "midpoints": [
          92.0,
          148.0,
          352.0,
          148.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h1_0",
          0
         ],
         "destination": [
          "c1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c1_0",
          0
         ],
         "destination": [
          "c1_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c1_1",
          0
         ],
         "destination": [
          "c1_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r2_0",
          0
         ],
         "destination": [
          "o2_0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o2_0_0",
          1
         ],
         "destination": [
          "h2_0",
          1
         ],
         "midpoints": [
          760.0,
          148.0,
          442.0,
          148.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h2_0",
          0
         ],
         "destination": [
          "c2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_0",
          0
         ],
         "destination": [
          "c2_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_1",
          0
         ],
         "destination": [
          "c2_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r3_0",
          0
         ],
         "destination": [
          "h3_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h3_0",
          0
         ],
         "destination": [
          "c3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_0",
          0
         ],
         "destination": [
          "c3_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_1",
          0
         ],
         "destination": [
          "c3_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r4_0",
          0
         ],
         "destination": [
          "h4_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h4_0",
          0
         ],
         "destination": [
          "c4_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_0",
          0
         ],
         "destination": [
          "c4_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_1",
          0
         ],
         "destination": [
          "c4_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "r5_0",
          0
         ],
         "destination": [
          "h5_0",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "h5_0",
          0
         ],
         "destination": [
          "c5_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_0",
          0
         ],
         "destination": [
          "c5_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_1",
          0
         ],
         "destination": [
          "c5_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_2",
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
          "c1_2",
          0
         ],
         "destination": [
          "out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c2_2",
          0
         ],
         "destination": [
          "out2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3_2",
          0
         ],
         "destination": [
          "out3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4_2",
          0
         ],
         "destination": [
          "out4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5_2",
          0
         ],
         "destination": [
          "out5",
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
          "m0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m0_0",
          0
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
          6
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
          "t1",
          5
         ],
         "destination": [
          "h1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          4
         ],
         "destination": [
          "h2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          3
         ],
         "destination": [
          "h3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t1",
          2
         ],
         "destination": [
          "h4_0",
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
          "h5_0",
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
          "done",
          0
         ],
         "midpoints": [
          158.0,
          368.0,
          148.0,
          368.0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "step9_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      59.2,
      4602.0,
      365.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Angry_Hornet_Suburbs_offset",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step9_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      804.0,
      4602.0,
      373.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Angry_Hornet_Suburbs_puck_x",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step9_a2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      804.0,
      4507.0,
      373.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Angry_Hornet_Suburbs_puck_y",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step9_a3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      719.4,
      4412.0,
      457.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Angry_Hornet_Suburbs_threshold_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step9_a4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      677.4,
      4317.0,
      499.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Angry_Hornet_Suburbs_response_attack_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step9_a5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      680.0,
      4222.0,
      497.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/Angry_Hornet_Suburbs_response_decay_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step10",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      4661.0,
      133.2,
      22.0
     ],
     "text": "p puck_moved",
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
       386.0,
       430.0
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
          286.0,
          160.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_thr"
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
          207.6,
          204.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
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
          207.6,
          248.0,
          91.6,
          22.0
         ],
         "text": "- -19.232771"
        }
       },
       {
        "box": {
         "id": "c0_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          207.6,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c0_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          207.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.01"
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
          80.0,
          380.0,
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
          207.6,
          380.0,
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
          101.2,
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
          202.0,
          160.0,
          68.4,
          22.0
         ],
         "text": "s s_puck"
        }
       },
       {
        "box": {
         "id": "m0_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          202.0,
          116.0,
          68.4,
          22.0
         ],
         "text": "0.3 -0.2"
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
          74.2,
          22.0
         ],
         "text": "deferlow"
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
          84.0,
          160.0,
          109.0,
          20.0
         ],
         "text": "the mix is made"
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
          57.0,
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
          "c0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_1",
          0
         ],
         "destination": [
          "c0_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_2",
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
          "m0_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m0_0",
          0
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
          "h0_0",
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
          "done",
          0
         ],
         "midpoints": [
          30.0,
          368.0,
          90.0,
          368.0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "step10_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      144.2,
      4749.0,
      401.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/moving_the_puck_changes_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step11",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      4808.0,
      108.8,
      22.0
     ],
     "text": "p offset_changed",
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
       386.0,
       430.0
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
          286.0,
          160.0,
          80.0,
          22.0
         ],
         "text": "r zzbr_thr"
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
          207.6,
          204.0,
          97.4,
          22.0
         ],
         "text": "float -99999."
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
          207.6,
          248.0,
          85.8,
          22.0
         ],
         "text": "- -9.807204"
        }
       },
       {
        "box": {
         "id": "c0_1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          207.6,
          292.0,
          56.8,
          22.0
         ],
         "text": "abs 0."
        }
       },
       {
        "box": {
         "id": "c0_2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          207.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.01"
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
          80.0,
          380.0,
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
          207.6,
          380.0,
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
          272.0,
          22.0
         ],
         "text": "t b b 5"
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
          274.0,
          116.0,
          80.0,
          22.0
         ],
         "text": "s s_offset"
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
          202.0,
          160.0,
          68.4,
          22.0
         ],
         "text": "s s_puck"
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
          184.0,
          116.0,
          74.2,
          22.0
         ],
         "text": "0.31 -0.2"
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
          74.2,
          22.0
         ],
         "text": "deferlow"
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
          84.0,
          160.0,
          109.0,
          20.0
         ],
         "text": "the mix is made"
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
          57.0,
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
          "c0_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_1",
          0
         ],
         "destination": [
          "c0_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c0_2",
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
          "h0_0",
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
          "done",
          0
         ],
         "midpoints": [
          30.0,
          368.0,
          90.0,
          368.0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "step11_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      119.8,
      4896.0,
      369.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/offset_5_mixes_other_presets",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step12",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      4955.0,
      81.8,
      22.0
     ],
     "text": "p gate_setup",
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
       553.0,
       210.0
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
         "id": "done",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          160.0,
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
          20.0,
          72.0,
          468.0,
          22.0
         ],
         "text": "t b 0. 0. 0. 0 -30."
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
          470.0,
          116.0,
          62.6,
          22.0
         ],
         "text": "s s_thr"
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
          392.0,
          116.0,
          62.6,
          22.0
         ],
         "text": "s s_inv"
        }
       },
       {
        "box": {
         "id": "s0_2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          314.0,
          116.0,
          62.6,
          22.0
         ],
         "text": "s s_att"
        }
       },
       {
        "box": {
         "id": "s0_3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          236.0,
          116.0,
          62.6,
          22.0
         ],
         "text": "s s_dec"
        }
       },
       {
        "box": {
         "id": "s0_4",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          158.0,
          116.0,
          62.6,
          22.0
         ],
         "text": "s s_pre"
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
          74.2,
          22.0
         ],
         "text": "deferlow"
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
          110.0,
          116.0,
          40.0,
          20.0
         ],
         "text": "set"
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
          "t0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t0",
          5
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
          4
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
          3
         ],
         "destination": [
          "s0_2",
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
          "s0_3",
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
          "s0_4",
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
     "id": "step13",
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
      30.0,
      4999.0,
      324.4,
      22.0
     ],
     "text": "p the_loud_tone_passes_and_the_quiet_one_is_gated",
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
       1106.0,
       502.0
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
         "id": "done",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          60.0,
          452.0,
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
          114.0,
          452.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out1",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          158.0,
          452.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out2",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          202.0,
          452.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out3",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          246.0,
          452.0,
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
          662.0,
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
          663.0,
          116.0,
          416.4,
          22.0
         ],
         "text": "s brita~_basic_the_loud_tone_passes_and_the_quiet_one_is_gated_begin"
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
          635,
          22.0
         ],
         "text": "test.settle a m1000_min 0.25 0.01 m1000_max 0.25 0.01 m2000_min 0.0 0.0006 m2000_max 0.0 0.0006"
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
          60.0,
          160.0,
          95.4,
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
          136.4,
          204.0,
          74.2,
          22.0
         ],
         "text": "s a_reset"
        }
       },
       {
        "box": {
         "id": "w1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          60.0,
          204.0,
          68.4,
          22.0
         ],
         "text": "delay 80"
        }
       },
       {
        "box": {
         "id": "w1_why",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          232.0,
          204.0,
          80.0,
          20.0
         ],
         "text": "audio runs"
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
          60.0,
          248.0,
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
          290.0,
          292.0,
          68.4,
          22.0
         ],
         "text": "s a_snap"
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
          60.0,
          292.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w2_why",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          144.0,
          292.0,
          138.0,
          20.0
         ],
         "text": "the snapshots arrive"
        }
       },
       {
        "box": {
         "id": "t3",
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
          60.0,
          336.0,
          172.0,
          22.0
         ],
         "text": "t b b b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_m1000",
         "maxclass": "newobj",
         "text": "p watch_m1000",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          212.0,
          380.0,
          93.8,
          22.0
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {},
          "classnamespace": "box",
          "rect": [
           100.0,
           100.0,
           296.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_m1000_min",
             "maxclass": "newobj",
             "text": "p watch_m1000_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
              120.19999999999999,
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
               584.0,
               386.0
              ],
              "boxes": [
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
                  48.0,
                  116.0,
                  85.8,
                  22.0
                 ],
                 "text": "r m1000_min"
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
                  20.0,
                  160.0,
                  85.8,
                  22.0
                 ],
                 "text": "float -999."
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
                  148.0,
                  72.0,
                  416.4,
                  22.0
                 ],
                 "text": "r brita~_basic_the_loud_tone_passes_and_the_quiet_one_is_gated_begin"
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
                  148.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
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
                  20.0,
                  204.0,
                  56.8,
                  22.0
                 ],
                 "text": "- 0.25"
                }
               },
               {
                "box": {
                 "id": "c0_1",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  248.0,
                  56.8,
                  22.0
                 ],
                 "text": "abs 0."
                }
               },
               {
                "box": {
                 "id": "c0_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  292.0,
                  56.8,
                  22.0
                 ],
                 "text": "< 0.01"
                }
               },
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
                  30,
                  30
                 ],
                 "index": 1,
                 "comment": ""
                }
               },
               {
                "box": {
                 "id": "out",
                 "maxclass": "outlet",
                 "numinlets": 1,
                 "numoutlets": 0,
                 "patching_rect": [
                  20.0,
                  336.0,
                  30,
                  30
                 ],
                 "index": 1,
                 "comment": ""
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
                  "c0_1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c0_1",
                  0
                 ],
                 "destination": [
                  "c0_2",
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
                  "h0_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c0_2",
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
             "id": "p_watch_m1000_max",
             "maxclass": "newobj",
             "text": "p watch_m1000_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              154.0,
              72.0,
              120.19999999999999,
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
               584.0,
               386.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "r1_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  48.0,
                  116.0,
                  85.8,
                  22.0
                 ],
                 "text": "r m1000_max"
                }
               },
               {
                "box": {
                 "id": "h1_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  160.0,
                  85.8,
                  22.0
                 ],
                 "text": "float -999."
                }
               },
               {
                "box": {
                 "id": "zr1_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  148.0,
                  72.0,
                  416.4,
                  22.0
                 ],
                 "text": "r brita~_basic_the_loud_tone_passes_and_the_quiet_one_is_gated_begin"
                }
               },
               {
                "box": {
                 "id": "zv1_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  148.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
                }
               },
               {
                "box": {
                 "id": "c1_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  204.0,
                  56.8,
                  22.0
                 ],
                 "text": "- 0.25"
                }
               },
               {
                "box": {
                 "id": "c1_1",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  248.0,
                  56.8,
                  22.0
                 ],
                 "text": "abs 0."
                }
               },
               {
                "box": {
                 "id": "c1_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  292.0,
                  56.8,
                  22.0
                 ],
                 "text": "< 0.01"
                }
               },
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
                  30,
                  30
                 ],
                 "index": 1,
                 "comment": ""
                }
               },
               {
                "box": {
                 "id": "out",
                 "maxclass": "outlet",
                 "numinlets": 1,
                 "numoutlets": 0,
                 "patching_rect": [
                  20.0,
                  336.0,
                  30,
                  30
                 ],
                 "index": 1,
                 "comment": ""
                }
               }
              ],
              "lines": [
               {
                "patchline": {
                 "source": [
                  "r1_0",
                  0
                 ],
                 "destination": [
                  "h1_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zr1_0",
                  0
                 ],
                 "destination": [
                  "zv1_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv1_0",
                  0
                 ],
                 "destination": [
                  "h1_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "h1_0",
                  0
                 ],
                 "destination": [
                  "c1_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c1_0",
                  0
                 ],
                 "destination": [
                  "c1_1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c1_1",
                  0
                 ],
                 "destination": [
                  "c1_2",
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
                  "h1_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c1_2",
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
             "id": "in0",
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              20.0,
              30,
              30
             ],
             "index": 1,
             "comment": ""
            }
           },
           {
            "box": {
             "id": "in1",
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              154.0,
              20.0,
              30,
              30
             ],
             "index": 2,
             "comment": ""
            }
           },
           {
            "box": {
             "id": "out0",
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              20.0,
              116.0,
              30,
              30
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
              154.0,
              116.0,
              30,
              30
             ],
             "index": 2,
             "comment": ""
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "in0",
              0
             ],
             "destination": [
              "p_watch_m1000_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in1",
              0
             ],
             "destination": [
              "p_watch_m1000_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_m1000_min",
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
              "p_watch_m1000_max",
              0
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
       },
       {
        "box": {
         "id": "p_watch_m2000",
         "maxclass": "newobj",
         "text": "p watch_m2000",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          104.0,
          380.0,
          93.8,
          22.0
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {},
          "classnamespace": "box",
          "rect": [
           100.0,
           100.0,
           296.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_m2000_min",
             "maxclass": "newobj",
             "text": "p watch_m2000_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
              120.19999999999999,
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
               584.0,
               386.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "r2_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  48.0,
                  116.0,
                  85.8,
                  22.0
                 ],
                 "text": "r m2000_min"
                }
               },
               {
                "box": {
                 "id": "h2_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  160.0,
                  85.8,
                  22.0
                 ],
                 "text": "float -999."
                }
               },
               {
                "box": {
                 "id": "zr2_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  148.0,
                  72.0,
                  416.4,
                  22.0
                 ],
                 "text": "r brita~_basic_the_loud_tone_passes_and_the_quiet_one_is_gated_begin"
                }
               },
               {
                "box": {
                 "id": "zv2_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  148.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
                }
               },
               {
                "box": {
                 "id": "c2_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  204.0,
                  51.0,
                  22.0
                 ],
                 "text": "- 0.0"
                }
               },
               {
                "box": {
                 "id": "c2_1",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  248.0,
                  56.8,
                  22.0
                 ],
                 "text": "abs 0."
                }
               },
               {
                "box": {
                 "id": "c2_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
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
                 "text": "< 0.0006"
                }
               },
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
                  30,
                  30
                 ],
                 "index": 1,
                 "comment": ""
                }
               },
               {
                "box": {
                 "id": "out",
                 "maxclass": "outlet",
                 "numinlets": 1,
                 "numoutlets": 0,
                 "patching_rect": [
                  20.0,
                  336.0,
                  30,
                  30
                 ],
                 "index": 1,
                 "comment": ""
                }
               }
              ],
              "lines": [
               {
                "patchline": {
                 "source": [
                  "r2_0",
                  0
                 ],
                 "destination": [
                  "h2_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zr2_0",
                  0
                 ],
                 "destination": [
                  "zv2_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv2_0",
                  0
                 ],
                 "destination": [
                  "h2_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "h2_0",
                  0
                 ],
                 "destination": [
                  "c2_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c2_0",
                  0
                 ],
                 "destination": [
                  "c2_1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c2_1",
                  0
                 ],
                 "destination": [
                  "c2_2",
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
                  "h2_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c2_2",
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
             "id": "p_watch_m2000_max",
             "maxclass": "newobj",
             "text": "p watch_m2000_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              154.0,
              72.0,
              120.19999999999999,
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
               584.0,
               386.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "r3_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  48.0,
                  116.0,
                  85.8,
                  22.0
                 ],
                 "text": "r m2000_max"
                }
               },
               {
                "box": {
                 "id": "h3_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  160.0,
                  85.8,
                  22.0
                 ],
                 "text": "float -999."
                }
               },
               {
                "box": {
                 "id": "zr3_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  148.0,
                  72.0,
                  416.4,
                  22.0
                 ],
                 "text": "r brita~_basic_the_loud_tone_passes_and_the_quiet_one_is_gated_begin"
                }
               },
               {
                "box": {
                 "id": "zv3_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  148.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
                }
               },
               {
                "box": {
                 "id": "c3_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  204.0,
                  51.0,
                  22.0
                 ],
                 "text": "- 0.0"
                }
               },
               {
                "box": {
                 "id": "c3_1",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  248.0,
                  56.8,
                  22.0
                 ],
                 "text": "abs 0."
                }
               },
               {
                "box": {
                 "id": "c3_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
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
                 "text": "< 0.0006"
                }
               },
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
                  30,
                  30
                 ],
                 "index": 1,
                 "comment": ""
                }
               },
               {
                "box": {
                 "id": "out",
                 "maxclass": "outlet",
                 "numinlets": 1,
                 "numoutlets": 0,
                 "patching_rect": [
                  20.0,
                  336.0,
                  30,
                  30
                 ],
                 "index": 1,
                 "comment": ""
                }
               }
              ],
              "lines": [
               {
                "patchline": {
                 "source": [
                  "r3_0",
                  0
                 ],
                 "destination": [
                  "h3_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zr3_0",
                  0
                 ],
                 "destination": [
                  "zv3_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv3_0",
                  0
                 ],
                 "destination": [
                  "h3_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "h3_0",
                  0
                 ],
                 "destination": [
                  "c3_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c3_0",
                  0
                 ],
                 "destination": [
                  "c3_1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c3_1",
                  0
                 ],
                 "destination": [
                  "c3_2",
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
                  "h3_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c3_2",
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
             "id": "in0",
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              20.0,
              30,
              30
             ],
             "index": 1,
             "comment": ""
            }
           },
           {
            "box": {
             "id": "in1",
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              154.0,
              20.0,
              30,
              30
             ],
             "index": 2,
             "comment": ""
            }
           },
           {
            "box": {
             "id": "out0",
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              20.0,
              116.0,
              30,
              30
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
              154.0,
              116.0,
              30,
              30
             ],
             "index": 2,
             "comment": ""
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "in0",
              0
             ],
             "destination": [
              "p_watch_m2000_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in1",
              0
             ],
             "destination": [
              "p_watch_m2000_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_m2000_min",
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
              "p_watch_m2000_max",
              0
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
          "t3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t3",
          0
         ],
         "destination": [
          "done",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t3",
          4
         ],
         "destination": [
          "p_watch_m1000",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t3",
          3
         ],
         "destination": [
          "p_watch_m1000",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_m1000",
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
          "p_watch_m1000",
          1
         ],
         "destination": [
          "out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t3",
          2
         ],
         "destination": [
          "p_watch_m2000",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t3",
          1
         ],
         "destination": [
          "p_watch_m2000",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_m2000",
          0
         ],
         "destination": [
          "out2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_m2000",
          1
         ],
         "destination": [
          "out3",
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
     "id": "step13_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      106.4,
      5182.0,
      324.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/loud_tone_passes_min",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step13_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      792.0,
      5182.0,
      327.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/loud_tone_passes_max",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step13_a2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      414.4,
      5087.0,
      339.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/quiet_tone_is_gated_min",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step13_a3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      777.4,
      5087.0,
      341.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/brita~/basic/quiet_tone_is_gated_max",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step14",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      5241.0,
      42.6,
      22.0
     ],
     "text": "p stop",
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
       285.0,
       210.0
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
         "id": "done",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          160.0,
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
          101.2,
          22.0
         ],
         "text": "t b 0"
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
          202.0,
          116.0,
          62.6,
          22.0
         ],
         "text": "s a_dsp"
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
         "text": "delay 100"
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
          108.0,
          116.0,
          85.8,
          20.0
         ],
         "text": "audio stops"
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
     "id": "term",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      30.0,
      5285.0,
      103.2,
      22.0
     ],
     "text": "test.terminate"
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
      46.5,
      437.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step1_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      803.6,
      437.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step1_a2",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      79.5,
      342.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step1_a3",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      738.4,
      342.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step1_a4",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      696.4,
      247.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step1_a5",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      699.0,
      152.0,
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
      58.1,
      964.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      86.3,
      869.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a2",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      805.4,
      869.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a3",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      720.8,
      774.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a4",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      678.8,
      679.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a5",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      681.4,
      584.0,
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
      62.2,
      1586.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step3_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      94.3,
      1491.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step3_a2",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      126.5,
      1396.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step3_a3",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      158.7,
      1301.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step3_a4",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      190.8,
      1206.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step3_a5",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      223.0,
      1111.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step4_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      50.6,
      2018.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step4_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      844.6,
      2018.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step4_a2",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      91.7,
      1923.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step4_a3",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      760.0,
      1923.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step4_a4",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      718.0,
      1828.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step4_a5",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      720.6,
      1733.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step5_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      60.1,
      2640.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step5_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      90.3,
      2545.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step5_a2",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      120.4,
      2450.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step5_a3",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      150.5,
      2355.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step5_a4",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      180.7,
      2260.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step5_a5",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      210.8,
      2165.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step6_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      46.5,
      3072.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step6_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      810.0,
      3072.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step6_a2",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      79.5,
      2977.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step6_a3",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      738.4,
      2977.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step6_a4",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      696.4,
      2882.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step6_a5",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      699.0,
      2787.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step7_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      54.0,
      3599.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step7_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      77.9,
      3504.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step7_a2",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      780.4,
      3504.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step7_a3",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      695.8,
      3409.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step7_a4",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      653.8,
      3314.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step7_a5",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      656.4,
      3219.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step8_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      50.8,
      4031.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step8_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      846.2,
      4031.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step8_a2",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      92.5,
      3936.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step8_a3",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      761.6,
      3936.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step8_a4",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      719.6,
      3841.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step8_a5",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      722.2,
      3746.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step9_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      59.2,
      4558.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step9_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      804.0,
      4558.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step9_a2",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      804.0,
      4463.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step9_a3",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      719.4,
      4368.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step9_a4",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      677.4,
      4273.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step9_a5",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      680.0,
      4178.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step10_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      144.2,
      4705.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step11_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      119.8,
      4852.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step13_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      106.4,
      5138.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step13_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      792.0,
      5138.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step13_a2",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      414.4,
      5043.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step13_a3",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      777.4,
      5043.0,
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
      5351.0,
      70.0,
      22.0
     ],
     "patcher": {
      "rect": [
       100.0,
       100.0,
       1127.2,
       800.0
      ],
      "fileversion": 1,
      "boxes": [
       {
        "box": {
         "id": "snd_offset",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          818.6000000000001,
          914.0,
          161.2,
          22.0
         ],
         "text": "j.send /br/preset_offset"
        }
       },
       {
        "box": {
         "id": "o3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          228.0,
          20.0,
          85.8,
          22.0
         ],
         "text": "cycle~ 2000"
        }
       },
       {
        "box": {
         "id": "o27",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          621.6,
          404.0,
          80.0,
          22.0
         ],
         "text": "onepole~ 2"
        }
       },
       {
        "box": {
         "id": "o21",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          638.2,
          20.0,
          91.6,
          22.0
         ],
         "text": "phasor~ 2000"
        }
       },
       {
        "box": {
         "id": "o29",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          725.6,
          340.0,
          80.0,
          22.0
         ],
         "text": "onepole~ 2"
        }
       },
       {
        "box": {
         "id": "o38",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          550.0,
          1104.0,
          97.4,
          22.0
         ],
         "text": "s zzbr_offset"
        }
       },
       {
        "box": {
         "id": "o58",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          1104.0,
          80.0,
          22.0
         ],
         "text": "s zzbr_dec"
        }
       },
       {
        "box": {
         "id": "ms_left_mm",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          118.2,
          276.0,
          62.6,
          22.0
         ],
         "text": "minmax~"
        }
       },
       {
        "box": {
         "id": "o19",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          413.6,
          532.0,
          40.0,
          22.0
         ],
         "text": "+~"
        }
       },
       {
        "box": {
         "id": "ms_m2000_r",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          753.8,
          20.0,
          68.4,
          22.0
         ],
         "text": "r a_snap"
        }
       },
       {
        "box": {
         "id": "ms_m2000_min",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          593.6,
          724.0,
          74.2,
          22.0
         ],
         "text": "snapshot~"
        }
       },
       {
        "box": {
         "id": "rin36",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          818.6000000000001,
          850.0,
          80.0,
          22.0
         ],
         "text": "r s_offset"
        }
       },
       {
        "box": {
         "id": "rin56",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          393.4,
          1292.0,
          62.6,
          22.0
         ],
         "text": "r s_dec"
        }
       },
       {
        "box": {
         "id": "au_a_countr",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20.0,
          850.0,
          74.2,
          22.0
         ],
         "text": "r a_count"
        }
       },
       {
        "box": {
         "id": "o42",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          267.6,
          1104.0,
          85.8,
          22.0
         ],
         "text": "s zzbr_puck"
        }
       },
       {
        "box": {
         "id": "ms_m1000_mins",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          248.6,
          788.0,
          85.8,
          22.0
         ],
         "text": "s m1000_min"
        }
       },
       {
        "box": {
         "id": "o18",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          517.6,
          468.0,
          40.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "o31",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          621.6,
          468.0,
          40.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "o14",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          365.59999999999997,
          276.0,
          40.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "o9",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          499.40000000000003,
          84.0,
          62.6,
          22.0
         ],
         "text": "+~ 0.25"
        }
       },
       {
        "box": {
         "id": "dm",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          285.0,
          1292.0,
          68.4,
          22.0
         ],
         "text": "r br_msg"
        }
       },
       {
        "box": {
         "id": "snd_att",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          134.2,
          914.0,
          196.0,
          22.0
         ],
         "text": "j.send /br/dsp/response/attack"
        }
       },
       {
        "box": {
         "id": "o62",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          457.2,
          1230.0,
          80.0,
          22.0
         ],
         "text": "s zzbr_pre"
        }
       },
       {
        "box": {
         "id": "o7",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          430.2,
          20.0,
          91.6,
          22.0
         ],
         "text": "phasor~ 1000"
        }
       },
       {
        "box": {
         "id": "rc_att",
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
          1166.0,
          213.4,
          22.0
         ],
         "text": "j.receive /br/dsp/response/attack"
        }
       },
       {
        "box": {
         "id": "ms_left_min",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          217.2,
          340.0,
          74.2,
          22.0
         ],
         "text": "snapshot~"
        }
       },
       {
        "box": {
         "id": "ms_m2000_maxs",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          753.8,
          788.0,
          85.8,
          22.0
         ],
         "text": "s m2000_max"
        }
       },
       {
        "box": {
         "id": "o2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          118.19999999999999,
          84.0,
          56.8,
          22.0
         ],
         "text": "*~ 0.5"
        }
       },
       {
        "box": {
         "id": "au_a_state",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          623.6,
          1292.0,
          74.2,
          22.0
         ],
         "text": "dspstate~"
        }
       },
       {
        "box": {
         "id": "snd_inv",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          273.4,
          1230.0,
          143.8,
          22.0
         ],
         "text": "j.send /br/dsp/invert"
        }
       },
       {
        "box": {
         "id": "au_a_on",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          474.2,
          978.0,
          85.8,
          22.0
         ],
         "text": "; dsp start"
        }
       },
       {
        "box": {
         "id": "o20",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          413.6,
          596.0,
          51.0,
          22.0
         ],
         "text": "sqrt~"
        }
       },
       {
        "box": {
         "id": "o5",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          118.2,
          148.0,
          40.0,
          22.0
         ],
         "text": "+~"
        }
       },
       {
        "box": {
         "id": "au_a_sel",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          370.2,
          914.0,
          62.6,
          22.0
         ],
         "text": "sel 0 1"
        }
       },
       {
        "box": {
         "id": "ms_left_mins",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          217.2,
          404.0,
          80.0,
          22.0
         ],
         "text": "s left_min"
        }
       },
       {
        "box": {
         "id": "rc_pre",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          457.19999999999993,
          1166.0,
          207.6,
          22.0
         ],
         "text": "j.receive /br/dsp/limiter/preamp"
        }
       },
       {
        "box": {
         "id": "o13",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          413.6,
          404.0,
          80.0,
          22.0
         ],
         "text": "onepole~ 2"
        }
       },
       {
        "box": {
         "id": "rc_dec",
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
          1040.0,
          207.6,
          22.0
         ],
         "text": "j.receive /br/dsp/response/decay"
        }
       },
       {
        "box": {
         "id": "snd_dec",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          393.4,
          1356.0,
          190.2,
          22.0
         ],
         "text": "j.send /br/dsp/response/decay"
        }
       },
       {
        "box": {
         "id": "ms_left_maxs",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          315.4,
          404.0,
          80.0,
          22.0
         ],
         "text": "s left_max"
        }
       },
       {
        "box": {
         "id": "au_a_click",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20.0,
          84.0,
          56.8,
          22.0
         ],
         "text": "click~"
        }
       },
       {
        "box": {
         "id": "o25",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          429.59999999999997,
          276.0,
          40.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "rc_puck",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          267.6,
          1040.0,
          242.4,
          22.0
         ],
         "text": "j.receive /br/hipnoscope/puck_position"
        }
       },
       {
        "box": {
         "id": "o22",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          638.2,
          84.0,
          45.2,
          22.0
         ],
         "text": "cos~"
        }
       },
       {
        "box": {
         "id": "o32",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          725.6,
          468.0,
          40.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "o50",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          704.8,
          1230.0,
          80.0,
          22.0
         ],
         "text": "s zzbr_inv"
        }
       },
       {
        "box": {
         "id": "snd_thr",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          906.0,
          1230.0,
          161.2,
          22.0
         ],
         "text": "j.send /br/dsp/threshold"
        }
       },
       {
        "box": {
         "id": "o12",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          413.59999999999997,
          340.0,
          80.0,
          22.0
         ],
         "text": "onepole~ 2"
        }
       },
       {
        "box": {
         "id": "snd_pre",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          768.6,
          1104.0,
          190.2,
          22.0
         ],
         "text": "j.send /br/dsp/limiter/preamp"
        }
       },
       {
        "box": {
         "id": "rin40",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20.0,
          1292.0,
          68.4,
          22.0
         ],
         "text": "r s_puck"
        }
       },
       {
        "box": {
         "id": "o54",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          1230.0,
          80.0,
          22.0
         ],
         "text": "s zzbr_att"
        }
       },
       {
        "box": {
         "id": "rin44",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          906.0,
          1166.0,
          62.6,
          22.0
         ],
         "text": "r s_thr"
        }
       },
       {
        "box": {
         "id": "au_a_ref",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20.0,
          914.0,
          56.8,
          22.0
         ],
         "text": "count~"
        }
       },
       {
        "box": {
         "id": "rin60",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          768.6,
          1040.0,
          62.6,
          22.0
         ],
         "text": "r s_pre"
        }
       },
       {
        "box": {
         "id": "o11",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          301.59999999999997,
          276.0,
          40.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "snd_puck",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20.0,
          1356.0,
          225.0,
          22.0
         ],
         "text": "j.send /br/hipnoscope/puck_position"
        }
       },
       {
        "box": {
         "id": "au_a_dsp",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          370.2,
          850.0,
          62.6,
          22.0
         ],
         "text": "r a_dsp"
        }
       },
       {
        "box": {
         "id": "o34",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          621.6,
          596.0,
          51.0,
          22.0
         ],
         "text": "sqrt~"
        }
       },
       {
        "box": {
         "id": "o46",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          600.0,
          914.0,
          80.0,
          22.0
         ],
         "text": "s zzbr_thr"
        }
       },
       {
        "box": {
         "id": "o10",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          499.40000000000003,
          148.0,
          45.2,
          22.0
         ],
         "text": "cos~"
        }
       },
       {
        "box": {
         "id": "rin48",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          273.4,
          1166.0,
          62.6,
          22.0
         ],
         "text": "r s_inv"
        }
       },
       {
        "box": {
         "id": "ms_m2000_max",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          753.8,
          724.0,
          74.2,
          22.0
         ],
         "text": "snapshot~"
        }
       },
       {
        "box": {
         "id": "o33",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          621.6,
          532.0,
          40.0,
          22.0
         ],
         "text": "+~"
        }
       },
       {
        "box": {
         "id": "ms_m1000_max",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          495.40000000000003,
          724.0,
          74.2,
          22.0
         ],
         "text": "snapshot~"
        }
       },
       {
        "box": {
         "id": "rin52",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          134.2,
          850.0,
          62.6,
          22.0
         ],
         "text": "r s_att"
        }
       },
       {
        "box": {
         "id": "o23",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          707.4000000000001,
          84.0,
          62.6,
          22.0
         ],
         "text": "+~ 0.25"
        }
       },
       {
        "box": {
         "id": "o24",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          707.4000000000001,
          148.0,
          45.2,
          22.0
         ],
         "text": "cos~"
        }
       },
       {
        "box": {
         "id": "ms_m1000_r",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          545.8,
          20.0,
          68.4,
          22.0
         ],
         "text": "r a_snap"
        }
       },
       {
        "box": {
         "id": "ms_m1000_maxs",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          495.4,
          788.0,
          85.8,
          22.0
         ],
         "text": "s m1000_max"
        }
       },
       {
        "box": {
         "id": "ms_m1000_min",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          248.6,
          724.0,
          74.2,
          22.0
         ],
         "text": "snapshot~"
        }
       },
       {
        "box": {
         "id": "o28",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          493.6,
          276.0,
          40.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "ms_m2000_mm",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          352.6,
          660.0,
          62.6,
          22.0
         ],
         "text": "minmax~"
        }
       },
       {
        "box": {
         "id": "o26",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          621.5999999999999,
          340.0,
          80.0,
          22.0
         ],
         "text": "onepole~ 2"
        }
       },
       {
        "box": {
         "id": "o15",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          517.5999999999999,
          340.0,
          80.0,
          22.0
         ],
         "text": "onepole~ 2"
        }
       },
       {
        "box": {
         "id": "o6",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          118.2,
          212.0,
          109.0,
          22.0
         ],
         "text": "brita~.model br"
        }
       },
       {
        "box": {
         "id": "o16",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          517.6,
          404.0,
          80.0,
          22.0
         ],
         "text": "onepole~ 2"
        }
       },
       {
        "box": {
         "id": "rc_offset",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          550.0,
          1040.0,
          178.6,
          22.0
         ],
         "text": "j.receive /br/preset_offset"
        }
       },
       {
        "box": {
         "id": "ms_m2000_mins",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          593.6,
          788.0,
          85.8,
          22.0
         ],
         "text": "s m2000_min"
        }
       },
       {
        "box": {
         "id": "rc_thr",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          600.0,
          850.0,
          178.6,
          22.0
         ],
         "text": "j.receive /br/dsp/threshold"
        }
       },
       {
        "box": {
         "id": "o4",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          228.0,
          84.0,
          68.4,
          22.0
         ],
         "text": "*~ 0.005"
        }
       },
       {
        "box": {
         "id": "ms_left_r",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          337.8,
          20.0,
          68.4,
          22.0
         ],
         "text": "r a_snap"
        }
       },
       {
        "box": {
         "id": "au_a_resetr",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20.0,
          20.0,
          74.2,
          22.0
         ],
         "text": "r a_reset"
        }
       },
       {
        "box": {
         "id": "ms_left_max",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          315.40000000000003,
          340.0,
          74.2,
          22.0
         ],
         "text": "snapshot~"
        }
       },
       {
        "box": {
         "id": "o17",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          413.6,
          468.0,
          40.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "id": "au_a_off",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          370.2,
          978.0,
          80.0,
          22.0
         ],
         "text": "; dsp stop"
        }
       },
       {
        "box": {
         "id": "o30",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          725.6,
          404.0,
          80.0,
          22.0
         ],
         "text": "onepole~ 2"
        }
       },
       {
        "box": {
         "id": "ms_m1000_mm",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          248.59999999999997,
          660.0,
          62.6,
          22.0
         ],
         "text": "minmax~"
        }
       },
       {
        "box": {
         "id": "view",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          285.0,
          1356.0,
          56.8,
          22.0
         ],
         "text": "p view",
         "patcher": {
          "boxes": [
           {
            "box": {
             "id": "i",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              20.0,
              51.0,
              22.0
             ],
             "text": "inlet"
            }
           },
           {
            "box": {
             "id": "jv",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              86.0,
              20.0,
              80.0,
              22.0
             ],
             "text": "j.view /br"
            }
           },
           {
            "box": {
             "id": "ui",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              64.0,
              45.2,
              22.0
             ],
             "text": "j.ui"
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
              "ui",
              0
             ]
            }
           }
          ],
          "rect": [
           34.0,
           96.0,
           186.0,
           106.0
          ],
          "fileversion": 1
         }
        }
       },
       {
        "box": {
         "id": "o1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          118.19999999999999,
          20.0,
          85.8,
          22.0
         ],
         "text": "cycle~ 1000"
        }
       },
       {
        "box": {
         "id": "o8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          430.2,
          84.0,
          45.2,
          22.0
         ],
         "text": "cos~"
        }
       },
       {
        "box": {
         "id": "rc_inv",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          704.8,
          1166.0,
          161.2,
          22.0
         ],
         "text": "j.receive /br/dsp/invert"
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
          1398.0,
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
          "au_a_dsp",
          0
         ],
         "destination": [
          "au_a_sel",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "au_a_sel",
          0
         ],
         "destination": [
          "au_a_off",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "au_a_sel",
          1
         ],
         "destination": [
          "au_a_on",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "au_a_countr",
          0
         ],
         "destination": [
          "au_a_ref",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "au_a_resetr",
          0
         ],
         "destination": [
          "au_a_click",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o1",
          0
         ],
         "destination": [
          "o2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o3",
          0
         ],
         "destination": [
          "o4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o2",
          0
         ],
         "destination": [
          "o5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o4",
          0
         ],
         "destination": [
          "o5",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o5",
          0
         ],
         "destination": [
          "o6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o5",
          0
         ],
         "destination": [
          "o6",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o6",
          0
         ],
         "destination": [
          "ms_left_mm",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "au_a_click",
          0
         ],
         "destination": [
          "ms_left_mm",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_left_mm",
          0
         ],
         "destination": [
          "ms_left_min",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_left_r",
          0
         ],
         "destination": [
          "ms_left_min",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_left_min",
          0
         ],
         "destination": [
          "ms_left_mins",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_left_mm",
          1
         ],
         "destination": [
          "ms_left_max",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_left_r",
          0
         ],
         "destination": [
          "ms_left_max",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_left_max",
          0
         ],
         "destination": [
          "ms_left_maxs",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o7",
          0
         ],
         "destination": [
          "o8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o7",
          0
         ],
         "destination": [
          "o9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o9",
          0
         ],
         "destination": [
          "o10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o6",
          0
         ],
         "destination": [
          "o11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o8",
          0
         ],
         "destination": [
          "o11",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o11",
          0
         ],
         "destination": [
          "o12",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o12",
          0
         ],
         "destination": [
          "o13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o6",
          0
         ],
         "destination": [
          "o14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o10",
          0
         ],
         "destination": [
          "o14",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o14",
          0
         ],
         "destination": [
          "o15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o15",
          0
         ],
         "destination": [
          "o16",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o13",
          0
         ],
         "destination": [
          "o17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o13",
          0
         ],
         "destination": [
          "o17",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o16",
          0
         ],
         "destination": [
          "o18",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o16",
          0
         ],
         "destination": [
          "o18",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o17",
          0
         ],
         "destination": [
          "o19",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o18",
          0
         ],
         "destination": [
          "o19",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o19",
          0
         ],
         "destination": [
          "o20",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o20",
          0
         ],
         "destination": [
          "ms_m1000_mm",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "au_a_click",
          0
         ],
         "destination": [
          "ms_m1000_mm",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_m1000_mm",
          0
         ],
         "destination": [
          "ms_m1000_min",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_m1000_r",
          0
         ],
         "destination": [
          "ms_m1000_min",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_m1000_min",
          0
         ],
         "destination": [
          "ms_m1000_mins",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_m1000_mm",
          1
         ],
         "destination": [
          "ms_m1000_max",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_m1000_r",
          0
         ],
         "destination": [
          "ms_m1000_max",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_m1000_max",
          0
         ],
         "destination": [
          "ms_m1000_maxs",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o21",
          0
         ],
         "destination": [
          "o22",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o21",
          0
         ],
         "destination": [
          "o23",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o23",
          0
         ],
         "destination": [
          "o24",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o6",
          0
         ],
         "destination": [
          "o25",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o22",
          0
         ],
         "destination": [
          "o25",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o25",
          0
         ],
         "destination": [
          "o26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o26",
          0
         ],
         "destination": [
          "o27",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o6",
          0
         ],
         "destination": [
          "o28",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o24",
          0
         ],
         "destination": [
          "o28",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o28",
          0
         ],
         "destination": [
          "o29",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o29",
          0
         ],
         "destination": [
          "o30",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o27",
          0
         ],
         "destination": [
          "o31",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o27",
          0
         ],
         "destination": [
          "o31",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o30",
          0
         ],
         "destination": [
          "o32",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o30",
          0
         ],
         "destination": [
          "o32",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o31",
          0
         ],
         "destination": [
          "o33",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o32",
          0
         ],
         "destination": [
          "o33",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o33",
          0
         ],
         "destination": [
          "o34",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o34",
          0
         ],
         "destination": [
          "ms_m2000_mm",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "au_a_click",
          0
         ],
         "destination": [
          "ms_m2000_mm",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_m2000_mm",
          0
         ],
         "destination": [
          "ms_m2000_min",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_m2000_r",
          0
         ],
         "destination": [
          "ms_m2000_min",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_m2000_min",
          0
         ],
         "destination": [
          "ms_m2000_mins",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_m2000_mm",
          1
         ],
         "destination": [
          "ms_m2000_max",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_m2000_r",
          0
         ],
         "destination": [
          "ms_m2000_max",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_m2000_max",
          0
         ],
         "destination": [
          "ms_m2000_maxs",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rin36",
          0
         ],
         "destination": [
          "snd_offset",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rc_offset",
          0
         ],
         "destination": [
          "o38",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rin40",
          0
         ],
         "destination": [
          "snd_puck",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rc_puck",
          0
         ],
         "destination": [
          "o42",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rin44",
          0
         ],
         "destination": [
          "snd_thr",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rc_thr",
          0
         ],
         "destination": [
          "o46",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rin48",
          0
         ],
         "destination": [
          "snd_inv",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rc_inv",
          0
         ],
         "destination": [
          "o50",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rin52",
          0
         ],
         "destination": [
          "snd_att",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rc_att",
          0
         ],
         "destination": [
          "o54",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rin56",
          0
         ],
         "destination": [
          "snd_dec",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rc_dec",
          0
         ],
         "destination": [
          "o58",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rin60",
          0
         ],
         "destination": [
          "snd_pre",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rc_pre",
          0
         ],
         "destination": [
          "o62",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "dm",
          0
         ],
         "destination": [
          "view",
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
     "id": "scroll_padding",
     "maxclass": "comment",
     "text": "",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      5393.0,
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
      2
     ],
     "destination": [
      "tg_step1_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step1",
      3
     ],
     "destination": [
      "tg_step1_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step1",
      4
     ],
     "destination": [
      "tg_step1_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step1",
      5
     ],
     "destination": [
      "tg_step1_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step1",
      6
     ],
     "destination": [
      "tg_step1_a5",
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
      2
     ],
     "destination": [
      "tg_step2_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      3
     ],
     "destination": [
      "tg_step2_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      4
     ],
     "destination": [
      "tg_step2_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      5
     ],
     "destination": [
      "tg_step2_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      6
     ],
     "destination": [
      "tg_step2_a5",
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
      2
     ],
     "destination": [
      "tg_step3_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step3",
      3
     ],
     "destination": [
      "tg_step3_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step3",
      4
     ],
     "destination": [
      "tg_step3_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step3",
      5
     ],
     "destination": [
      "tg_step3_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step3",
      6
     ],
     "destination": [
      "tg_step3_a5",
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
      "step4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step4",
      1
     ],
     "destination": [
      "tg_step4_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step4",
      2
     ],
     "destination": [
      "tg_step4_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step4",
      3
     ],
     "destination": [
      "tg_step4_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step4",
      4
     ],
     "destination": [
      "tg_step4_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step4",
      5
     ],
     "destination": [
      "tg_step4_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step4",
      6
     ],
     "destination": [
      "tg_step4_a5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step4",
      0
     ],
     "destination": [
      "step5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step5",
      1
     ],
     "destination": [
      "tg_step5_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step5",
      2
     ],
     "destination": [
      "tg_step5_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step5",
      3
     ],
     "destination": [
      "tg_step5_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step5",
      4
     ],
     "destination": [
      "tg_step5_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step5",
      5
     ],
     "destination": [
      "tg_step5_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step5",
      6
     ],
     "destination": [
      "tg_step5_a5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step5",
      0
     ],
     "destination": [
      "step6",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step6",
      1
     ],
     "destination": [
      "tg_step6_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step6",
      2
     ],
     "destination": [
      "tg_step6_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step6",
      3
     ],
     "destination": [
      "tg_step6_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step6",
      4
     ],
     "destination": [
      "tg_step6_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step6",
      5
     ],
     "destination": [
      "tg_step6_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step6",
      6
     ],
     "destination": [
      "tg_step6_a5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step6",
      0
     ],
     "destination": [
      "step7",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step7",
      1
     ],
     "destination": [
      "tg_step7_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step7",
      2
     ],
     "destination": [
      "tg_step7_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step7",
      3
     ],
     "destination": [
      "tg_step7_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step7",
      4
     ],
     "destination": [
      "tg_step7_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step7",
      5
     ],
     "destination": [
      "tg_step7_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step7",
      6
     ],
     "destination": [
      "tg_step7_a5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step7",
      0
     ],
     "destination": [
      "step8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step8",
      1
     ],
     "destination": [
      "tg_step8_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step8",
      2
     ],
     "destination": [
      "tg_step8_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step8",
      3
     ],
     "destination": [
      "tg_step8_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step8",
      4
     ],
     "destination": [
      "tg_step8_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step8",
      5
     ],
     "destination": [
      "tg_step8_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step8",
      6
     ],
     "destination": [
      "tg_step8_a5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step8",
      0
     ],
     "destination": [
      "step9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step9",
      1
     ],
     "destination": [
      "tg_step9_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step9",
      2
     ],
     "destination": [
      "tg_step9_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step9",
      3
     ],
     "destination": [
      "tg_step9_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step9",
      4
     ],
     "destination": [
      "tg_step9_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step9",
      5
     ],
     "destination": [
      "tg_step9_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step9",
      6
     ],
     "destination": [
      "tg_step9_a5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step9",
      0
     ],
     "destination": [
      "step10",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step10",
      1
     ],
     "destination": [
      "tg_step10_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step10",
      0
     ],
     "destination": [
      "step11",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step11",
      1
     ],
     "destination": [
      "tg_step11_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step11",
      0
     ],
     "destination": [
      "step12",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step12",
      0
     ],
     "destination": [
      "step13",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step13",
      1
     ],
     "destination": [
      "tg_step13_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step13",
      2
     ],
     "destination": [
      "tg_step13_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step13",
      3
     ],
     "destination": [
      "tg_step13_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step13",
      4
     ],
     "destination": [
      "tg_step13_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step13",
      0
     ],
     "destination": [
      "step14",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step14",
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
      "tg_step1_a1",
      0
     ],
     "destination": [
      "step1_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step1_a2",
      0
     ],
     "destination": [
      "step1_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step1_a3",
      0
     ],
     "destination": [
      "step1_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step1_a4",
      0
     ],
     "destination": [
      "step1_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step1_a5",
      0
     ],
     "destination": [
      "step1_a5",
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
      "tg_step2_a1",
      0
     ],
     "destination": [
      "step2_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step2_a2",
      0
     ],
     "destination": [
      "step2_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step2_a3",
      0
     ],
     "destination": [
      "step2_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step2_a4",
      0
     ],
     "destination": [
      "step2_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step2_a5",
      0
     ],
     "destination": [
      "step2_a5",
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
   },
   {
    "patchline": {
     "source": [
      "tg_step3_a1",
      0
     ],
     "destination": [
      "step3_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step3_a2",
      0
     ],
     "destination": [
      "step3_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step3_a3",
      0
     ],
     "destination": [
      "step3_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step3_a4",
      0
     ],
     "destination": [
      "step3_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step3_a5",
      0
     ],
     "destination": [
      "step3_a5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step4_a0",
      0
     ],
     "destination": [
      "step4_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step4_a1",
      0
     ],
     "destination": [
      "step4_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step4_a2",
      0
     ],
     "destination": [
      "step4_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step4_a3",
      0
     ],
     "destination": [
      "step4_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step4_a4",
      0
     ],
     "destination": [
      "step4_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step4_a5",
      0
     ],
     "destination": [
      "step4_a5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step5_a0",
      0
     ],
     "destination": [
      "step5_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step5_a1",
      0
     ],
     "destination": [
      "step5_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step5_a2",
      0
     ],
     "destination": [
      "step5_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step5_a3",
      0
     ],
     "destination": [
      "step5_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step5_a4",
      0
     ],
     "destination": [
      "step5_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step5_a5",
      0
     ],
     "destination": [
      "step5_a5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step6_a0",
      0
     ],
     "destination": [
      "step6_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step6_a1",
      0
     ],
     "destination": [
      "step6_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step6_a2",
      0
     ],
     "destination": [
      "step6_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step6_a3",
      0
     ],
     "destination": [
      "step6_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step6_a4",
      0
     ],
     "destination": [
      "step6_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step6_a5",
      0
     ],
     "destination": [
      "step6_a5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step7_a0",
      0
     ],
     "destination": [
      "step7_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step7_a1",
      0
     ],
     "destination": [
      "step7_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step7_a2",
      0
     ],
     "destination": [
      "step7_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step7_a3",
      0
     ],
     "destination": [
      "step7_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step7_a4",
      0
     ],
     "destination": [
      "step7_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step7_a5",
      0
     ],
     "destination": [
      "step7_a5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step8_a0",
      0
     ],
     "destination": [
      "step8_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step8_a1",
      0
     ],
     "destination": [
      "step8_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step8_a2",
      0
     ],
     "destination": [
      "step8_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step8_a3",
      0
     ],
     "destination": [
      "step8_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step8_a4",
      0
     ],
     "destination": [
      "step8_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step8_a5",
      0
     ],
     "destination": [
      "step8_a5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step9_a0",
      0
     ],
     "destination": [
      "step9_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step9_a1",
      0
     ],
     "destination": [
      "step9_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step9_a2",
      0
     ],
     "destination": [
      "step9_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step9_a3",
      0
     ],
     "destination": [
      "step9_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step9_a4",
      0
     ],
     "destination": [
      "step9_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step9_a5",
      0
     ],
     "destination": [
      "step9_a5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step10_a0",
      0
     ],
     "destination": [
      "step10_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step11_a0",
      0
     ],
     "destination": [
      "step11_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step13_a0",
      0
     ],
     "destination": [
      "step13_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step13_a1",
      0
     ],
     "destination": [
      "step13_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step13_a2",
      0
     ],
     "destination": [
      "step13_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step13_a3",
      0
     ],
     "destination": [
      "step13_a3",
      0
     ]
    }
   }
  ]
 }
}