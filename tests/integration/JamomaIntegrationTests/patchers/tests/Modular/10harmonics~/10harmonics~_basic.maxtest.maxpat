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
   1188.0,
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
       785.0,
       474.0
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
          358.0,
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
          404.0,
          424.0,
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
          358.0,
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
          390.0,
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
          468.0,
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
          468.0,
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
          404.0,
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
          72.0,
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
          404.0,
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
          610.0,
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
          404.0,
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
          522.0,
          248.0,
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
          404.0,
          292.0,
          101.2,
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
          590.0,
          380.0,
          68.4,
          22.0
         ],
         "text": "s hh_msg"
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
          586.0,
          336.0,
          178.6,
          22.0
         ],
         "text": "menu:choose presets default"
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
          404.0,
          336.0,
          74.2,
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
          432.0,
          380.0,
          149.6,
          20.0
         ],
         "text": "the preset is recalled"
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
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      108.0,
      51.0,
      22.0
     ],
     "text": "p settle",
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
       254.0,
       166.0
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
          154.0,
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
          154.0,
          116.0,
          30.0,
          30.0
         ]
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
          154.0,
          72.0,
          80.0,
          22.0
         ],
         "text": "delay 1500"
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
          72.0,
          126.4,
          20.0
         ],
         "text": "the filters settle"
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
     "id": "step2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 21,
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
      "",
      "",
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
      30.0,
      152.0,
      314.0,
      22.0
     ],
     "text": "p default_partials",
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
       1031.0,
       442.0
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
          36.0,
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
          284.0,
          392.0,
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
          930.0,
          392.0,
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
          991.6,
          392.0,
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
          817.7,
          392.0,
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
          867.7,
          392.0,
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
          718.0,
          392.0,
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
          768.0,
          392.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out6",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          624.0,
          392.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out7",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          674.0,
          392.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out8",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          528.0,
          392.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out9",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          580.0,
          392.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out10",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          434.0,
          392.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out11",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          484.0,
          392.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out12",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          334.0,
          392.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out13",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          390.0,
          392.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out14",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          196.0,
          392.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out15",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          240.0,
          392.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out16",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          108.0,
          392.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out17",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          152.0,
          392.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out18",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          392.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "out19",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          64.0,
          392.0,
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
          36.0,
          72.0,
          508.0,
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
          526.0,
          116.0,
          271.4,
          22.0
         ],
         "text": "s 10harmonics~_basic_default_partials_begin"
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
          280.5,
          116.0,
          74.2,
          22.0
         ],
         "text": "s a_reset"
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
          36.0,
          116.0,
          68.4,
          22.0
         ],
         "text": "delay 80"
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
          438.0,
          116.0,
          80.0,
          20.0
         ],
         "text": "audio runs"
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
          36.0,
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
          388.0,
          204.0,
          68.4,
          22.0
         ],
         "text": "s a_snap"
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
          36.0,
          204.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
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
          36.0,
          248.0,
          138.0,
          20.0
         ],
         "text": "the snapshots arrive"
        }
       },
       {
        "box": {
         "id": "t2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 21,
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
          "",
          "",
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
          36.0,
          276.0,
          912.0,
          22.0
         ],
         "text": "t b b b b b b b b b b b b b b b b b b b b b"
        }
       },
       {
        "box": {
         "id": "p_partial_1",
         "maxclass": "newobj",
         "text": "p partial_1",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          930.0,
          348.0,
          80.6,
          22.0
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {},
          "classnamespace": "box",
          "rect": [
           100.0,
           100.0,
           256.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_p1_min",
             "maxclass": "newobj",
             "text": "p watch_p1_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
              100.39999999999999,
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
               427.0,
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
                  54.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p1_min"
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
                  136.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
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
                  136.0,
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
                  68.4,
                  22.0
                 ],
                 "text": "- 0.0503"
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
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
             "id": "p_watch_p1_max",
             "maxclass": "newobj",
             "text": "p watch_p1_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              134.0,
              72.0,
              100.39999999999999,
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
               427.0,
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
                  54.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p1_max"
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
                  136.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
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
                  136.0,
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
                  68.4,
                  22.0
                 ],
                 "text": "- 0.0503"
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
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
              134.0,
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
              134.0,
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
              "p_watch_p1_min",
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
              "p_watch_p1_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_p1_min",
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
              "p_watch_p1_max",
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
         "id": "p_partial_2",
         "maxclass": "newobj",
         "text": "p partial_2",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          839.7,
          348.0,
          80.6,
          22.0
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {},
          "classnamespace": "box",
          "rect": [
           100.0,
           100.0,
           256.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_p2_min",
             "maxclass": "newobj",
             "text": "p watch_p2_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
              100.39999999999999,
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
               427.0,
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
                  54.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p2_min"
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
                  136.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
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
                  136.0,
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
                  149.6,
                  22.0
                 ],
                 "text": "- 0.025209717851451794"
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
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
             "id": "p_watch_p2_max",
             "maxclass": "newobj",
             "text": "p watch_p2_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              134.0,
              72.0,
              100.39999999999999,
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
               427.0,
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
                  54.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p2_max"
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
                  136.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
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
                  136.0,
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
                  149.6,
                  22.0
                 ],
                 "text": "- 0.025209717851451794"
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
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
              134.0,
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
              134.0,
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
              "p_watch_p2_min",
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
              "p_watch_p2_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_p2_min",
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
              "p_watch_p2_max",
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
         "id": "p_partial_3",
         "maxclass": "newobj",
         "text": "p partial_3",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          738.0,
          348.0,
          80.6,
          22.0
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {},
          "classnamespace": "box",
          "rect": [
           100.0,
           100.0,
           256.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_p3_min",
             "maxclass": "newobj",
             "text": "p watch_p3_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
              100.39999999999999,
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
               427.0,
               386.0
              ],
              "boxes": [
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
                  54.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p3_min"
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
                 "id": "zr4_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
                }
               },
               {
                "box": {
                 "id": "zv4_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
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
                  20.0,
                  204.0,
                  149.6,
                  22.0
                 ],
                 "text": "- 0.012634788750493188"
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
                 "id": "c4_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  "zr4_0",
                  0
                 ],
                 "destination": [
                  "zv4_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv4_0",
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
                  "in",
                  0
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
                  "c4_2",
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
             "id": "p_watch_p3_max",
             "maxclass": "newobj",
             "text": "p watch_p3_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              134.0,
              72.0,
              100.39999999999999,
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
               427.0,
               386.0
              ],
              "boxes": [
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
                  54.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p3_max"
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
                 "id": "zr5_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
                }
               },
               {
                "box": {
                 "id": "zv5_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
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
                  20.0,
                  204.0,
                  149.6,
                  22.0
                 ],
                 "text": "- 0.012634788750493188"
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
                 "id": "c5_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  "zr5_0",
                  0
                 ],
                 "destination": [
                  "zv5_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv5_0",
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
                  "in",
                  0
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
                  "c5_2",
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
              134.0,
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
              134.0,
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
              "p_watch_p3_min",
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
              "p_watch_p3_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_p3_min",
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
              "p_watch_p3_max",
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
         "id": "p_partial_4",
         "maxclass": "newobj",
         "text": "p partial_4",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          642.0,
          348.0,
          80.6,
          22.0
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {},
          "classnamespace": "box",
          "rect": [
           100.0,
           100.0,
           256.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_p4_min",
             "maxclass": "newobj",
             "text": "p watch_p4_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
              100.39999999999999,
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
               427.0,
               386.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "r6_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  54.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p4_min"
                }
               },
               {
                "box": {
                 "id": "h6_0",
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
                 "id": "zr6_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
                }
               },
               {
                "box": {
                 "id": "zv6_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
                }
               },
               {
                "box": {
                 "id": "c6_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  204.0,
                  149.6,
                  22.0
                 ],
                 "text": "- 0.006332394821324661"
                }
               },
               {
                "box": {
                 "id": "c6_1",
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
                 "id": "c6_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  "r6_0",
                  0
                 ],
                 "destination": [
                  "h6_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zr6_0",
                  0
                 ],
                 "destination": [
                  "zv6_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv6_0",
                  0
                 ],
                 "destination": [
                  "h6_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "h6_0",
                  0
                 ],
                 "destination": [
                  "c6_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c6_0",
                  0
                 ],
                 "destination": [
                  "c6_1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c6_1",
                  0
                 ],
                 "destination": [
                  "c6_2",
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
                  "h6_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c6_2",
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
             "id": "p_watch_p4_max",
             "maxclass": "newobj",
             "text": "p watch_p4_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              134.0,
              72.0,
              100.39999999999999,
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
               427.0,
               386.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "r7_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  54.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p4_max"
                }
               },
               {
                "box": {
                 "id": "h7_0",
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
                 "id": "zr7_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
                }
               },
               {
                "box": {
                 "id": "zv7_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
                }
               },
               {
                "box": {
                 "id": "c7_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  204.0,
                  149.6,
                  22.0
                 ],
                 "text": "- 0.006332394821324661"
                }
               },
               {
                "box": {
                 "id": "c7_1",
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
                 "id": "c7_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  "r7_0",
                  0
                 ],
                 "destination": [
                  "h7_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zr7_0",
                  0
                 ],
                 "destination": [
                  "zv7_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv7_0",
                  0
                 ],
                 "destination": [
                  "h7_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "h7_0",
                  0
                 ],
                 "destination": [
                  "c7_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c7_0",
                  0
                 ],
                 "destination": [
                  "c7_1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c7_1",
                  0
                 ],
                 "destination": [
                  "c7_2",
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
                  "h7_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c7_2",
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
              134.0,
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
              134.0,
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
              "p_watch_p4_min",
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
              "p_watch_p4_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_p4_min",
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
              "p_watch_p4_max",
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
         "id": "p_partial_5",
         "maxclass": "newobj",
         "text": "p partial_5",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          546.0,
          348.0,
          80.6,
          22.0
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {},
          "classnamespace": "box",
          "rect": [
           100.0,
           100.0,
           256.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_p5_min",
             "maxclass": "newobj",
             "text": "p watch_p5_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
              100.39999999999999,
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
               427.0,
               386.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "r8_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  54.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p5_min"
                }
               },
               {
                "box": {
                 "id": "h8_0",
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
                 "id": "zr8_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
                }
               },
               {
                "box": {
                 "id": "zv8_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
                }
               },
               {
                "box": {
                 "id": "c8_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  204.0,
                  155.4,
                  22.0
                 ],
                 "text": "- 0.0031737154427353724"
                }
               },
               {
                "box": {
                 "id": "c8_1",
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
                 "id": "c8_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  "r8_0",
                  0
                 ],
                 "destination": [
                  "h8_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zr8_0",
                  0
                 ],
                 "destination": [
                  "zv8_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv8_0",
                  0
                 ],
                 "destination": [
                  "h8_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "h8_0",
                  0
                 ],
                 "destination": [
                  "c8_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c8_0",
                  0
                 ],
                 "destination": [
                  "c8_1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c8_1",
                  0
                 ],
                 "destination": [
                  "c8_2",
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
                  "h8_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c8_2",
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
             "id": "p_watch_p5_max",
             "maxclass": "newobj",
             "text": "p watch_p5_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              134.0,
              72.0,
              100.39999999999999,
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
               427.0,
               386.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "r9_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  54.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p5_max"
                }
               },
               {
                "box": {
                 "id": "h9_0",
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
                 "id": "zr9_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
                }
               },
               {
                "box": {
                 "id": "zv9_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
                }
               },
               {
                "box": {
                 "id": "c9_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  204.0,
                  155.4,
                  22.0
                 ],
                 "text": "- 0.0031737154427353724"
                }
               },
               {
                "box": {
                 "id": "c9_1",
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
                 "id": "c9_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  "r9_0",
                  0
                 ],
                 "destination": [
                  "h9_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zr9_0",
                  0
                 ],
                 "destination": [
                  "zv9_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv9_0",
                  0
                 ],
                 "destination": [
                  "h9_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "h9_0",
                  0
                 ],
                 "destination": [
                  "c9_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c9_0",
                  0
                 ],
                 "destination": [
                  "c9_1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c9_1",
                  0
                 ],
                 "destination": [
                  "c9_2",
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
                  "h9_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c9_2",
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
              134.0,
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
              134.0,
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
              "p_watch_p5_min",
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
              "p_watch_p5_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_p5_min",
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
              "p_watch_p5_max",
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
         "id": "p_partial_6",
         "maxclass": "newobj",
         "text": "p partial_6",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          450.0,
          348.0,
          80.6,
          22.0
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {},
          "classnamespace": "box",
          "rect": [
           100.0,
           100.0,
           256.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_p6_min",
             "maxclass": "newobj",
             "text": "p watch_p6_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
              100.39999999999999,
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
               427.0,
               386.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "r10_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  54.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p6_min"
                }
               },
               {
                "box": {
                 "id": "h10_0",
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
                 "id": "zr10_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
                }
               },
               {
                "box": {
                 "id": "zv10_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
                }
               },
               {
                "box": {
                 "id": "c10_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  204.0,
                  155.4,
                  22.0
                 ],
                 "text": "- 0.0015906256630646945"
                }
               },
               {
                "box": {
                 "id": "c10_1",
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
                 "id": "c10_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  "r10_0",
                  0
                 ],
                 "destination": [
                  "h10_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zr10_0",
                  0
                 ],
                 "destination": [
                  "zv10_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv10_0",
                  0
                 ],
                 "destination": [
                  "h10_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "h10_0",
                  0
                 ],
                 "destination": [
                  "c10_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c10_0",
                  0
                 ],
                 "destination": [
                  "c10_1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c10_1",
                  0
                 ],
                 "destination": [
                  "c10_2",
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
                  "h10_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c10_2",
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
             "id": "p_watch_p6_max",
             "maxclass": "newobj",
             "text": "p watch_p6_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              134.0,
              72.0,
              100.39999999999999,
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
               427.0,
               386.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "r11_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  54.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p6_max"
                }
               },
               {
                "box": {
                 "id": "h11_0",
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
                 "id": "zr11_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
                }
               },
               {
                "box": {
                 "id": "zv11_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
                }
               },
               {
                "box": {
                 "id": "c11_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  204.0,
                  155.4,
                  22.0
                 ],
                 "text": "- 0.0015906256630646945"
                }
               },
               {
                "box": {
                 "id": "c11_1",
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
                 "id": "c11_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  "r11_0",
                  0
                 ],
                 "destination": [
                  "h11_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zr11_0",
                  0
                 ],
                 "destination": [
                  "zv11_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv11_0",
                  0
                 ],
                 "destination": [
                  "h11_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "h11_0",
                  0
                 ],
                 "destination": [
                  "c11_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c11_0",
                  0
                 ],
                 "destination": [
                  "c11_1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c11_1",
                  0
                 ],
                 "destination": [
                  "c11_2",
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
                  "h11_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c11_2",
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
              134.0,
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
              134.0,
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
              "p_watch_p6_min",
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
              "p_watch_p6_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_p6_min",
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
              "p_watch_p6_max",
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
         "id": "p_partial_7",
         "maxclass": "newobj",
         "text": "p partial_7",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          354.0,
          348.0,
          80.6,
          22.0
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {},
          "classnamespace": "box",
          "rect": [
           100.0,
           100.0,
           256.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_p7_min",
             "maxclass": "newobj",
             "text": "p watch_p7_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
              100.39999999999999,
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
               427.0,
               386.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "r12_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  54.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p7_min"
                }
               },
               {
                "box": {
                 "id": "h12_0",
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
                 "id": "zr12_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
                }
               },
               {
                "box": {
                 "id": "zv12_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
                }
               },
               {
                "box": {
                 "id": "c12_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  204.0,
                  155.4,
                  22.0
                 ],
                 "text": "- 0.0007972012758079401"
                }
               },
               {
                "box": {
                 "id": "c12_1",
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
                 "id": "c12_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  "r12_0",
                  0
                 ],
                 "destination": [
                  "h12_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zr12_0",
                  0
                 ],
                 "destination": [
                  "zv12_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv12_0",
                  0
                 ],
                 "destination": [
                  "h12_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "h12_0",
                  0
                 ],
                 "destination": [
                  "c12_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c12_0",
                  0
                 ],
                 "destination": [
                  "c12_1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c12_1",
                  0
                 ],
                 "destination": [
                  "c12_2",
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
                  "h12_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c12_2",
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
             "id": "p_watch_p7_max",
             "maxclass": "newobj",
             "text": "p watch_p7_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              134.0,
              72.0,
              100.39999999999999,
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
               427.0,
               386.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "r13_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  54.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p7_max"
                }
               },
               {
                "box": {
                 "id": "h13_0",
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
                 "id": "zr13_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
                }
               },
               {
                "box": {
                 "id": "zv13_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
                }
               },
               {
                "box": {
                 "id": "c13_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  204.0,
                  155.4,
                  22.0
                 ],
                 "text": "- 0.0007972012758079401"
                }
               },
               {
                "box": {
                 "id": "c13_1",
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
                 "id": "c13_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  "r13_0",
                  0
                 ],
                 "destination": [
                  "h13_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zr13_0",
                  0
                 ],
                 "destination": [
                  "zv13_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv13_0",
                  0
                 ],
                 "destination": [
                  "h13_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "h13_0",
                  0
                 ],
                 "destination": [
                  "c13_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c13_0",
                  0
                 ],
                 "destination": [
                  "c13_1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c13_1",
                  0
                 ],
                 "destination": [
                  "c13_2",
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
                  "h13_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c13_2",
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
              134.0,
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
              134.0,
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
              "p_watch_p7_min",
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
              "p_watch_p7_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_p7_min",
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
              "p_watch_p7_max",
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
         "id": "p_partial_8",
         "maxclass": "newobj",
         "text": "p partial_8",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          258.0,
          348.0,
          80.6,
          22.0
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {},
          "classnamespace": "box",
          "rect": [
           100.0,
           100.0,
           256.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_p8_min",
             "maxclass": "newobj",
             "text": "p watch_p8_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
              100.39999999999999,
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
               427.0,
               386.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "r14_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  54.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p8_min"
                }
               },
               {
                "box": {
                 "id": "h14_0",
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
                 "id": "zr14_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
                }
               },
               {
                "box": {
                 "id": "zv14_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
                }
               },
               {
                "box": {
                 "id": "c14_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  204.0,
                  155.4,
                  22.0
                 ],
                 "text": "- 0.0003995471020663135"
                }
               },
               {
                "box": {
                 "id": "c14_1",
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
                 "id": "c14_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  "r14_0",
                  0
                 ],
                 "destination": [
                  "h14_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zr14_0",
                  0
                 ],
                 "destination": [
                  "zv14_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv14_0",
                  0
                 ],
                 "destination": [
                  "h14_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "h14_0",
                  0
                 ],
                 "destination": [
                  "c14_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c14_0",
                  0
                 ],
                 "destination": [
                  "c14_1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c14_1",
                  0
                 ],
                 "destination": [
                  "c14_2",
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
                  "h14_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c14_2",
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
             "id": "p_watch_p8_max",
             "maxclass": "newobj",
             "text": "p watch_p8_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              134.0,
              72.0,
              100.39999999999999,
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
               427.0,
               386.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "r15_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  54.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p8_max"
                }
               },
               {
                "box": {
                 "id": "h15_0",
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
                 "id": "zr15_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
                }
               },
               {
                "box": {
                 "id": "zv15_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
                }
               },
               {
                "box": {
                 "id": "c15_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  204.0,
                  155.4,
                  22.0
                 ],
                 "text": "- 0.0003995471020663135"
                }
               },
               {
                "box": {
                 "id": "c15_1",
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
                 "id": "c15_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  "r15_0",
                  0
                 ],
                 "destination": [
                  "h15_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zr15_0",
                  0
                 ],
                 "destination": [
                  "zv15_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv15_0",
                  0
                 ],
                 "destination": [
                  "h15_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "h15_0",
                  0
                 ],
                 "destination": [
                  "c15_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c15_0",
                  0
                 ],
                 "destination": [
                  "c15_1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c15_1",
                  0
                 ],
                 "destination": [
                  "c15_2",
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
                  "h15_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c15_2",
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
              134.0,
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
              134.0,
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
              "p_watch_p8_min",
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
              "p_watch_p8_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_p8_min",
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
              "p_watch_p8_max",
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
         "id": "p_partial_9",
         "maxclass": "newobj",
         "text": "p partial_9",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          162.0,
          348.0,
          80.6,
          22.0
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {},
          "classnamespace": "box",
          "rect": [
           100.0,
           100.0,
           256.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_p9_min",
             "maxclass": "newobj",
             "text": "p watch_p9_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
              100.39999999999999,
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
               427.0,
               386.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "r16_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  54.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p9_min"
                }
               },
               {
                "box": {
                 "id": "h16_0",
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
                 "id": "zr16_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
                }
               },
               {
                "box": {
                 "id": "zv16_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
                }
               },
               {
                "box": {
                 "id": "c16_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  204.0,
                  161.2,
                  22.0
                 ],
                 "text": "- 0.00020024790678840914"
                }
               },
               {
                "box": {
                 "id": "c16_1",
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
                 "id": "c16_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  "r16_0",
                  0
                 ],
                 "destination": [
                  "h16_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zr16_0",
                  0
                 ],
                 "destination": [
                  "zv16_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv16_0",
                  0
                 ],
                 "destination": [
                  "h16_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "h16_0",
                  0
                 ],
                 "destination": [
                  "c16_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c16_0",
                  0
                 ],
                 "destination": [
                  "c16_1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c16_1",
                  0
                 ],
                 "destination": [
                  "c16_2",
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
                  "h16_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c16_2",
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
             "id": "p_watch_p9_max",
             "maxclass": "newobj",
             "text": "p watch_p9_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              134.0,
              72.0,
              100.39999999999999,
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
               427.0,
               386.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "r17_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  54.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p9_max"
                }
               },
               {
                "box": {
                 "id": "h17_0",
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
                 "id": "zr17_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
                }
               },
               {
                "box": {
                 "id": "zv17_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  136.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
                }
               },
               {
                "box": {
                 "id": "c17_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  204.0,
                  161.2,
                  22.0
                 ],
                 "text": "- 0.00020024790678840914"
                }
               },
               {
                "box": {
                 "id": "c17_1",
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
                 "id": "c17_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  "r17_0",
                  0
                 ],
                 "destination": [
                  "h17_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zr17_0",
                  0
                 ],
                 "destination": [
                  "zv17_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv17_0",
                  0
                 ],
                 "destination": [
                  "h17_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "h17_0",
                  0
                 ],
                 "destination": [
                  "c17_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c17_0",
                  0
                 ],
                 "destination": [
                  "c17_1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c17_1",
                  0
                 ],
                 "destination": [
                  "c17_2",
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
                  "h17_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c17_2",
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
              134.0,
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
              134.0,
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
              "p_watch_p9_min",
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
              "p_watch_p9_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_p9_min",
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
              "p_watch_p9_max",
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
         "id": "p_partial_10",
         "maxclass": "newobj",
         "text": "p partial_10",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          60.0,
          348.0,
          87.19999999999999,
          22.0
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {},
          "classnamespace": "box",
          "rect": [
           100.0,
           100.0,
           269.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_p10_min",
             "maxclass": "newobj",
             "text": "p watch_p10_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
              107.0,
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
               431.0,
               386.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "r18_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  52.0,
                  116.0,
                  74.2,
                  22.0
                 ],
                 "text": "r p10_min"
                }
               },
               {
                "box": {
                 "id": "h18_0",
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
                 "id": "zr18_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  140.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
                }
               },
               {
                "box": {
                 "id": "zv18_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  140.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
                }
               },
               {
                "box": {
                 "id": "c18_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  204.0,
                  155.4,
                  22.0
                 ],
                 "text": "- 0.0001003616944429346"
                }
               },
               {
                "box": {
                 "id": "c18_1",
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
                 "id": "c18_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  "r18_0",
                  0
                 ],
                 "destination": [
                  "h18_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zr18_0",
                  0
                 ],
                 "destination": [
                  "zv18_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv18_0",
                  0
                 ],
                 "destination": [
                  "h18_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "h18_0",
                  0
                 ],
                 "destination": [
                  "c18_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c18_0",
                  0
                 ],
                 "destination": [
                  "c18_1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c18_1",
                  0
                 ],
                 "destination": [
                  "c18_2",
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
                  "h18_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c18_2",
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
             "id": "p_watch_p10_max",
             "maxclass": "newobj",
             "text": "p watch_p10_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              140.0,
              72.0,
              107.0,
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
               431.0,
               386.0
              ],
              "boxes": [
               {
                "box": {
                 "id": "r19_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  52.0,
                  116.0,
                  74.2,
                  22.0
                 ],
                 "text": "r p10_max"
                }
               },
               {
                "box": {
                 "id": "h19_0",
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
                 "id": "zr19_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  140.0,
                  72.0,
                  271.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_default_partials_begin"
                }
               },
               {
                "box": {
                 "id": "zv19_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  140.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
                }
               },
               {
                "box": {
                 "id": "c19_0",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  204.0,
                  155.4,
                  22.0
                 ],
                 "text": "- 0.0001003616944429346"
                }
               },
               {
                "box": {
                 "id": "c19_1",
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
                 "id": "c19_2",
                 "maxclass": "newobj",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  20.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  "r19_0",
                  0
                 ],
                 "destination": [
                  "h19_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zr19_0",
                  0
                 ],
                 "destination": [
                  "zv19_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv19_0",
                  0
                 ],
                 "destination": [
                  "h19_0",
                  1
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "h19_0",
                  0
                 ],
                 "destination": [
                  "c19_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c19_0",
                  0
                 ],
                 "destination": [
                  "c19_1",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c19_1",
                  0
                 ],
                 "destination": [
                  "c19_2",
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
                  "h19_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "c19_2",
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
              140.0,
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
              140.0,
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
              "p_watch_p10_min",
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
              "p_watch_p10_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_p10_min",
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
              "p_watch_p10_max",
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
          0
         ],
         "destination": [
          "done",
          0
         ],
         "midpoints": [
          46.0,
          380.0,
          294.0,
          380.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t2",
          20
         ],
         "destination": [
          "p_partial_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t2",
          19
         ],
         "destination": [
          "p_partial_1",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_1",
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
          "p_partial_1",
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
          "t2",
          18
         ],
         "destination": [
          "p_partial_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t2",
          17
         ],
         "destination": [
          "p_partial_2",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_2",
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
          "p_partial_2",
          1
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
          "t2",
          16
         ],
         "destination": [
          "p_partial_3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t2",
          15
         ],
         "destination": [
          "p_partial_3",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_3",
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
          "p_partial_3",
          1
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
          "t2",
          14
         ],
         "destination": [
          "p_partial_4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t2",
          13
         ],
         "destination": [
          "p_partial_4",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_4",
          0
         ],
         "destination": [
          "out6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_4",
          1
         ],
         "destination": [
          "out7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t2",
          12
         ],
         "destination": [
          "p_partial_5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t2",
          11
         ],
         "destination": [
          "p_partial_5",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_5",
          0
         ],
         "destination": [
          "out8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_5",
          1
         ],
         "destination": [
          "out9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t2",
          10
         ],
         "destination": [
          "p_partial_6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t2",
          9
         ],
         "destination": [
          "p_partial_6",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_6",
          0
         ],
         "destination": [
          "out10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_6",
          1
         ],
         "destination": [
          "out11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t2",
          8
         ],
         "destination": [
          "p_partial_7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t2",
          7
         ],
         "destination": [
          "p_partial_7",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_7",
          0
         ],
         "destination": [
          "out12",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_7",
          1
         ],
         "destination": [
          "out13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t2",
          6
         ],
         "destination": [
          "p_partial_8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t2",
          5
         ],
         "destination": [
          "p_partial_8",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_8",
          0
         ],
         "destination": [
          "out14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_8",
          1
         ],
         "destination": [
          "out15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t2",
          4
         ],
         "destination": [
          "p_partial_9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t2",
          3
         ],
         "destination": [
          "p_partial_9",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_9",
          0
         ],
         "destination": [
          "out16",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_9",
          1
         ],
         "destination": [
          "out17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t2",
          2
         ],
         "destination": [
          "p_partial_10",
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
          "p_partial_10",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_10",
          0
         ],
         "destination": [
          "out18",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_10",
          1
         ],
         "destination": [
          "out19",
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
      44.8,
      2045.0,
      385.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_1_at_110_hz_min",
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
      59.5,
      1950.0,
      388.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_1_at_110_hz_max",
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
      74.2,
      1855.0,
      385.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_2_at_220_hz_min",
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
      89.0,
      1760.0,
      388.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_2_at_220_hz_max",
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
      103.8,
      1665.0,
      385.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_3_at_330_hz_min",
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
      118.5,
      1570.0,
      388.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_3_at_330_hz_max",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a6",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      133.2,
      1475.0,
      385.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_4_at_440_hz_min",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a7",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      148.0,
      1380.0,
      388.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_4_at_440_hz_max",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a8",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      162.8,
      1285.0,
      385.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_5_at_550_hz_min",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a9",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      177.5,
      1190.0,
      388.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_5_at_550_hz_max",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a10",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      192.2,
      1095.0,
      385.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_6_at_660_hz_min",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a11",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      207.0,
      1000.0,
      388.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_6_at_660_hz_max",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a12",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      221.8,
      905.0,
      385.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_7_at_770_hz_min",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a13",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      236.5,
      810.0,
      388.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_7_at_770_hz_max",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a14",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      251.2,
      715.0,
      385.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_8_at_880_hz_min",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a15",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      266.0,
      620.0,
      388.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_8_at_880_hz_max",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a16",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      280.8,
      525.0,
      385.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_9_at_990_hz_min",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a17",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      295.5,
      430.0,
      388.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_9_at_990_hz_max",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a18",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      310.2,
      335.0,
      398.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_10_at_1100_hz_min",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2_a19",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      325.0,
      240.0,
      401.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_10_at_1100_hz_max",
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
      2104.0,
      118.0,
      22.0
     ],
     "text": "p fundamental_220",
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
       1080.0,
       474.0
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
          424.0,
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
          690.0,
          424.0,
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
          751.6,
          424.0,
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
          466.0,
          424.0,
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
          527.6,
          424.0,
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
          243.0,
          424.0,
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
          304.6,
          424.0,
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
          792.0,
          22.0
         ],
         "text": "t b 220. b"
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
          794.0,
          116.0,
          265.6,
          22.0
         ],
         "text": "s 10harmonics~_basic_fundamental_220_begin"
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
          406.5,
          116.0,
          68.4,
          22.0
         ],
         "text": "s s_freq"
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
         "text": "delay 1500"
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
          660.0,
          116.0,
          126.4,
          20.0
         ],
         "text": "the filters settle"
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
          262.0,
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
          20.0,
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
          174.0,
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
          20.0,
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
          250.0,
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
         "id": "w2_why",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          104.0,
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
          20.0,
          336.0,
          688.0,
          22.0
         ],
         "text": "t b b b b b b b"
        }
       },
       {
        "box": {
         "id": "p_partial_1",
         "maxclass": "newobj",
         "text": "p partial_1",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          690.0,
          380.0,
          80.6,
          22.0
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {},
          "classnamespace": "box",
          "rect": [
           100.0,
           100.0,
           256.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_p1_min",
             "maxclass": "newobj",
             "text": "p watch_p1_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
              100.39999999999999,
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
               474.0,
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
                  104.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p1_min"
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
                  71.0,
                  160.0,
                  136.0,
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
                  188.0,
                  72.0,
                  265.6,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_fundamental_220_begin"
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
                  188.0,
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
                  71.0,
                  204.0,
                  51.0,
                  22.0
                 ],
                 "text": "- 0.0"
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
                  71.0,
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
                  71.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  71.0,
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
                  71.0,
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
             "id": "p_watch_p1_max",
             "maxclass": "newobj",
             "text": "p watch_p1_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              134.0,
              72.0,
              100.39999999999999,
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
               474.0,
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
                  104.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p1_max"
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
                  71.0,
                  160.0,
                  136.0,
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
                  188.0,
                  72.0,
                  265.6,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_fundamental_220_begin"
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
                  188.0,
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
                  71.0,
                  204.0,
                  51.0,
                  22.0
                 ],
                 "text": "- 0.0"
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
                  71.0,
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
                  71.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  71.0,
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
                  71.0,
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
              134.0,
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
              134.0,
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
              "p_watch_p1_min",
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
              "p_watch_p1_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_p1_min",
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
              "p_watch_p1_max",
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
         "id": "p_partial_2",
         "maxclass": "newobj",
         "text": "p partial_2",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          466.0,
          380.0,
          80.6,
          22.0
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {},
          "classnamespace": "box",
          "rect": [
           100.0,
           100.0,
           256.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_p2_min",
             "maxclass": "newobj",
             "text": "p watch_p2_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
              100.39999999999999,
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
               474.0,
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
                  104.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p2_min"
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
                  71.0,
                  160.0,
                  136.0,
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
                  188.0,
                  72.0,
                  265.6,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_fundamental_220_begin"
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
                  188.0,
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
                  71.0,
                  204.0,
                  68.4,
                  22.0
                 ],
                 "text": "- 0.0503"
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
                  71.0,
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
                  71.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  71.0,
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
                  71.0,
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
             "id": "p_watch_p2_max",
             "maxclass": "newobj",
             "text": "p watch_p2_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              134.0,
              72.0,
              100.39999999999999,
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
               474.0,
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
                  104.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p2_max"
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
                  71.0,
                  160.0,
                  136.0,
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
                  188.0,
                  72.0,
                  265.6,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_fundamental_220_begin"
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
                  188.0,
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
                  71.0,
                  204.0,
                  68.4,
                  22.0
                 ],
                 "text": "- 0.0503"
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
                  71.0,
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
                  71.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  71.0,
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
                  71.0,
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
              134.0,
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
              134.0,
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
              "p_watch_p2_min",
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
              "p_watch_p2_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_p2_min",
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
              "p_watch_p2_max",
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
         "id": "p_partial_4",
         "maxclass": "newobj",
         "text": "p partial_4",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          243.0,
          380.0,
          80.6,
          22.0
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {},
          "classnamespace": "box",
          "rect": [
           100.0,
           100.0,
           256.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_p4_min",
             "maxclass": "newobj",
             "text": "p watch_p4_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
              100.39999999999999,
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
               474.0,
               386.0
              ],
              "boxes": [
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
                  104.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p4_min"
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
                  71.0,
                  160.0,
                  136.0,
                  22.0
                 ],
                 "text": "float -999."
                }
               },
               {
                "box": {
                 "id": "zr4_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  188.0,
                  72.0,
                  265.6,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_fundamental_220_begin"
                }
               },
               {
                "box": {
                 "id": "zv4_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  188.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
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
                  71.0,
                  204.0,
                  149.6,
                  22.0
                 ],
                 "text": "- 0.025209717851451794"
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
                  71.0,
                  248.0,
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
                  71.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  71.0,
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
                  71.0,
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
                  "zr4_0",
                  0
                 ],
                 "destination": [
                  "zv4_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv4_0",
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
                  "in",
                  0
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
                  "c4_2",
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
             "id": "p_watch_p4_max",
             "maxclass": "newobj",
             "text": "p watch_p4_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              134.0,
              72.0,
              100.39999999999999,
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
               474.0,
               386.0
              ],
              "boxes": [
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
                  104.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p4_max"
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
                  71.0,
                  160.0,
                  136.0,
                  22.0
                 ],
                 "text": "float -999."
                }
               },
               {
                "box": {
                 "id": "zr5_0",
                 "maxclass": "newobj",
                 "numinlets": 0,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  188.0,
                  72.0,
                  265.6,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_fundamental_220_begin"
                }
               },
               {
                "box": {
                 "id": "zv5_0",
                 "maxclass": "message",
                 "numinlets": 2,
                 "numoutlets": 1,
                 "outlettype": [
                  ""
                 ],
                 "patching_rect": [
                  188.0,
                  116.0,
                  51.0,
                  22.0
                 ],
                 "text": "-999."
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
                  71.0,
                  204.0,
                  149.6,
                  22.0
                 ],
                 "text": "- 0.025209717851451794"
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
                  71.0,
                  248.0,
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
                  71.0,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  71.0,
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
                  71.0,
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
                  "zr5_0",
                  0
                 ],
                 "destination": [
                  "zv5_0",
                  0
                 ]
                }
               },
               {
                "patchline": {
                 "source": [
                  "zv5_0",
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
                  "in",
                  0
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
                  "c5_2",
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
              134.0,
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
              134.0,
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
              "p_watch_p4_min",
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
              "p_watch_p4_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_p4_min",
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
              "p_watch_p4_max",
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
          6
         ],
         "destination": [
          "p_partial_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t3",
          5
         ],
         "destination": [
          "p_partial_1",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_1",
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
          "p_partial_1",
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
          4
         ],
         "destination": [
          "p_partial_2",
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
          "p_partial_2",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_2",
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
          "p_partial_2",
          1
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
          "t3",
          2
         ],
         "destination": [
          "p_partial_4",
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
          "p_partial_4",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_4",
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
          "p_partial_4",
          1
         ],
         "destination": [
          "out5",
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
      46.5,
      2667.0,
      375.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/nothing_at_110_hz_min",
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
      63.0,
      2572.0,
      378.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/nothing_at_110_hz_max",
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
      79.5,
      2477.0,
      403.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/first_partial_at_220_hz_min",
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
      96.0,
      2382.0,
      406.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/first_partial_at_220_hz_max",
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
      112.5,
      2287.0,
      418.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/second_partial_at_440_hz_min",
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
      129.0,
      2192.0,
      421.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/second_partial_at_440_hz_max",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step4",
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
      2726.0,
      120.8,
      22.0
     ],
     "text": "p gain_of_a_partial",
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
       1059.0,
       474.0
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
          424.0,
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
          116.0,
          424.0,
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
          160.0,
          424.0,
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
          760.0,
          22.0
         ],
         "text": "t b -20. b"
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
          762.0,
          116.0,
          277.2,
          22.0
         ],
         "text": "s 10harmonics~_basic_gain_of_a_partial_begin"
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
          660.0,
          116.0,
          56.8,
          22.0
         ],
         "text": "s s_g1"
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
          595,
          22.0
         ],
         "text": "test.settle a p2_min 0.00503 0.004 p2_max 0.00503 0.004 unused 0 1000000 unused 0 1000000"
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
          262.0,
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
          20.0,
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
          174.0,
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
          20.0,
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
          250.0,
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
         "id": "w2_why",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          104.0,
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
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          336.0,
          196.0,
          22.0
         ],
         "text": "t b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_p2_min",
         "maxclass": "newobj",
         "text": "p watch_p2_min",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          196.0,
          380.0,
          100.39999999999999,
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
           437.0,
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
              58.0,
              116.0,
              68.4,
              22.0
             ],
             "text": "r p2_min"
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
              89.6,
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
              140.0,
              72.0,
              277.2,
              22.0
             ],
             "text": "r 10harmonics~_basic_gain_of_a_partial_begin"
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
              140.0,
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
              74.2,
              22.0
             ],
             "text": "- 0.00503"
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
              62.6,
              22.0
             ],
             "text": "< 0.004"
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
         "id": "p_watch_p2_max",
         "maxclass": "newobj",
         "text": "p watch_p2_max",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          80.0,
          380.0,
          100.39999999999999,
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
           437.0,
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
              58.0,
              116.0,
              68.4,
              22.0
             ],
             "text": "r p2_max"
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
              89.6,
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
              140.0,
              72.0,
              277.2,
              22.0
             ],
             "text": "r 10harmonics~_basic_gain_of_a_partial_begin"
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
              140.0,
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
              74.2,
              22.0
             ],
             "text": "- 0.00503"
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
              62.6,
              22.0
             ],
             "text": "< 0.004"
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
          2
         ],
         "destination": [
          "p_watch_p2_min",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_p2_min",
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
          "t3",
          1
         ],
         "destination": [
          "p_watch_p2_max",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_p2_max",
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
     "id": "step4_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      80.9,
      2909.0,
      397.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_1_down_20_db_min",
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
      131.8,
      2814.0,
      400.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/partial_1_down_20_db_max",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step5",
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
      2968.0,
      90.0,
      22.0
     ],
     "text": "p factor",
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
       1105.0,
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
          44.0,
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
          44.0,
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
          420.0,
          600.0,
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
          481.6,
          600.0,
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
          232.5,
          600.0,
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
          294.1,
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
          44.0,
          72.0,
          848.0,
          22.0
         ],
         "text": "t b 2. 3. 0. 110. b"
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
          872.0,
          116.0,
          213.4,
          22.0
         ],
         "text": "s 10harmonics~_basic_factor_begin"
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
          788.0,
          116.0,
          68.4,
          22.0
         ],
         "text": "s s_freq"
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
          716.0,
          116.0,
          56.8,
          22.0
         ],
         "text": "s s_g1"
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
          375.6,
          116.0,
          56.8,
          22.0
         ],
         "text": "s s_f2"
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
          209.8,
          116.0,
          56.8,
          22.0
         ],
         "text": "s s_f3"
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
          44.0,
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
          510.0,
          116.0,
          126.4,
          20.0
         ],
         "text": "the factors arrive"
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
          44.0,
          160.0,
          101.2,
          22.0
         ],
         "text": "t b 111."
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
          474.0,
          204.0,
          68.4,
          22.0
         ],
         "text": "s s_freq"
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
          44.0,
          204.0,
          74.2,
          22.0
         ],
         "text": "deferlow"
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
          426.0,
          204.0,
          40.0,
          20.0
         ],
         "text": "set"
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
          44.0,
          248.0,
          107.0,
          22.0
         ],
         "text": "t b 110."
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
          132.0,
          292.0,
          68.4,
          22.0
         ],
         "text": "s s_freq"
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
          44.0,
          292.0,
          80.0,
          22.0
         ],
         "text": "delay 1500"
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
          320.0,
          292.0,
          126.4,
          20.0
         ],
         "text": "the filters settle"
        }
       },
       {
        "box": {
         "id": "t3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          44.0,
          336.0,
          95.4,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s3_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          120.4,
          380.0,
          74.2,
          22.0
         ],
         "text": "s a_reset"
        }
       },
       {
        "box": {
         "id": "w3",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          44.0,
          380.0,
          68.4,
          22.0
         ],
         "text": "delay 80"
        }
       },
       {
        "box": {
         "id": "w3_why",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          284.0,
          380.0,
          80.0,
          20.0
         ],
         "text": "audio runs"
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
          44.0,
          424.0,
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
          324.0,
          468.0,
          68.4,
          22.0
         ],
         "text": "s a_snap"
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
          44.0,
          468.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w4_why",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          178.0,
          468.0,
          138.0,
          20.0
         ],
         "text": "the snapshots arrive"
        }
       },
       {
        "box": {
         "id": "t5",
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
          44.0,
          512.0,
          396.0,
          22.0
         ],
         "text": "t b b b b b"
        }
       },
       {
        "box": {
         "id": "p_partial_3",
         "maxclass": "newobj",
         "text": "p partial_3",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          420.0,
          556.0,
          80.6,
          22.0
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {},
          "classnamespace": "box",
          "rect": [
           100.0,
           100.0,
           256.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_p3_min",
             "maxclass": "newobj",
             "text": "p watch_p3_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
              100.39999999999999,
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
               397.0,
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
                  82.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p3_min"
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
                  70.2,
                  160.0,
                  112.8,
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
                  164.0,
                  72.0,
                  213.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_factor_begin"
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
                  164.0,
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
                  70.2,
                  204.0,
                  149.6,
                  22.0
                 ],
                 "text": "- 0.025209717851451794"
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
                  70.2,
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
                  70.2,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  70.2,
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
                  70.2,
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
             "id": "p_watch_p3_max",
             "maxclass": "newobj",
             "text": "p watch_p3_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              134.0,
              72.0,
              100.39999999999999,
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
               397.0,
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
                  82.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p3_max"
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
                  70.2,
                  160.0,
                  112.8,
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
                  164.0,
                  72.0,
                  213.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_factor_begin"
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
                  164.0,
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
                  70.2,
                  204.0,
                  149.6,
                  22.0
                 ],
                 "text": "- 0.025209717851451794"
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
                  70.2,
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
                  70.2,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  70.2,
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
                  70.2,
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
              134.0,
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
              134.0,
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
              "p_watch_p3_min",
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
              "p_watch_p3_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_p3_min",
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
              "p_watch_p3_max",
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
         "id": "p_partial_2",
         "maxclass": "newobj",
         "text": "p partial_2",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          232.5,
          556.0,
          80.6,
          22.0
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {},
          "classnamespace": "box",
          "rect": [
           100.0,
           100.0,
           256.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_p2_min",
             "maxclass": "newobj",
             "text": "p watch_p2_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
              100.39999999999999,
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
               397.0,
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
                  82.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p2_min"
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
                  70.2,
                  160.0,
                  112.8,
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
                  164.0,
                  72.0,
                  213.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_factor_begin"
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
                  164.0,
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
                  70.2,
                  204.0,
                  149.6,
                  22.0
                 ],
                 "text": "- 0.012634788750493188"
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
                  70.2,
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
                  70.2,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  70.2,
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
                  70.2,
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
             "id": "p_watch_p2_max",
             "maxclass": "newobj",
             "text": "p watch_p2_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              134.0,
              72.0,
              100.39999999999999,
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
               397.0,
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
                  82.0,
                  116.0,
                  68.4,
                  22.0
                 ],
                 "text": "r p2_max"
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
                  70.2,
                  160.0,
                  112.8,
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
                  164.0,
                  72.0,
                  213.4,
                  22.0
                 ],
                 "text": "r 10harmonics~_basic_factor_begin"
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
                  164.0,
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
                  70.2,
                  204.0,
                  149.6,
                  22.0
                 ],
                 "text": "- 0.012634788750493188"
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
                  70.2,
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
                  70.2,
                  292.0,
                  62.6,
                  22.0
                 ],
                 "text": "< 0.004"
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
                  70.2,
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
                  70.2,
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
              134.0,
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
              134.0,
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
              "p_watch_p2_min",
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
              "p_watch_p2_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_p2_min",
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
              "p_watch_p2_max",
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
          1
         ],
         "destination": [
          "s3_0",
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
          "t5",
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
          "done",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t5",
          4
         ],
         "destination": [
          "p_partial_3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t5",
          3
         ],
         "destination": [
          "p_partial_3",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_3",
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
          "p_partial_3",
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
          "t5",
          2
         ],
         "destination": [
          "p_partial_2",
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
          "p_partial_2",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_partial_2",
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
          "p_partial_2",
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
     "id": "step5_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      47.8,
      3341.0,
      472.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/factor_moves_partial_2_to_330_hz_min",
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
      65.5,
      3246.0,
      474.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/factor_moves_partial_2_to_330_hz_max",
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
      83.2,
      3151.0,
      472.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/factor_moves_partial_3_to_220_hz_min",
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
      101.0,
      3056.0,
      474.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/factor_moves_partial_3_to_220_hz_max",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step6",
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
      3400.0,
      62.0,
      22.0
     ],
     "text": "p mute",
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
       976.0,
       474.0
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
          424.0,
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
          214.0,
          424.0,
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
          86.0,
          424.0,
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
          752.0,
          22.0
         ],
         "text": "t b 1 b"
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
          754.0,
          116.0,
          201.8,
          22.0
         ],
         "text": "s 10harmonics~_basic_mute_begin"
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
          644.0,
          116.0,
          68.4,
          22.0
         ],
         "text": "s s_mute"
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
          569,
          22.0
         ],
         "text": "test.settle a left_min 0.0 0.001 left_max 0.0 0.001 unused 0 1000000 unused 0 1000000"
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
          262.0,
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
          20.0,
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
          174.0,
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
          20.0,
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
          250.0,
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
         "id": "w2_why",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          104.0,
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
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          336.0,
          212.0,
          22.0
         ],
         "text": "t b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_left_min",
         "maxclass": "newobj",
         "text": "p watch_left_min",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          214.0,
          380.0,
          113.6,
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
           368.0,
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
              52.0,
              116.0,
              80.0,
              22.0
             ],
             "text": "r left_min"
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
              89.6,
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
              146.0,
              72.0,
              201.8,
              22.0
             ],
             "text": "r 10harmonics~_basic_mute_begin"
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
              146.0,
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
              51.0,
              22.0
             ],
             "text": "- 0.0"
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
              62.6,
              22.0
             ],
             "text": "< 0.001"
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
         "id": "p_watch_left_max",
         "maxclass": "newobj",
         "text": "p watch_left_max",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          86.0,
          380.0,
          113.6,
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
           368.0,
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
              52.0,
              116.0,
              80.0,
              22.0
             ],
             "text": "r left_max"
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
              89.6,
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
              146.0,
              72.0,
              201.8,
              22.0
             ],
             "text": "r 10harmonics~_basic_mute_begin"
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
              146.0,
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
              51.0,
              22.0
             ],
             "text": "- 0.0"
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
              62.6,
              22.0
             ],
             "text": "< 0.001"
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
          2
         ],
         "destination": [
          "p_watch_left_min",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_left_min",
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
          "t3",
          1
         ],
         "destination": [
          "p_watch_left_max",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_left_max",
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
     "id": "step6_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      51.5,
      3488.0,
      348.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/mute_silences_min",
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
      776.6,
      3488.0,
      351.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/mute_silences_max",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step7",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      3547.0,
      69.6,
      22.0
     ],
     "text": "p preset",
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
       913.4,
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
          572.2,
          350.0,
          85.8,
          22.0
         ],
         "text": "r zzhh_freq"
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
          505.4,
          390.0,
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
          670.0,
          310.0,
          213.4,
          22.0
         ],
         "text": "r 10harmonics~_basic_preset_begin"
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
          670.0,
          350.0,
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
          505.4,
          430.0,
          62.6,
          22.0
         ],
         "text": "- 110.0"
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
          505.4,
          470.0,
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
          505.4,
          510.0,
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
          30.0,
          590.0,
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
          505.4,
          590.0,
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
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          70.0,
          91.6,
          22.0
         ],
         "text": "t b 330. 0 b"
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
          318.8,
          110.0,
          213.4,
          22.0
         ],
         "text": "s 10harmonics~_basic_preset_begin"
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
          234.4,
          110.0,
          68.4,
          22.0
         ],
         "text": "s s_mute"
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
          54.2,
          110.0,
          68.4,
          22.0
         ],
         "text": "s s_freq"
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
          150.0,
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
          150.0,
          40.0,
          20.0
         ],
         "text": "set"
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
          30.0,
          190.0,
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
          112.2,
          270.0,
          68.4,
          22.0
         ],
         "text": "s hh_msg"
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
          112.2,
          230.0,
          178.6,
          22.0
         ],
         "text": "menu:choose presets default"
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
          310.0,
          74.2,
          22.0
         ],
         "text": "deferlow"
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
          150.0,
          310.0,
          149.6,
          20.0
         ],
         "text": "the preset is recalled"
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
          350.0,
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
          3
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
          2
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
          1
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
          "h0_0",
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
     "id": "step7_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      80.6,
      3635.0,
      393.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/10harmonics~/basic/freq_is_in_the_namespace",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step8",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      3694.0,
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
      3738.0,
      103.2,
      22.0
     ],
     "text": "test.terminate"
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
      44.8,
      2001.0,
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
      59.5,
      1906.0,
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
      74.2,
      1811.0,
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
      89.0,
      1716.0,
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
      103.8,
      1621.0,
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
      118.5,
      1526.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a6",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      133.2,
      1431.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a7",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      148.0,
      1336.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a8",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      162.8,
      1241.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a9",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      177.5,
      1146.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a10",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      192.2,
      1051.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a11",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      207.0,
      956.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a12",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      221.8,
      861.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a13",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      236.5,
      766.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a14",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      251.2,
      671.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a15",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      266.0,
      576.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a16",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      280.8,
      481.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a17",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      295.5,
      386.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a18",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      310.2,
      291.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step2_a19",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      325.0,
      196.0,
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
      46.5,
      2623.0,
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
      63.0,
      2528.0,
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
      79.5,
      2433.0,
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
      96.0,
      2338.0,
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
      112.5,
      2243.0,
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
      129.0,
      2148.0,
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
      80.9,
      2865.0,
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
      131.8,
      2770.0,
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
      47.8,
      3297.0,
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
      65.5,
      3202.0,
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
      83.2,
      3107.0,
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
      101.0,
      3012.0,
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
      51.5,
      3444.0,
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
      776.6,
      3444.0,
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
      80.6,
      3591.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "fixture",
     "numinlets": 0,
     "numoutlets": 0,
     "patching_rect": [
      30.0,
      3812.0,
      60.0,
      22.0
     ],
     "text": "p fixture",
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
       1166.5999999999997,
       468.0
      ],
      "boxes": [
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
          20.0,
          126.0,
          62.6,
          22.0
         ],
         "text": "r a_dsp"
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
          20.0,
          170.0,
          62.6,
          22.0
         ],
         "text": "sel 0 1"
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
          20.0,
          214.0,
          80.0,
          22.0
         ],
         "text": "; dsp stop"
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
          114.0,
          214.0,
          85.8,
          22.0
         ],
         "text": "; dsp start"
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
          662.0,
          126.0,
          74.2,
          22.0
         ],
         "text": "dspstate~"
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
          547.8,
          126.0,
          74.2,
          22.0
         ],
         "text": "r a_count"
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
          547.8,
          170.0,
          56.8,
          22.0
         ],
         "text": "count~"
        }
       },
       {
        "box": {
         "id": "o1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          20.0,
          143.8,
          22.0
         ],
         "text": "10harmonics~.model hh"
        }
       },
       {
        "box": {
         "id": "snd_freq",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          776.2,
          170.0,
          138.0,
          22.0
         ],
         "text": "j.send /hh/frequency"
        }
       },
       {
        "box": {
         "id": "rin157",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          776.2,
          126.0,
          68.4,
          22.0
         ],
         "text": "r s_freq"
        }
       },
       {
        "box": {
         "id": "rc_freq",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          954.2,
          126.0,
          155.4,
          22.0
         ],
         "text": "j.receive /hh/frequency"
        }
       },
       {
        "box": {
         "id": "o159",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          954.2,
          170.0,
          85.8,
          22.0
         ],
         "text": "s zzhh_freq"
        }
       },
       {
        "box": {
         "id": "snd_g1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          36.0,
          320.0,
          172.8,
          22.0
         ],
         "text": "j.send /hh/harmonic.1/gain"
        }
       },
       {
        "box": {
         "id": "rin161",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          36.0,
          276.0,
          56.8,
          22.0
         ],
         "text": "r s_g1"
        }
       },
       {
        "box": {
         "id": "rc_g1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          232.79999999999995,
          276.0,
          190.2,
          22.0
         ],
         "text": "j.receive /hh/harmonic.1/gain"
        }
       },
       {
        "box": {
         "id": "o163",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          232.8,
          320.0,
          74.2,
          22.0
         ],
         "text": "s zzhh_g1"
        }
       },
       {
        "box": {
         "id": "snd_f2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          493.0,
          320.0,
          132.2,
          22.0
         ],
         "text": "j.send /hh/factor.2"
        }
       },
       {
        "box": {
         "id": "rin165",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          493.0,
          276.0,
          56.8,
          22.0
         ],
         "text": "r s_f2"
        }
       },
       {
        "box": {
         "id": "rc_f2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          635.2,
          276.0,
          149.6,
          22.0
         ],
         "text": "j.receive /hh/factor.2"
        }
       },
       {
        "box": {
         "id": "o167",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          635.2,
          320.0,
          74.2,
          22.0
         ],
         "text": "s zzhh_f2"
        }
       },
       {
        "box": {
         "id": "snd_f3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          852.8,
          320.0,
          132.2,
          22.0
         ],
         "text": "j.send /hh/factor.3"
        }
       },
       {
        "box": {
         "id": "rin169",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          852.8,
          276.0,
          56.8,
          22.0
         ],
         "text": "r s_f3"
        }
       },
       {
        "box": {
         "id": "rc_f3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          996.9999999999998,
          276.0,
          149.6,
          22.0
         ],
         "text": "j.receive /hh/factor.3"
        }
       },
       {
        "box": {
         "id": "o171",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          997.0,
          320.0,
          74.2,
          22.0
         ],
         "text": "s zzhh_f3"
        }
       },
       {
        "box": {
         "id": "snd_mute",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          42.0,
          426.0,
          143.8,
          22.0
         ],
         "text": "j.send /hh/audio/mute"
        }
       },
       {
        "box": {
         "id": "rin173",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          42.0,
          382.0,
          68.4,
          22.0
         ],
         "text": "r s_mute"
        }
       },
       {
        "box": {
         "id": "rc_mute",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          203.80000000000018,
          382.0,
          161.2,
          22.0
         ],
         "text": "j.receive /hh/audio/mute"
        }
       },
       {
        "box": {
         "id": "o175",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          203.8,
          426.0,
          85.8,
          22.0
         ],
         "text": "s zzhh_mute"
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
          413.0,
          382.0,
          68.4,
          22.0
         ],
         "text": "r hh_msg"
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
          413.0,
          426.0,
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
             "text": "j.view /hh"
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
         "maxclass": "newobj",
         "id": "p_left",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          64.0,
          58.0,
          22.0
         ],
         "text": "p left",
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
           262.0,
           282.0
          ],
          "boxes": [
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
              28.0,
              152.0,
              62.6,
              22.0
             ],
             "text": "minmax~"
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
              28.0,
              196.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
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
              28.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "s left_min"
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
              162.0,
              152.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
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
              162.0,
              196.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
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
              162.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "s left_max"
            }
           },
           {
            "box": {
             "id": "au_a_click_0",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              72.0,
              108.0,
              56.8,
              22.0
             ],
             "text": "click~"
            }
           },
           {
            "box": {
             "id": "au_a_resetr_0",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              72.0,
              64.0,
              74.2,
              22.0
             ],
             "text": "r a_reset"
            }
           },
           {
            "box": {
             "id": "in_0",
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              28.0,
              20.0,
              30.0,
              22.0
             ],
             "style": "",
             "comment": ""
            }
           }
          ],
          "lines": [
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
              "au_a_resetr_0",
              0
             ],
             "destination": [
              "au_a_click_0",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_click_0",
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
              "in_0",
              0
             ],
             "destination": [
              "ms_left_mm",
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
         "maxclass": "newobj",
         "id": "p_right",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          754.0,
          64.0,
          65.0,
          22.0
         ],
         "text": "p right",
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
           274.0,
           282.0
          ],
          "boxes": [
           {
            "box": {
             "id": "ms_right_mm",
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
              28.0,
              152.0,
              62.6,
              22.0
             ],
             "text": "minmax~"
            }
           },
           {
            "box": {
             "id": "ms_right_min",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              28.0,
              196.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_right_mins",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              28.0,
              240.0,
              85.8,
              22.0
             ],
             "text": "s right_min"
            }
           },
           {
            "box": {
             "id": "ms_right_r",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              168.0,
              152.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
            }
           },
           {
            "box": {
             "id": "ms_right_max",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              168.0,
              196.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_right_maxs",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              168.0,
              240.0,
              85.8,
              22.0
             ],
             "text": "s right_max"
            }
           },
           {
            "box": {
             "id": "au_a_click_1",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              72.0,
              108.0,
              56.8,
              22.0
             ],
             "text": "click~"
            }
           },
           {
            "box": {
             "id": "au_a_resetr_1",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              72.0,
              64.0,
              74.2,
              22.0
             ],
             "text": "r a_reset"
            }
           },
           {
            "box": {
             "id": "in_0",
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              28.0,
              20.0,
              30.0,
              22.0
             ],
             "style": "",
             "comment": ""
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "ms_right_mm",
              0
             ],
             "destination": [
              "ms_right_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_right_r",
              0
             ],
             "destination": [
              "ms_right_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_right_min",
              0
             ],
             "destination": [
              "ms_right_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_right_mm",
              1
             ],
             "destination": [
              "ms_right_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_right_r",
              0
             ],
             "destination": [
              "ms_right_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_right_max",
              0
             ],
             "destination": [
              "ms_right_maxs",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_resetr_1",
              0
             ],
             "destination": [
              "au_a_click_1",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_click_1",
              0
             ],
             "destination": [
              "ms_right_mm",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
              0
             ],
             "destination": [
              "ms_right_mm",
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
         "maxclass": "newobj",
         "id": "p_p1",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          92.0,
          64.0,
          44.0,
          22.0
         ],
         "text": "p p1",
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
           430.0,
           590.0
          ],
          "boxes": [
           {
            "box": {
             "id": "o2",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              64.0,
              85.8,
              22.0
             ],
             "text": "phasor~ 110"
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
              58.0,
              108.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "o6",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              152.0,
              40.0,
              22.0
             ],
             "text": "*~"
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
              38.0,
              196.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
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
              38.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o12",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              284.0,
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
              110.0,
              372.0,
              40.0,
              22.0
             ],
             "text": "+~"
            }
           },
           {
            "box": {
             "id": "o13",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              328.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o11",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              284.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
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
              132.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o9",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              196.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o5",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              152.0,
              152.0,
              45.2,
              22.0
             ],
             "text": "cos~"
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
              110.0,
              416.0,
              51.0,
              22.0
             ],
             "text": "sqrt~"
            }
           },
           {
            "box": {
             "id": "ms_p1_mm",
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
              118.0,
              460.0,
              62.6,
              22.0
             ],
             "text": "minmax~"
            }
           },
           {
            "box": {
             "id": "ms_p1_max",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p1_maxs",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              336.0,
              548.0,
              68.4,
              22.0
             ],
             "text": "s p1_max"
            }
           },
           {
            "box": {
             "id": "ms_p1_r",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              460.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
            }
           },
           {
            "box": {
             "id": "ms_p1_min",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              118.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p1_mins",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              118.0,
              548.0,
              68.4,
              22.0
             ],
             "text": "s p1_min"
            }
           },
           {
            "box": {
             "id": "o4",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              144.0,
              108.0,
              62.6,
              22.0
             ],
             "text": "+~ 0.25"
            }
           },
           {
            "box": {
             "id": "au_a_click_2",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              108.0,
              56.8,
              22.0
             ],
             "text": "click~"
            }
           },
           {
            "box": {
             "id": "au_a_resetr_2",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              64.0,
              74.2,
              22.0
             ],
             "text": "r a_reset"
            }
           },
           {
            "box": {
             "id": "in_0",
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
              22.0
             ],
             "style": "",
             "comment": ""
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "o2",
              0
             ],
             "destination": [
              "o3",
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
              "o4",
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
              "o7",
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
              "o5",
              0
             ],
             "destination": [
              "o9",
              1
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
              "o10",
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
              "o12",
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
              "o12",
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
              "o13",
              0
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
              "o13",
              1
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
              "o14",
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
              "ms_p1_mm",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p1_mm",
              0
             ],
             "destination": [
              "ms_p1_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p1_r",
              0
             ],
             "destination": [
              "ms_p1_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p1_min",
              0
             ],
             "destination": [
              "ms_p1_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p1_mm",
              1
             ],
             "destination": [
              "ms_p1_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p1_r",
              0
             ],
             "destination": [
              "ms_p1_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p1_max",
              0
             ],
             "destination": [
              "ms_p1_maxs",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_resetr_2",
              0
             ],
             "destination": [
              "au_a_click_2",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_click_2",
              0
             ],
             "destination": [
              "ms_p1_mm",
              1
             ],
             "midpoints": [
              232.0,
              448.0,
              172.0,
              448.0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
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
              "in_0",
              0
             ],
             "destination": [
              "o9",
              0
             ],
             "midpoints": [
              30.0,
              184.0,
              142.0,
              184.0
             ]
            }
           }
          ]
         }
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "p_p2",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          150.0,
          64.0,
          44.0,
          22.0
         ],
         "text": "p p2",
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
           430.0,
           590.0
          ],
          "boxes": [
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
              58.0,
              64.0,
              85.8,
              22.0
             ],
             "text": "phasor~ 220"
            }
           },
           {
            "box": {
             "id": "o18",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              144.0,
              108.0,
              62.6,
              22.0
             ],
             "text": "+~ 0.25"
            }
           },
           {
            "box": {
             "id": "o19",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              152.0,
              152.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "o23",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              196.0,
              40.0,
              22.0
             ],
             "text": "*~"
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
              132.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o25",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              284.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o27",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              328.0,
              40.0,
              22.0
             ],
             "text": "*~"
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
              110.0,
              372.0,
              40.0,
              22.0
             ],
             "text": "+~"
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
              110.0,
              416.0,
              51.0,
              22.0
             ],
             "text": "sqrt~"
            }
           },
           {
            "box": {
             "id": "ms_p2_mm",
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
              118.0,
              460.0,
              62.6,
              22.0
             ],
             "text": "minmax~"
            }
           },
           {
            "box": {
             "id": "ms_p2_max",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p2_maxs",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              336.0,
              548.0,
              68.4,
              22.0
             ],
             "text": "s p2_max"
            }
           },
           {
            "box": {
             "id": "ms_p2_r",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              460.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
            }
           },
           {
            "box": {
             "id": "ms_p2_min",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              118.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p2_mins",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              118.0,
              548.0,
              68.4,
              22.0
             ],
             "text": "s p2_min"
            }
           },
           {
            "box": {
             "id": "o26",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              284.0,
              40.0,
              22.0
             ],
             "text": "*~"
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
              38.0,
              240.0,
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
              38.0,
              196.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o20",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              152.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o17",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              108.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "au_a_click_3",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              108.0,
              56.8,
              22.0
             ],
             "text": "click~"
            }
           },
           {
            "box": {
             "id": "au_a_resetr_3",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              64.0,
              74.2,
              22.0
             ],
             "text": "r a_reset"
            }
           },
           {
            "box": {
             "id": "in_0",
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
              22.0
             ],
             "style": "",
             "comment": ""
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "o16",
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
              "o18",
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
              "o17",
              0
             ],
             "destination": [
              "o20",
              1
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
              "o21",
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
              "o19",
              0
             ],
             "destination": [
              "o23",
              1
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
              "o24",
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
              "o26",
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
              "o26",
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
              "o27",
              0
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
              "o27",
              1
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
              "o28",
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
              "ms_p2_mm",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p2_mm",
              0
             ],
             "destination": [
              "ms_p2_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p2_r",
              0
             ],
             "destination": [
              "ms_p2_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p2_min",
              0
             ],
             "destination": [
              "ms_p2_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p2_mm",
              1
             ],
             "destination": [
              "ms_p2_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p2_r",
              0
             ],
             "destination": [
              "ms_p2_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p2_max",
              0
             ],
             "destination": [
              "ms_p2_maxs",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_resetr_3",
              0
             ],
             "destination": [
              "au_a_click_3",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_click_3",
              0
             ],
             "destination": [
              "ms_p2_mm",
              1
             ],
             "midpoints": [
              232.0,
              448.0,
              172.0,
              448.0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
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
              "in_0",
              0
             ],
             "destination": [
              "o23",
              0
             ],
             "midpoints": [
              30.0,
              184.0,
              142.0,
              184.0
             ]
            }
           }
          ]
         }
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "p_p3",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          208.0,
          64.0,
          44.0,
          22.0
         ],
         "text": "p p3",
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
           430.0,
           590.0
          ],
          "boxes": [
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
              58.0,
              64.0,
              85.8,
              22.0
             ],
             "text": "phasor~ 330"
            }
           },
           {
            "box": {
             "id": "o32",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              144.0,
              108.0,
              62.6,
              22.0
             ],
             "text": "+~ 0.25"
            }
           },
           {
            "box": {
             "id": "o33",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              152.0,
              152.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "o37",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              196.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o38",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o39",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              284.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o41",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              328.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o42",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              110.0,
              372.0,
              40.0,
              22.0
             ],
             "text": "+~"
            }
           },
           {
            "box": {
             "id": "o43",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              110.0,
              416.0,
              51.0,
              22.0
             ],
             "text": "sqrt~"
            }
           },
           {
            "box": {
             "id": "ms_p3_mm",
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
              118.0,
              460.0,
              62.6,
              22.0
             ],
             "text": "minmax~"
            }
           },
           {
            "box": {
             "id": "ms_p3_max",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p3_r",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              460.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
            }
           },
           {
            "box": {
             "id": "ms_p3_maxs",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              336.0,
              548.0,
              68.4,
              22.0
             ],
             "text": "s p3_max"
            }
           },
           {
            "box": {
             "id": "ms_p3_min",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              118.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p3_mins",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              118.0,
              548.0,
              68.4,
              22.0
             ],
             "text": "s p3_min"
            }
           },
           {
            "box": {
             "id": "o40",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              284.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o36",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o35",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              196.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o34",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              152.0,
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
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              108.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "au_a_click_4",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              108.0,
              56.8,
              22.0
             ],
             "text": "click~"
            }
           },
           {
            "box": {
             "id": "au_a_resetr_4",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              64.0,
              74.2,
              22.0
             ],
             "text": "r a_reset"
            }
           },
           {
            "box": {
             "id": "in_0",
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
              22.0
             ],
             "style": "",
             "comment": ""
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "o30",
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
              "o32",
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
              "o31",
              0
             ],
             "destination": [
              "o34",
              1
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
              "o35",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o35",
              0
             ],
             "destination": [
              "o36",
              0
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
              "o37",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o37",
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
              "o38",
              0
             ],
             "destination": [
              "o39",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o36",
              0
             ],
             "destination": [
              "o40",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o36",
              0
             ],
             "destination": [
              "o40",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o39",
              0
             ],
             "destination": [
              "o41",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o39",
              0
             ],
             "destination": [
              "o41",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o40",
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
              "o41",
              0
             ],
             "destination": [
              "o42",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o42",
              0
             ],
             "destination": [
              "o43",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o43",
              0
             ],
             "destination": [
              "ms_p3_mm",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p3_mm",
              0
             ],
             "destination": [
              "ms_p3_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p3_r",
              0
             ],
             "destination": [
              "ms_p3_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p3_min",
              0
             ],
             "destination": [
              "ms_p3_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p3_mm",
              1
             ],
             "destination": [
              "ms_p3_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p3_r",
              0
             ],
             "destination": [
              "ms_p3_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p3_max",
              0
             ],
             "destination": [
              "ms_p3_maxs",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_resetr_4",
              0
             ],
             "destination": [
              "au_a_click_4",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_click_4",
              0
             ],
             "destination": [
              "ms_p3_mm",
              1
             ],
             "midpoints": [
              232.0,
              448.0,
              172.0,
              448.0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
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
              "in_0",
              0
             ],
             "destination": [
              "o37",
              0
             ],
             "midpoints": [
              30.0,
              184.0,
              142.0,
              184.0
             ]
            }
           }
          ]
         }
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "p_p4",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          266.0,
          64.0,
          44.0,
          22.0
         ],
         "text": "p p4",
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
           430.0,
           590.0
          ],
          "boxes": [
           {
            "box": {
             "id": "o44",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              64.0,
              85.8,
              22.0
             ],
             "text": "phasor~ 440"
            }
           },
           {
            "box": {
             "id": "o46",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              144.0,
              108.0,
              62.6,
              22.0
             ],
             "text": "+~ 0.25"
            }
           },
           {
            "box": {
             "id": "o47",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              152.0,
              152.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "o51",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              196.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o52",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o53",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              284.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o55",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              328.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o56",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              110.0,
              372.0,
              40.0,
              22.0
             ],
             "text": "+~"
            }
           },
           {
            "box": {
             "id": "o57",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              110.0,
              416.0,
              51.0,
              22.0
             ],
             "text": "sqrt~"
            }
           },
           {
            "box": {
             "id": "ms_p4_mm",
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
              118.0,
              460.0,
              62.6,
              22.0
             ],
             "text": "minmax~"
            }
           },
           {
            "box": {
             "id": "ms_p4_max",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p4_r",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              460.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
            }
           },
           {
            "box": {
             "id": "ms_p4_maxs",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              336.0,
              548.0,
              68.4,
              22.0
             ],
             "text": "s p4_max"
            }
           },
           {
            "box": {
             "id": "ms_p4_min",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              118.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p4_mins",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              118.0,
              548.0,
              68.4,
              22.0
             ],
             "text": "s p4_min"
            }
           },
           {
            "box": {
             "id": "o54",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              284.0,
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
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o49",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              196.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o48",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              152.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o45",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              108.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "au_a_click_5",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              108.0,
              56.8,
              22.0
             ],
             "text": "click~"
            }
           },
           {
            "box": {
             "id": "au_a_resetr_5",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              64.0,
              74.2,
              22.0
             ],
             "text": "r a_reset"
            }
           },
           {
            "box": {
             "id": "in_0",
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
              22.0
             ],
             "style": "",
             "comment": ""
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "o44",
              0
             ],
             "destination": [
              "o45",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o44",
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
              "o46",
              0
             ],
             "destination": [
              "o47",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o45",
              0
             ],
             "destination": [
              "o48",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o48",
              0
             ],
             "destination": [
              "o49",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o49",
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
              "o47",
              0
             ],
             "destination": [
              "o51",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o51",
              0
             ],
             "destination": [
              "o52",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o52",
              0
             ],
             "destination": [
              "o53",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o50",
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
              "o50",
              0
             ],
             "destination": [
              "o54",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o53",
              0
             ],
             "destination": [
              "o55",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o53",
              0
             ],
             "destination": [
              "o55",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o54",
              0
             ],
             "destination": [
              "o56",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o55",
              0
             ],
             "destination": [
              "o56",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o56",
              0
             ],
             "destination": [
              "o57",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o57",
              0
             ],
             "destination": [
              "ms_p4_mm",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p4_mm",
              0
             ],
             "destination": [
              "ms_p4_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p4_r",
              0
             ],
             "destination": [
              "ms_p4_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p4_min",
              0
             ],
             "destination": [
              "ms_p4_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p4_mm",
              1
             ],
             "destination": [
              "ms_p4_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p4_r",
              0
             ],
             "destination": [
              "ms_p4_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p4_max",
              0
             ],
             "destination": [
              "ms_p4_maxs",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_resetr_5",
              0
             ],
             "destination": [
              "au_a_click_5",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_click_5",
              0
             ],
             "destination": [
              "ms_p4_mm",
              1
             ],
             "midpoints": [
              232.0,
              448.0,
              172.0,
              448.0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
              0
             ],
             "destination": [
              "o48",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
              0
             ],
             "destination": [
              "o51",
              0
             ],
             "midpoints": [
              30.0,
              184.0,
              142.0,
              184.0
             ]
            }
           }
          ]
         }
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "p_p5",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          324.0,
          64.0,
          44.0,
          22.0
         ],
         "text": "p p5",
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
           430.0,
           590.0
          ],
          "boxes": [
           {
            "box": {
             "id": "o58",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              64.0,
              85.8,
              22.0
             ],
             "text": "phasor~ 550"
            }
           },
           {
            "box": {
             "id": "o60",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              144.0,
              108.0,
              62.6,
              22.0
             ],
             "text": "+~ 0.25"
            }
           },
           {
            "box": {
             "id": "o61",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              152.0,
              152.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "o65",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              196.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o66",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o67",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              284.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o69",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              328.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o70",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              110.0,
              372.0,
              40.0,
              22.0
             ],
             "text": "+~"
            }
           },
           {
            "box": {
             "id": "o71",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              110.0,
              416.0,
              51.0,
              22.0
             ],
             "text": "sqrt~"
            }
           },
           {
            "box": {
             "id": "ms_p5_mm",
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
              118.0,
              460.0,
              62.6,
              22.0
             ],
             "text": "minmax~"
            }
           },
           {
            "box": {
             "id": "ms_p5_max",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p5_r",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              460.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
            }
           },
           {
            "box": {
             "id": "ms_p5_maxs",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              336.0,
              548.0,
              68.4,
              22.0
             ],
             "text": "s p5_max"
            }
           },
           {
            "box": {
             "id": "ms_p5_min",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              118.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p5_mins",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              118.0,
              548.0,
              68.4,
              22.0
             ],
             "text": "s p5_min"
            }
           },
           {
            "box": {
             "id": "o68",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              284.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o64",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o63",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              196.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o62",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              152.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o59",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              108.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "au_a_click_6",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              108.0,
              56.8,
              22.0
             ],
             "text": "click~"
            }
           },
           {
            "box": {
             "id": "au_a_resetr_6",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              64.0,
              74.2,
              22.0
             ],
             "text": "r a_reset"
            }
           },
           {
            "box": {
             "id": "in_0",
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
              22.0
             ],
             "style": "",
             "comment": ""
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "o58",
              0
             ],
             "destination": [
              "o59",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o58",
              0
             ],
             "destination": [
              "o60",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o60",
              0
             ],
             "destination": [
              "o61",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o59",
              0
             ],
             "destination": [
              "o62",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o62",
              0
             ],
             "destination": [
              "o63",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o63",
              0
             ],
             "destination": [
              "o64",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o61",
              0
             ],
             "destination": [
              "o65",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o65",
              0
             ],
             "destination": [
              "o66",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o66",
              0
             ],
             "destination": [
              "o67",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o64",
              0
             ],
             "destination": [
              "o68",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o64",
              0
             ],
             "destination": [
              "o68",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o67",
              0
             ],
             "destination": [
              "o69",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o67",
              0
             ],
             "destination": [
              "o69",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o68",
              0
             ],
             "destination": [
              "o70",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o69",
              0
             ],
             "destination": [
              "o70",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o70",
              0
             ],
             "destination": [
              "o71",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o71",
              0
             ],
             "destination": [
              "ms_p5_mm",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p5_mm",
              0
             ],
             "destination": [
              "ms_p5_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p5_r",
              0
             ],
             "destination": [
              "ms_p5_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p5_min",
              0
             ],
             "destination": [
              "ms_p5_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p5_mm",
              1
             ],
             "destination": [
              "ms_p5_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p5_r",
              0
             ],
             "destination": [
              "ms_p5_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p5_max",
              0
             ],
             "destination": [
              "ms_p5_maxs",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_resetr_6",
              0
             ],
             "destination": [
              "au_a_click_6",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_click_6",
              0
             ],
             "destination": [
              "ms_p5_mm",
              1
             ],
             "midpoints": [
              232.0,
              448.0,
              172.0,
              448.0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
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
              "in_0",
              0
             ],
             "destination": [
              "o65",
              0
             ],
             "midpoints": [
              30.0,
              184.0,
              142.0,
              184.0
             ]
            }
           }
          ]
         }
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "p_p6",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          382.0,
          64.0,
          44.0,
          22.0
         ],
         "text": "p p6",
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
           430.0,
           590.0
          ],
          "boxes": [
           {
            "box": {
             "id": "o72",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              64.0,
              85.8,
              22.0
             ],
             "text": "phasor~ 660"
            }
           },
           {
            "box": {
             "id": "o74",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              144.0,
              108.0,
              62.6,
              22.0
             ],
             "text": "+~ 0.25"
            }
           },
           {
            "box": {
             "id": "o75",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              152.0,
              152.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "o79",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              196.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o80",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o81",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              284.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o83",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              328.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o84",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              110.0,
              372.0,
              40.0,
              22.0
             ],
             "text": "+~"
            }
           },
           {
            "box": {
             "id": "o82",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              284.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o78",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o77",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              196.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o76",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              152.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o85",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              110.0,
              416.0,
              51.0,
              22.0
             ],
             "text": "sqrt~"
            }
           },
           {
            "box": {
             "id": "ms_p6_mm",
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
              118.0,
              460.0,
              62.6,
              22.0
             ],
             "text": "minmax~"
            }
           },
           {
            "box": {
             "id": "ms_p6_max",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p6_maxs",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              336.0,
              548.0,
              68.4,
              22.0
             ],
             "text": "s p6_max"
            }
           },
           {
            "box": {
             "id": "ms_p6_r",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              460.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
            }
           },
           {
            "box": {
             "id": "ms_p6_min",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              118.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p6_mins",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              118.0,
              548.0,
              68.4,
              22.0
             ],
             "text": "s p6_min"
            }
           },
           {
            "box": {
             "id": "o73",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              108.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "au_a_click_7",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              108.0,
              56.8,
              22.0
             ],
             "text": "click~"
            }
           },
           {
            "box": {
             "id": "au_a_resetr_7",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              64.0,
              74.2,
              22.0
             ],
             "text": "r a_reset"
            }
           },
           {
            "box": {
             "id": "in_0",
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
              22.0
             ],
             "style": "",
             "comment": ""
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "o72",
              0
             ],
             "destination": [
              "o73",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o72",
              0
             ],
             "destination": [
              "o74",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o74",
              0
             ],
             "destination": [
              "o75",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o73",
              0
             ],
             "destination": [
              "o76",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o76",
              0
             ],
             "destination": [
              "o77",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o77",
              0
             ],
             "destination": [
              "o78",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o75",
              0
             ],
             "destination": [
              "o79",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o79",
              0
             ],
             "destination": [
              "o80",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o80",
              0
             ],
             "destination": [
              "o81",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o78",
              0
             ],
             "destination": [
              "o82",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o78",
              0
             ],
             "destination": [
              "o82",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o81",
              0
             ],
             "destination": [
              "o83",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o81",
              0
             ],
             "destination": [
              "o83",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o82",
              0
             ],
             "destination": [
              "o84",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o83",
              0
             ],
             "destination": [
              "o84",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o84",
              0
             ],
             "destination": [
              "o85",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o85",
              0
             ],
             "destination": [
              "ms_p6_mm",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p6_mm",
              0
             ],
             "destination": [
              "ms_p6_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p6_r",
              0
             ],
             "destination": [
              "ms_p6_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p6_min",
              0
             ],
             "destination": [
              "ms_p6_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p6_mm",
              1
             ],
             "destination": [
              "ms_p6_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p6_r",
              0
             ],
             "destination": [
              "ms_p6_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p6_max",
              0
             ],
             "destination": [
              "ms_p6_maxs",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_resetr_7",
              0
             ],
             "destination": [
              "au_a_click_7",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_click_7",
              0
             ],
             "destination": [
              "ms_p6_mm",
              1
             ],
             "midpoints": [
              232.0,
              448.0,
              172.0,
              448.0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
              0
             ],
             "destination": [
              "o76",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
              0
             ],
             "destination": [
              "o79",
              0
             ],
             "midpoints": [
              30.0,
              184.0,
              142.0,
              184.0
             ]
            }
           }
          ]
         }
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "p_p7",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          440.0,
          64.0,
          44.0,
          22.0
         ],
         "text": "p p7",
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
           430.0,
           590.0
          ],
          "boxes": [
           {
            "box": {
             "id": "o86",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              64.0,
              85.8,
              22.0
             ],
             "text": "phasor~ 770"
            }
           },
           {
            "box": {
             "id": "o87",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              108.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "o90",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              152.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o91",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              196.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o92",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o96",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              284.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o98",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              110.0,
              372.0,
              40.0,
              22.0
             ],
             "text": "+~"
            }
           },
           {
            "box": {
             "id": "o99",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              110.0,
              416.0,
              51.0,
              22.0
             ],
             "text": "sqrt~"
            }
           },
           {
            "box": {
             "id": "ms_p7_mm",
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
              118.0,
              460.0,
              62.6,
              22.0
             ],
             "text": "minmax~"
            }
           },
           {
            "box": {
             "id": "ms_p7_max",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p7_maxs",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              336.0,
              548.0,
              68.4,
              22.0
             ],
             "text": "s p7_max"
            }
           },
           {
            "box": {
             "id": "ms_p7_r",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              460.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
            }
           },
           {
            "box": {
             "id": "ms_p7_min",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              118.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p7_mins",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              118.0,
              548.0,
              68.4,
              22.0
             ],
             "text": "s p7_min"
            }
           },
           {
            "box": {
             "id": "o97",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              328.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o95",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              284.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o94",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o93",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              196.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o89",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              152.0,
              152.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "o88",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              144.0,
              108.0,
              62.6,
              22.0
             ],
             "text": "+~ 0.25"
            }
           },
           {
            "box": {
             "id": "au_a_click_8",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              108.0,
              56.8,
              22.0
             ],
             "text": "click~"
            }
           },
           {
            "box": {
             "id": "au_a_resetr_8",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              64.0,
              74.2,
              22.0
             ],
             "text": "r a_reset"
            }
           },
           {
            "box": {
             "id": "in_0",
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
              22.0
             ],
             "style": "",
             "comment": ""
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "o86",
              0
             ],
             "destination": [
              "o87",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o86",
              0
             ],
             "destination": [
              "o88",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o88",
              0
             ],
             "destination": [
              "o89",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o87",
              0
             ],
             "destination": [
              "o90",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o90",
              0
             ],
             "destination": [
              "o91",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o91",
              0
             ],
             "destination": [
              "o92",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o89",
              0
             ],
             "destination": [
              "o93",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o93",
              0
             ],
             "destination": [
              "o94",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o94",
              0
             ],
             "destination": [
              "o95",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o92",
              0
             ],
             "destination": [
              "o96",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o92",
              0
             ],
             "destination": [
              "o96",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o95",
              0
             ],
             "destination": [
              "o97",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o95",
              0
             ],
             "destination": [
              "o97",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o96",
              0
             ],
             "destination": [
              "o98",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o97",
              0
             ],
             "destination": [
              "o98",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o98",
              0
             ],
             "destination": [
              "o99",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o99",
              0
             ],
             "destination": [
              "ms_p7_mm",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p7_mm",
              0
             ],
             "destination": [
              "ms_p7_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p7_r",
              0
             ],
             "destination": [
              "ms_p7_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p7_min",
              0
             ],
             "destination": [
              "ms_p7_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p7_mm",
              1
             ],
             "destination": [
              "ms_p7_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p7_r",
              0
             ],
             "destination": [
              "ms_p7_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p7_max",
              0
             ],
             "destination": [
              "ms_p7_maxs",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_resetr_8",
              0
             ],
             "destination": [
              "au_a_click_8",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_click_8",
              0
             ],
             "destination": [
              "ms_p7_mm",
              1
             ],
             "midpoints": [
              232.0,
              448.0,
              172.0,
              448.0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
              0
             ],
             "destination": [
              "o90",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
              0
             ],
             "destination": [
              "o93",
              0
             ],
             "midpoints": [
              30.0,
              184.0,
              142.0,
              184.0
             ]
            }
           }
          ]
         }
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "p_p8",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          498.0,
          64.0,
          44.0,
          22.0
         ],
         "text": "p p8",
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
           430.0,
           590.0
          ],
          "boxes": [
           {
            "box": {
             "id": "o100",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              64.0,
              85.8,
              22.0
             ],
             "text": "phasor~ 880"
            }
           },
           {
            "box": {
             "id": "o102",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              144.0,
              108.0,
              62.6,
              22.0
             ],
             "text": "+~ 0.25"
            }
           },
           {
            "box": {
             "id": "o103",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              152.0,
              152.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "o107",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              196.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o108",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o109",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              284.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o111",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              328.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o112",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              110.0,
              372.0,
              40.0,
              22.0
             ],
             "text": "+~"
            }
           },
           {
            "box": {
             "id": "o110",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              284.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o106",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o105",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              196.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o104",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              152.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o113",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              110.0,
              416.0,
              51.0,
              22.0
             ],
             "text": "sqrt~"
            }
           },
           {
            "box": {
             "id": "ms_p8_mm",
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
              118.0,
              460.0,
              62.6,
              22.0
             ],
             "text": "minmax~"
            }
           },
           {
            "box": {
             "id": "ms_p8_min",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              118.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p8_mins",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              118.0,
              548.0,
              68.4,
              22.0
             ],
             "text": "s p8_min"
            }
           },
           {
            "box": {
             "id": "ms_p8_r",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              460.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
            }
           },
           {
            "box": {
             "id": "ms_p8_max",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p8_maxs",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              336.0,
              548.0,
              68.4,
              22.0
             ],
             "text": "s p8_max"
            }
           },
           {
            "box": {
             "id": "o101",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              108.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "au_a_click_9",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              108.0,
              56.8,
              22.0
             ],
             "text": "click~"
            }
           },
           {
            "box": {
             "id": "au_a_resetr_9",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              64.0,
              74.2,
              22.0
             ],
             "text": "r a_reset"
            }
           },
           {
            "box": {
             "id": "in_0",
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
              22.0
             ],
             "style": "",
             "comment": ""
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "o100",
              0
             ],
             "destination": [
              "o101",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o100",
              0
             ],
             "destination": [
              "o102",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o102",
              0
             ],
             "destination": [
              "o103",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o101",
              0
             ],
             "destination": [
              "o104",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o104",
              0
             ],
             "destination": [
              "o105",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o105",
              0
             ],
             "destination": [
              "o106",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o103",
              0
             ],
             "destination": [
              "o107",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o107",
              0
             ],
             "destination": [
              "o108",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o108",
              0
             ],
             "destination": [
              "o109",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o106",
              0
             ],
             "destination": [
              "o110",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o106",
              0
             ],
             "destination": [
              "o110",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o109",
              0
             ],
             "destination": [
              "o111",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o109",
              0
             ],
             "destination": [
              "o111",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o110",
              0
             ],
             "destination": [
              "o112",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o111",
              0
             ],
             "destination": [
              "o112",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o112",
              0
             ],
             "destination": [
              "o113",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o113",
              0
             ],
             "destination": [
              "ms_p8_mm",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p8_mm",
              0
             ],
             "destination": [
              "ms_p8_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p8_r",
              0
             ],
             "destination": [
              "ms_p8_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p8_min",
              0
             ],
             "destination": [
              "ms_p8_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p8_mm",
              1
             ],
             "destination": [
              "ms_p8_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p8_r",
              0
             ],
             "destination": [
              "ms_p8_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p8_max",
              0
             ],
             "destination": [
              "ms_p8_maxs",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_resetr_9",
              0
             ],
             "destination": [
              "au_a_click_9",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_click_9",
              0
             ],
             "destination": [
              "ms_p8_mm",
              1
             ],
             "midpoints": [
              232.0,
              448.0,
              172.0,
              448.0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
              0
             ],
             "destination": [
              "o104",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
              0
             ],
             "destination": [
              "o107",
              0
             ],
             "midpoints": [
              30.0,
              184.0,
              142.0,
              184.0
             ]
            }
           }
          ]
         }
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "p_p9",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          556.0,
          64.0,
          44.0,
          22.0
         ],
         "text": "p p9",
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
           430.0,
           590.0
          ],
          "boxes": [
           {
            "box": {
             "id": "o114",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              64.0,
              85.8,
              22.0
             ],
             "text": "phasor~ 990"
            }
           },
           {
            "box": {
             "id": "o115",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              108.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "o118",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              152.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o119",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              196.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o120",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o124",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              284.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o126",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              110.0,
              372.0,
              40.0,
              22.0
             ],
             "text": "+~"
            }
           },
           {
            "box": {
             "id": "o127",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              110.0,
              416.0,
              51.0,
              22.0
             ],
             "text": "sqrt~"
            }
           },
           {
            "box": {
             "id": "ms_p9_mm",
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
              118.0,
              460.0,
              62.6,
              22.0
             ],
             "text": "minmax~"
            }
           },
           {
            "box": {
             "id": "ms_p9_max",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p9_r",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              460.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
            }
           },
           {
            "box": {
             "id": "ms_p9_maxs",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              336.0,
              548.0,
              68.4,
              22.0
             ],
             "text": "s p9_max"
            }
           },
           {
            "box": {
             "id": "ms_p9_min",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              118.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p9_mins",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              118.0,
              548.0,
              68.4,
              22.0
             ],
             "text": "s p9_min"
            }
           },
           {
            "box": {
             "id": "o125",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              328.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o123",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              284.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o122",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o121",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              196.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o117",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              152.0,
              152.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "o116",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              144.0,
              108.0,
              62.6,
              22.0
             ],
             "text": "+~ 0.25"
            }
           },
           {
            "box": {
             "id": "au_a_click_10",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              108.0,
              56.8,
              22.0
             ],
             "text": "click~"
            }
           },
           {
            "box": {
             "id": "au_a_resetr_10",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              64.0,
              74.2,
              22.0
             ],
             "text": "r a_reset"
            }
           },
           {
            "box": {
             "id": "in_0",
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
              22.0
             ],
             "style": "",
             "comment": ""
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "o114",
              0
             ],
             "destination": [
              "o115",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o114",
              0
             ],
             "destination": [
              "o116",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o116",
              0
             ],
             "destination": [
              "o117",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o115",
              0
             ],
             "destination": [
              "o118",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o118",
              0
             ],
             "destination": [
              "o119",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o119",
              0
             ],
             "destination": [
              "o120",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o117",
              0
             ],
             "destination": [
              "o121",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o121",
              0
             ],
             "destination": [
              "o122",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o122",
              0
             ],
             "destination": [
              "o123",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o120",
              0
             ],
             "destination": [
              "o124",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o120",
              0
             ],
             "destination": [
              "o124",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o123",
              0
             ],
             "destination": [
              "o125",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o123",
              0
             ],
             "destination": [
              "o125",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o124",
              0
             ],
             "destination": [
              "o126",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o125",
              0
             ],
             "destination": [
              "o126",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o126",
              0
             ],
             "destination": [
              "o127",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o127",
              0
             ],
             "destination": [
              "ms_p9_mm",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p9_mm",
              0
             ],
             "destination": [
              "ms_p9_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p9_r",
              0
             ],
             "destination": [
              "ms_p9_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p9_min",
              0
             ],
             "destination": [
              "ms_p9_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p9_mm",
              1
             ],
             "destination": [
              "ms_p9_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p9_r",
              0
             ],
             "destination": [
              "ms_p9_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p9_max",
              0
             ],
             "destination": [
              "ms_p9_maxs",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_resetr_10",
              0
             ],
             "destination": [
              "au_a_click_10",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_click_10",
              0
             ],
             "destination": [
              "ms_p9_mm",
              1
             ],
             "midpoints": [
              232.0,
              448.0,
              172.0,
              448.0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
              0
             ],
             "destination": [
              "o118",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
              0
             ],
             "destination": [
              "o121",
              0
             ],
             "midpoints": [
              30.0,
              184.0,
              142.0,
              184.0
             ]
            }
           }
          ]
         }
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "p_p10",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          614.0,
          64.0,
          51.0,
          22.0
         ],
         "text": "p p10",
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
           432.0,
           590.0
          ],
          "boxes": [
           {
            "box": {
             "id": "o128",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              60.0,
              64.0,
              91.6,
              22.0
             ],
             "text": "phasor~ 1100"
            }
           },
           {
            "box": {
             "id": "o130",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              146.0,
              108.0,
              62.6,
              22.0
             ],
             "text": "+~ 0.25"
            }
           },
           {
            "box": {
             "id": "o131",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              154.0,
              152.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "o135",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              196.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o136",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o137",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              284.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o139",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              328.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o140",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              112.0,
              372.0,
              40.0,
              22.0
             ],
             "text": "+~"
            }
           },
           {
            "box": {
             "id": "o138",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              284.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o134",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o133",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              196.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o132",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              152.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o141",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              112.0,
              416.0,
              51.0,
              22.0
             ],
             "text": "sqrt~"
            }
           },
           {
            "box": {
             "id": "ms_p10_mm",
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
              120.0,
              460.0,
              62.6,
              22.0
             ],
             "text": "minmax~"
            }
           },
           {
            "box": {
             "id": "ms_p10_min",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              120.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p10_mins",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              120.0,
              548.0,
              74.2,
              22.0
             ],
             "text": "s p10_min"
            }
           },
           {
            "box": {
             "id": "ms_p10_r",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              338.0,
              460.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
            }
           },
           {
            "box": {
             "id": "ms_p10_max",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              338.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_p10_maxs",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              338.0,
              548.0,
              74.2,
              22.0
             ],
             "text": "s p10_max"
            }
           },
           {
            "box": {
             "id": "o129",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              60.0,
              108.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "au_a_click_11",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              224.0,
              108.0,
              56.8,
              22.0
             ],
             "text": "click~"
            }
           },
           {
            "box": {
             "id": "au_a_resetr_11",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              224.0,
              64.0,
              74.2,
              22.0
             ],
             "text": "r a_reset"
            }
           },
           {
            "box": {
             "id": "in_0",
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
              22.0
             ],
             "style": "",
             "comment": ""
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "o128",
              0
             ],
             "destination": [
              "o129",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o128",
              0
             ],
             "destination": [
              "o130",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o130",
              0
             ],
             "destination": [
              "o131",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o129",
              0
             ],
             "destination": [
              "o132",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o132",
              0
             ],
             "destination": [
              "o133",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o133",
              0
             ],
             "destination": [
              "o134",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o131",
              0
             ],
             "destination": [
              "o135",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o135",
              0
             ],
             "destination": [
              "o136",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o136",
              0
             ],
             "destination": [
              "o137",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o134",
              0
             ],
             "destination": [
              "o138",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o134",
              0
             ],
             "destination": [
              "o138",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o137",
              0
             ],
             "destination": [
              "o139",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o137",
              0
             ],
             "destination": [
              "o139",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o138",
              0
             ],
             "destination": [
              "o140",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o139",
              0
             ],
             "destination": [
              "o140",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o140",
              0
             ],
             "destination": [
              "o141",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o141",
              0
             ],
             "destination": [
              "ms_p10_mm",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p10_mm",
              0
             ],
             "destination": [
              "ms_p10_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p10_r",
              0
             ],
             "destination": [
              "ms_p10_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p10_min",
              0
             ],
             "destination": [
              "ms_p10_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p10_mm",
              1
             ],
             "destination": [
              "ms_p10_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p10_r",
              0
             ],
             "destination": [
              "ms_p10_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_p10_max",
              0
             ],
             "destination": [
              "ms_p10_maxs",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_resetr_11",
              0
             ],
             "destination": [
              "au_a_click_11",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_click_11",
              0
             ],
             "destination": [
              "ms_p10_mm",
              1
             ],
             "midpoints": [
              234.0,
              448.0,
              174.0,
              448.0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
              0
             ],
             "destination": [
              "o132",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
              0
             ],
             "destination": [
              "o135",
              0
             ],
             "midpoints": [
              30.0,
              184.0,
              142.0,
              184.0
             ]
            }
           }
          ]
         }
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "p_q220",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          680.0,
          64.0,
          58.0,
          22.0
         ],
         "text": "p q220",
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
           436.0,
           590.0
          ],
          "boxes": [
           {
            "box": {
             "id": "o142",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              64.0,
              85.8,
              22.0
             ],
             "text": "phasor~ 220"
            }
           },
           {
            "box": {
             "id": "o143",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              108.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "o146",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              152.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o147",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              196.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o148",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o152",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              38.0,
              284.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o154",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              110.0,
              372.0,
              40.0,
              22.0
             ],
             "text": "+~"
            }
           },
           {
            "box": {
             "id": "o153",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              328.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o151",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              284.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o150",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              240.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
            }
           },
           {
            "box": {
             "id": "o149",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              132.0,
              196.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "id": "o145",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              152.0,
              152.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
           {
            "box": {
             "id": "o155",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              110.0,
              416.0,
              51.0,
              22.0
             ],
             "text": "sqrt~"
            }
           },
           {
            "box": {
             "id": "ms_q220_mm",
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
              118.0,
              460.0,
              62.6,
              22.0
             ],
             "text": "minmax~"
            }
           },
           {
            "box": {
             "id": "ms_q220_min",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              118.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_q220_mins",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              118.0,
              548.0,
              80.0,
              22.0
             ],
             "text": "s q220_min"
            }
           },
           {
            "box": {
             "id": "ms_q220_r",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              460.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
            }
           },
           {
            "box": {
             "id": "ms_q220_max",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              336.0,
              504.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_q220_maxs",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              336.0,
              548.0,
              80.0,
              22.0
             ],
             "text": "s q220_max"
            }
           },
           {
            "box": {
             "id": "o144",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              144.0,
              108.0,
              62.6,
              22.0
             ],
             "text": "+~ 0.25"
            }
           },
           {
            "box": {
             "id": "au_a_click_12",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              108.0,
              56.8,
              22.0
             ],
             "text": "click~"
            }
           },
           {
            "box": {
             "id": "au_a_resetr_12",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              222.0,
              64.0,
              74.2,
              22.0
             ],
             "text": "r a_reset"
            }
           },
           {
            "box": {
             "id": "in_0",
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
              22.0
             ],
             "style": "",
             "comment": ""
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "source": [
              "o142",
              0
             ],
             "destination": [
              "o143",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o142",
              0
             ],
             "destination": [
              "o144",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o144",
              0
             ],
             "destination": [
              "o145",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o143",
              0
             ],
             "destination": [
              "o146",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o146",
              0
             ],
             "destination": [
              "o147",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o147",
              0
             ],
             "destination": [
              "o148",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o145",
              0
             ],
             "destination": [
              "o149",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o149",
              0
             ],
             "destination": [
              "o150",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o150",
              0
             ],
             "destination": [
              "o151",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o148",
              0
             ],
             "destination": [
              "o152",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o148",
              0
             ],
             "destination": [
              "o152",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o151",
              0
             ],
             "destination": [
              "o153",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o151",
              0
             ],
             "destination": [
              "o153",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o152",
              0
             ],
             "destination": [
              "o154",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o153",
              0
             ],
             "destination": [
              "o154",
              1
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o154",
              0
             ],
             "destination": [
              "o155",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o155",
              0
             ],
             "destination": [
              "ms_q220_mm",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_q220_mm",
              0
             ],
             "destination": [
              "ms_q220_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_q220_r",
              0
             ],
             "destination": [
              "ms_q220_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_q220_min",
              0
             ],
             "destination": [
              "ms_q220_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_q220_mm",
              1
             ],
             "destination": [
              "ms_q220_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_q220_r",
              0
             ],
             "destination": [
              "ms_q220_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_q220_max",
              0
             ],
             "destination": [
              "ms_q220_maxs",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_resetr_12",
              0
             ],
             "destination": [
              "au_a_click_12",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "au_a_click_12",
              0
             ],
             "destination": [
              "ms_q220_mm",
              1
             ],
             "midpoints": [
              232.0,
              448.0,
              172.0,
              448.0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
              0
             ],
             "destination": [
              "o146",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in_0",
              0
             ],
             "destination": [
              "o149",
              0
             ],
             "midpoints": [
              30.0,
              184.0,
              142.0,
              184.0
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
          "rin157",
          0
         ],
         "destination": [
          "snd_freq",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rc_freq",
          0
         ],
         "destination": [
          "o159",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rin161",
          0
         ],
         "destination": [
          "snd_g1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rc_g1",
          0
         ],
         "destination": [
          "o163",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rin165",
          0
         ],
         "destination": [
          "snd_f2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rc_f2",
          0
         ],
         "destination": [
          "o167",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rin169",
          0
         ],
         "destination": [
          "snd_f3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rc_f3",
          0
         ],
         "destination": [
          "o171",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rin173",
          0
         ],
         "destination": [
          "snd_mute",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rc_mute",
          0
         ],
         "destination": [
          "o175",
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
       },
       {
        "patchline": {
         "source": [
          "o1",
          0
         ],
         "destination": [
          "p_left",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "o1",
          1
         ],
         "destination": [
          "p_right",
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
          "p_p1",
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
          "p_p2",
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
          "p_p3",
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
          "p_p4",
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
          "p_p5",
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
          "p_p6",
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
          "p_p7",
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
          "p_p8",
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
          "p_p9",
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
          "p_p10",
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
          "p_q220",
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
      3854.0,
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
      7
     ],
     "destination": [
      "tg_step2_a6",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      8
     ],
     "destination": [
      "tg_step2_a7",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      9
     ],
     "destination": [
      "tg_step2_a8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      10
     ],
     "destination": [
      "tg_step2_a9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      11
     ],
     "destination": [
      "tg_step2_a10",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      12
     ],
     "destination": [
      "tg_step2_a11",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      13
     ],
     "destination": [
      "tg_step2_a12",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      14
     ],
     "destination": [
      "tg_step2_a13",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      15
     ],
     "destination": [
      "tg_step2_a14",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      16
     ],
     "destination": [
      "tg_step2_a15",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      17
     ],
     "destination": [
      "tg_step2_a16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      18
     ],
     "destination": [
      "tg_step2_a17",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      19
     ],
     "destination": [
      "tg_step2_a18",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step2",
      20
     ],
     "destination": [
      "tg_step2_a19",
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
      "tg_step2_a6",
      0
     ],
     "destination": [
      "step2_a6",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step2_a7",
      0
     ],
     "destination": [
      "step2_a7",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step2_a8",
      0
     ],
     "destination": [
      "step2_a8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step2_a9",
      0
     ],
     "destination": [
      "step2_a9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step2_a10",
      0
     ],
     "destination": [
      "step2_a10",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step2_a11",
      0
     ],
     "destination": [
      "step2_a11",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step2_a12",
      0
     ],
     "destination": [
      "step2_a12",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step2_a13",
      0
     ],
     "destination": [
      "step2_a13",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step2_a14",
      0
     ],
     "destination": [
      "step2_a14",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step2_a15",
      0
     ],
     "destination": [
      "step2_a15",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step2_a16",
      0
     ],
     "destination": [
      "step2_a16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step2_a17",
      0
     ],
     "destination": [
      "step2_a17",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step2_a18",
      0
     ],
     "destination": [
      "step2_a18",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step2_a19",
      0
     ],
     "destination": [
      "step2_a19",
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
      "tg_step7_a0",
      0
     ],
     "destination": [
      "step7_a0",
      0
     ]
    }
   }
  ]
 }
}