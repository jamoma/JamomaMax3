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
       757.0,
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
          376.0,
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
          376.0,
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
          376.0,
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
          582.0,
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
          376.0,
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
          494.0,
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
          376.0,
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
          558.0,
          380.0,
          68.4,
          22.0
         ],
         "text": "s sf_msg"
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
          558.0,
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
          376.0,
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
          400.0,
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
      108.0,
      253.6,
      22.0
     ],
     "text": "p nothing_plays_when_the_patcher_opens",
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
       776.0,
       414.0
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
          364.0,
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
          74.0,
          364.0,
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
          118.0,
          364.0,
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
          162.0,
          364.0,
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
          206.0,
          364.0,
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
          380.0,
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
          380.0,
          116.0,
          375.8,
          22.0
         ],
         "text": "s soundfile~_basic_nothing_plays_when_the_patcher_opens_begin"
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
          290.0,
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
          20.0,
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
          202.0,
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
          250.0,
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
         "id": "w1_why",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          104.0,
          204.0,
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
         "numoutlets": 5,
         "outlettype": [
          "",
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          248.0,
          172.0,
          22.0
         ],
         "text": "t b b b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_left",
         "maxclass": "newobj",
         "text": "p watch_left",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          172.0,
          292.0,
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
           282.0,
           166.0
          ],
          "boxes": [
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
              20.0,
              72.0,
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
               540.0,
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
                  144.0,
                  72.0,
                  375.8,
                  22.0
                 ],
                 "text": "r soundfile~_basic_nothing_plays_when_the_patcher_opens_begin"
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
                  144.0,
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
              148.0,
              72.0,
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
               540.0,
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
                  144.0,
                  72.0,
                  375.8,
                  22.0
                 ],
                 "text": "r soundfile~_basic_nothing_plays_when_the_patcher_opens_begin"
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
                  144.0,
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
              148.0,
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
              148.0,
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
              "p_watch_left_min",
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
              "p_watch_left_max",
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
         "id": "p_watch_right",
         "maxclass": "newobj",
         "text": "p watch_right",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          64.0,
          292.0,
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
             "id": "p_watch_right_min",
             "maxclass": "newobj",
             "text": "p watch_right_min",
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
               544.0,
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
                 "text": "r right_min"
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
                  375.8,
                  22.0
                 ],
                 "text": "r soundfile~_basic_nothing_plays_when_the_patcher_opens_begin"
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
             "id": "p_watch_right_max",
             "maxclass": "newobj",
             "text": "p watch_right_max",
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
               544.0,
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
                 "text": "r right_max"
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
                  375.8,
                  22.0
                 ],
                 "text": "r soundfile~_basic_nothing_plays_when_the_patcher_opens_begin"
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
              "p_watch_right_min",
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
              "p_watch_right_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_right_min",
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
              "p_watch_right_max",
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
          "p_watch_left",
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
          "p_watch_left",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_left",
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
          "p_watch_left",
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
          2
         ],
         "destination": [
          "p_watch_right",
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
          "p_watch_right",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_right",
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
          "p_watch_right",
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
     "id": "step1_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      291.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/silent_at_the_start_left_min"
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
      619.7,
      291.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/silent_at_the_start_left_max"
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
      46.5,
      196.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/silent_at_the_start_right_min"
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
      619.7,
      196.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/silent_at_the_start_right_max"
    }
   },
   {
    "box": {
     "id": "step2",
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
      350.0,
      238.4,
      22.0
     ],
     "text": "p a_file_that_is_loaded_does_not_play",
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
       890.0,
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
          20.0,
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
          90.0,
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
          134.0,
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
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          72.0,
          500.0,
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
          500.0,
          116.0,
          370.0,
          22.0
         ],
         "text": "s soundfile~_basic_a_file_that_is_loaded_does_not_play_begin"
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
          402.0,
          160.0,
          68.4,
          22.0
         ],
         "text": "s s_path"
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
          348.0,
          116.0,
          138.0,
          22.0
         ],
         "text": "jamoma_test_tone.wav"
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
          268.0,
          160.0,
          126.4,
          20.0
         ],
         "text": "the file is opened"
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
          96.4,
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
          202.0,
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
          176.0,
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
          176.0,
          408.0,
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
           534.0,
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
              144.0,
              72.0,
              370.0,
              22.0
             ],
             "text": "r soundfile~_basic_a_file_that_is_loaded_does_not_play_begin"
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
              144.0,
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
          48.0,
          408.0,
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
           534.0,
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
              144.0,
              72.0,
              370.0,
              22.0
             ],
             "text": "r soundfile~_basic_a_file_that_is_loaded_does_not_play_begin"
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
              144.0,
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
     "id": "step2_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      438.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/loaded_but_silent_left_min"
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
      619.7,
      438.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/loaded_but_silent_left_max"
    }
   },
   {
    "box": {
     "id": "step3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      497.0,
      86.8,
      22.0
     ],
     "text": "p play_looped",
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
       420.0,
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
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          72.0,
          332.0,
          22.0
         ],
         "text": "t b 1 1"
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
          332.0,
          116.0,
          68.4,
          22.0
         ],
         "text": "s s_loop"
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
          114.0,
          116.0,
          68.4,
          22.0
         ],
         "text": "s s_play"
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
         "text": "delay 6000"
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
          198.0,
          116.0,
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
      541.0,
      118.0,
      22.0
     ],
     "text": "p tones",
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
       610.0,
       414.0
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
          42.0,
          364.0,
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
          96.0,
          364.0,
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
          140.0,
          364.0,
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
          184.0,
          364.0,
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
          228.0,
          364.0,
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
          272.0,
          364.0,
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
          316.0,
          364.0,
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
          392.0,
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
          394.0,
          116.0,
          196.0,
          22.0
         ],
         "text": "s soundfile~_basic_tones_begin"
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
          304.0,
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
          20.0,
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
          216.0,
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
          250.0,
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
         "id": "w1_why",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          104.0,
          204.0,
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
          42.0,
          248.0,
          264.0,
          22.0
         ],
         "text": "t b b b b b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_l440",
         "maxclass": "newobj",
         "text": "p watch_l440",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          286.0,
          320.0,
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
           282.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_l440_max",
             "maxclass": "newobj",
             "text": "p watch_l440_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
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
               360.0,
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
                  80.0,
                  22.0
                 ],
                 "text": "r l440_max"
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
                  144.0,
                  72.0,
                  196.0,
                  22.0
                 ],
                 "text": "r soundfile~_basic_tones_begin"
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
                  144.0,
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
                 "text": "< 0.02"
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
             "id": "p_watch_l440_min",
             "maxclass": "newobj",
             "text": "p watch_l440_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              148.0,
              72.0,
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
               360.0,
               298.0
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
                  80.0,
                  22.0
                 ],
                 "text": "r l440_min"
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
                  144.0,
                  72.0,
                  196.0,
                  22.0
                 ],
                 "text": "r soundfile~_basic_tones_begin"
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
                  144.0,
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
                 "text": "> 0.1"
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
                  248.0,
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
                  "c1_0",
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
              148.0,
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
              148.0,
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
              "p_watch_l440_max",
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
              "p_watch_l440_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_l440_max",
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
              "p_watch_l440_min",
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
         "id": "p_watch_l880",
         "maxclass": "newobj",
         "text": "p watch_l880",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          184.0,
          320.0,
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
           282.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_l880_min",
             "maxclass": "newobj",
             "text": "p watch_l880_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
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
               360.0,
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
                  80.0,
                  22.0
                 ],
                 "text": "r l880_min"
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
                  144.0,
                  72.0,
                  196.0,
                  22.0
                 ],
                 "text": "r soundfile~_basic_tones_begin"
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
                  144.0,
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
                  56.8,
                  22.0
                 ],
                 "text": "< 0.02"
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
             "id": "p_watch_l880_max",
             "maxclass": "newobj",
             "text": "p watch_l880_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              148.0,
              72.0,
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
               360.0,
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
                  80.0,
                  22.0
                 ],
                 "text": "r l880_max"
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
                  144.0,
                  72.0,
                  196.0,
                  22.0
                 ],
                 "text": "r soundfile~_basic_tones_begin"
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
                  144.0,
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
                  56.8,
                  22.0
                 ],
                 "text": "< 0.02"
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
              148.0,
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
              148.0,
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
              "p_watch_l880_min",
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
              "p_watch_l880_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_l880_min",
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
              "p_watch_l880_max",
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
         "id": "p_watch_r880",
         "maxclass": "newobj",
         "text": "p watch_r880",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          82.0,
          320.0,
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
           282.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_r880_max",
             "maxclass": "newobj",
             "text": "p watch_r880_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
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
               360.0,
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
                  48.0,
                  116.0,
                  80.0,
                  22.0
                 ],
                 "text": "r r880_max"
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
                  144.0,
                  72.0,
                  196.0,
                  22.0
                 ],
                 "text": "r soundfile~_basic_tones_begin"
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
                  144.0,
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
                  62.6,
                  22.0
                 ],
                 "text": "- 0.125"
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
                  56.8,
                  22.0
                 ],
                 "text": "< 0.02"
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
             "id": "p_watch_r880_min",
             "maxclass": "newobj",
             "text": "p watch_r880_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              148.0,
              72.0,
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
               360.0,
               298.0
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
                  48.0,
                  116.0,
                  80.0,
                  22.0
                 ],
                 "text": "r r880_min"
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
                  144.0,
                  72.0,
                  196.0,
                  22.0
                 ],
                 "text": "r soundfile~_basic_tones_begin"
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
                  144.0,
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
                  56.8,
                  22.0
                 ],
                 "text": "> 0.05"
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
                  248.0,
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
                  "c5_0",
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
              148.0,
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
              148.0,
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
              "p_watch_r880_max",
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
              "p_watch_r880_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_r880_max",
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
              "p_watch_r880_min",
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
          "p_watch_l440",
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
          "p_watch_l440",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_l440",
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
          "p_watch_l440",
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
          4
         ],
         "destination": [
          "p_watch_l880",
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
          "p_watch_l880",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_l880",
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
          "p_watch_l880",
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
          2
         ],
         "destination": [
          "p_watch_r880",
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
          "p_watch_r880",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_r880",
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
          "p_watch_r880",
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
     "id": "step4_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      819.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/left_is_440_hz_peak"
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
      619.7,
      819.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/left_is_440_hz_stays"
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
      46.5,
      724.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/left_has_no_880_hz_min"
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
      619.7,
      724.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/left_has_no_880_hz_max"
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
      46.5,
      629.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/right_is_880_hz_peak"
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
      619.7,
      629.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/right_is_880_hz_stays"
    }
   },
   {
    "box": {
     "id": "step5",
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
      878.0,
      62.0,
      22.0
     ],
     "text": "p returns",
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
       484.0,
       298.0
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
          248.0,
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
          248.0,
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
          248.0,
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
          256.0,
          116.0,
          207.6,
          22.0
         ],
         "text": "s soundfile~_basic_returns_begin"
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
         "text": "delay 400"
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
          138.0,
          20.0
         ],
         "text": "the position arrives"
        }
       },
       {
        "box": {
         "id": "t1",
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
          160.0,
          220.0,
          22.0
         ],
         "text": "t b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_zzsf_status_abs",
         "maxclass": "newobj",
         "text": "p watch_zzsf_status_abs",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          222.0,
          204.0,
          159.79999999999998,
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
           412.0,
           298.0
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
              120.6,
              22.0
             ],
             "text": "r zzsf_status_abs"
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
              50.0,
              160.0,
              74.2,
              22.0
             ],
             "text": "float -1."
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
              184.0,
              72.0,
              207.6,
              22.0
             ],
             "text": "r soundfile~_basic_returns_begin"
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
              184.0,
              116.0,
              40.0,
              22.0
             ],
             "text": "-1."
            }
           },
           {
            "box": {
             "id": "c0_0",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              50.0,
              204.0,
              201.8,
              22.0
             ],
             "text": "expr ($f1 >= 0.) && ($f1 <= 1.)"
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
              50.0,
              248.0,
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
              "in",
              0
             ],
             "destination": [
              "h0_0",
              0
             ],
             "midpoints": [
              30.0,
              148.0,
              60.0,
              148.0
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
         "id": "p_watch_zzsf_status_rel",
         "maxclass": "newobj",
         "text": "p watch_zzsf_status_rel",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          48.0,
          204.0,
          159.79999999999998,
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
           412.0,
           298.0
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
              120.6,
              22.0
             ],
             "text": "r zzsf_status_rel"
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
              50.0,
              160.0,
              74.2,
              22.0
             ],
             "text": "float -1."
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
              184.0,
              72.0,
              207.6,
              22.0
             ],
             "text": "r soundfile~_basic_returns_begin"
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
              184.0,
              116.0,
              40.0,
              22.0
             ],
             "text": "-1."
            }
           },
           {
            "box": {
             "id": "c1_0",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              50.0,
              204.0,
              201.8,
              22.0
             ],
             "text": "expr ($f1 >= 0.) && ($f1 <= 1.)"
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
              50.0,
              248.0,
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
              "in",
              0
             ],
             "destination": [
              "h1_0",
              0
             ],
             "midpoints": [
              30.0,
              148.0,
              60.0,
              148.0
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
          "t1",
          2
         ],
         "destination": [
          "p_watch_zzsf_status_abs",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_zzsf_status_abs",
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
          "t1",
          1
         ],
         "destination": [
          "p_watch_zzsf_status_rel",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_zzsf_status_rel",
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
     "id": "step5_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      1061.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/absolute_time_is_inside_the_file"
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
      46.5,
      966.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/relative_time_is_inside_the_file"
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
      1120.0,
      210.2,
      22.0
     ],
     "text": "p double_speed_doubles_the_pitch",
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
       889.0,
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
          20.0,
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
          80.0,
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
          124.0,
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
          170.0,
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
          212.0,
          452.0,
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
          256.0,
          452.0,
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
          300.0,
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
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          72.0,
          528.0,
          22.0
         ],
         "text": "t b 2. b"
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
          528.0,
          116.0,
          341.0,
          22.0
         ],
         "text": "s soundfile~_basic_double_speed_doubles_the_pitch_begin"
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
          274.5,
          116.0,
          74.2,
          22.0
         ],
         "text": "s s_speed"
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
         "text": "delay 6000"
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
          394.0,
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
          96.4,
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
          210.0,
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
          272.0,
          22.0
         ],
         "text": "t b b b b b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_l880",
         "maxclass": "newobj",
         "text": "p watch_l880",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          272.0,
          408.0,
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
           282.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_l880_max",
             "maxclass": "newobj",
             "text": "p watch_l880_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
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
               505.0,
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
                  80.0,
                  22.0
                 ],
                 "text": "r l880_max"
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
                  144.0,
                  72.0,
                  341.0,
                  22.0
                 ],
                 "text": "r soundfile~_basic_double_speed_doubles_the_pitch_begin"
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
                  144.0,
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
                 "text": "< 0.04"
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
             "id": "p_watch_l880_min",
             "maxclass": "newobj",
             "text": "p watch_l880_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              148.0,
              72.0,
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
               505.0,
               298.0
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
                  80.0,
                  22.0
                 ],
                 "text": "r l880_min"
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
                  144.0,
                  72.0,
                  341.0,
                  22.0
                 ],
                 "text": "r soundfile~_basic_double_speed_doubles_the_pitch_begin"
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
                  144.0,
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
                 "text": "> 0.1"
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
                  248.0,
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
                  "c1_0",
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
              148.0,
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
              148.0,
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
              "p_watch_l880_max",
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
              "p_watch_l880_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_l880_max",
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
              "p_watch_l880_min",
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
         "id": "p_watch_l440",
         "maxclass": "newobj",
         "text": "p watch_l440",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          170.0,
          408.0,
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
           282.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_l440_min",
             "maxclass": "newobj",
             "text": "p watch_l440_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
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
               505.0,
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
                  80.0,
                  22.0
                 ],
                 "text": "r l440_min"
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
                  144.0,
                  72.0,
                  341.0,
                  22.0
                 ],
                 "text": "r soundfile~_basic_double_speed_doubles_the_pitch_begin"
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
                  144.0,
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
                  56.8,
                  22.0
                 ],
                 "text": "< 0.02"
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
             "id": "p_watch_l440_max",
             "maxclass": "newobj",
             "text": "p watch_l440_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              148.0,
              72.0,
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
               505.0,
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
                  80.0,
                  22.0
                 ],
                 "text": "r l440_max"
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
                  144.0,
                  72.0,
                  341.0,
                  22.0
                 ],
                 "text": "r soundfile~_basic_double_speed_doubles_the_pitch_begin"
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
                  144.0,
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
                  56.8,
                  22.0
                 ],
                 "text": "< 0.02"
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
              148.0,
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
              148.0,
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
              "p_watch_l440_min",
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
              "p_watch_l440_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_l440_min",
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
              "p_watch_l440_max",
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
         "id": "p_watch_r1760",
         "maxclass": "newobj",
         "text": "p watch_r1760",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          62.0,
          408.0,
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
             "id": "p_watch_r1760_max",
             "maxclass": "newobj",
             "text": "p watch_r1760_max",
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
               509.0,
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
                  48.0,
                  116.0,
                  85.8,
                  22.0
                 ],
                 "text": "r r1760_max"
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
                  148.0,
                  72.0,
                  341.0,
                  22.0
                 ],
                 "text": "r soundfile~_basic_double_speed_doubles_the_pitch_begin"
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
                  62.6,
                  22.0
                 ],
                 "text": "- 0.125"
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
                  56.8,
                  22.0
                 ],
                 "text": "< 0.02"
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
             "id": "p_watch_r1760_min",
             "maxclass": "newobj",
             "text": "p watch_r1760_min",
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
               509.0,
               298.0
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
                  48.0,
                  116.0,
                  85.8,
                  22.0
                 ],
                 "text": "r r1760_min"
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
                  148.0,
                  72.0,
                  341.0,
                  22.0
                 ],
                 "text": "r soundfile~_basic_double_speed_doubles_the_pitch_begin"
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
                  56.8,
                  22.0
                 ],
                 "text": "> 0.05"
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
                  248.0,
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
                  "c5_0",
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
              "p_watch_r1760_max",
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
              "p_watch_r1760_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_r1760_max",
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
              "p_watch_r1760_min",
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
          "p_watch_l880",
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
          "p_watch_l880",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_l880",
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
          "p_watch_l880",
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
          "p_watch_l440",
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
          "p_watch_l440",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_l440",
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
          "p_watch_l440",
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
          "p_watch_r1760",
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
          "p_watch_r1760",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_r1760",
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
          "p_watch_r1760",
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
     "id": "step6_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      1683.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/left_is_880_hz_at_speed_2_peak"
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
      46.5,
      1588.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/left_is_880_hz_at_speed_2_stays"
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
      46.5,
      1493.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/nothing_at_440_hz_at_speed_2_min"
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
      46.5,
      1398.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/nothing_at_440_hz_at_speed_2_max"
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
      46.5,
      1303.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/right_is_1760_hz_at_speed_2_peak"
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
      46.5,
      1208.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/right_is_1760_hz_at_speed_2_stays"
    }
   },
   {
    "box": {
     "id": "step7",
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
      1742.0,
      104.4,
      22.0
     ],
     "text": "p speed_1_again",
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
       782.0,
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
          20.0,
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
          90.0,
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
          134.0,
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
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          72.0,
          520.0,
          22.0
         ],
         "text": "t b 1. b"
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
          520.0,
          116.0,
          242.4,
          22.0
         ],
         "text": "s soundfile~_basic_speed_1_again_begin"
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
          270.5,
          116.0,
          74.2,
          22.0
         ],
         "text": "s s_speed"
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
         "text": "delay 6000"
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
          386.0,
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
          96.4,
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
          202.0,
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
          176.0,
          22.0
         ],
         "text": "t b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_l440_max",
         "maxclass": "newobj",
         "text": "p watch_l440_max",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          176.0,
          408.0,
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
           406.0,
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
              80.0,
              22.0
             ],
             "text": "r l440_max"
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
              144.0,
              72.0,
              242.4,
              22.0
             ],
             "text": "r soundfile~_basic_speed_1_again_begin"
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
              144.0,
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
             "text": "< 0.02"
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
         "id": "p_watch_l440_min",
         "maxclass": "newobj",
         "text": "p watch_l440_min",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          48.0,
          408.0,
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
           406.0,
           298.0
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
              80.0,
              22.0
             ],
             "text": "r l440_min"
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
              144.0,
              72.0,
              242.4,
              22.0
             ],
             "text": "r soundfile~_basic_speed_1_again_begin"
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
              144.0,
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
             "text": "> 0.1"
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
              248.0,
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
              "c1_0",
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
          "p_watch_l440_max",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_l440_max",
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
          "p_watch_l440_min",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_l440_min",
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
     "id": "step7_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      1830.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/left_is_440_hz_again_peak"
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
      619.7,
      1830.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/left_is_440_hz_again_stays"
    }
   },
   {
    "box": {
     "id": "step8",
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
      1889.0,
      169.6,
      22.0
     ],
     "text": "p pause_through_file_direct",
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
       774.0,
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
          20.0,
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
          90.0,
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
          134.0,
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
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          72.0,
          440.0,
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
          442.0,
          116.0,
          312.0,
          22.0
         ],
         "text": "s soundfile~_basic_pause_through_file_direct_begin"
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
          402.0,
          160.0,
          80.0,
          22.0
         ],
         "text": "s s_direct"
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
          376.0,
          116.0,
          51.0,
          22.0
         ],
         "text": "pause"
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
         "text": "delay 600"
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
          268.0,
          160.0,
          126.4,
          20.0
         ],
         "text": "the playback stops"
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
          96.4,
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
          202.0,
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
          176.0,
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
          176.0,
          408.0,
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
           476.0,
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
              144.0,
              72.0,
              312.0,
              22.0
             ],
             "text": "r soundfile~_basic_pause_through_file_direct_begin"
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
              144.0,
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
          48.0,
          408.0,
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
           476.0,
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
              144.0,
              72.0,
              312.0,
              22.0
             ],
             "text": "r soundfile~_basic_pause_through_file_direct_begin"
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
              144.0,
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
     "id": "step8_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      1977.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/paused_is_silent_min"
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
      619.7,
      1977.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/paused_is_silent_max"
    }
   },
   {
    "box": {
     "id": "step9",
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
      2036.0,
      177.6,
      22.0
     ],
     "text": "p resume_through_file_direct",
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
       1026.0,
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
          20.0,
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
          90.0,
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
          134.0,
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
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          72.0,
          688.0,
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
          688.0,
          116.0,
          317.8,
          22.0
         ],
         "text": "s soundfile~_basic_resume_through_file_direct_begin"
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
          616.0,
          160.0,
          80.0,
          22.0
         ],
         "text": "s s_direct"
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
          616.0,
          116.0,
          56.8,
          22.0
         ],
         "text": "resume"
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
          555,
          22.0
         ],
         "text": "test.settle a l440_max 0.25 0.02 unused 0 1000000 unused 0 1000000 unused 0 1000000"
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
          96.4,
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
          202.0,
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
          176.0,
          22.0
         ],
         "text": "t b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_l440_max",
         "maxclass": "newobj",
         "text": "p watch_l440_max",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          176.0,
          408.0,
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
           482.0,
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
              80.0,
              22.0
             ],
             "text": "r l440_max"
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
              144.0,
              72.0,
              317.8,
              22.0
             ],
             "text": "r soundfile~_basic_resume_through_file_direct_begin"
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
              144.0,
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
             "text": "< 0.02"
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
         "id": "p_watch_l440_min",
         "maxclass": "newobj",
         "text": "p watch_l440_min",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          48.0,
          408.0,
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
           482.0,
           298.0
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
              80.0,
              22.0
             ],
             "text": "r l440_min"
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
              144.0,
              72.0,
              317.8,
              22.0
             ],
             "text": "r soundfile~_basic_resume_through_file_direct_begin"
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
              144.0,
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
             "text": "> 0.1"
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
              248.0,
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
              "c1_0",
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
          "p_watch_l440_max",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_l440_max",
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
          "p_watch_l440_min",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_l440_min",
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
     "id": "step9_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      2124.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/resumed_plays_again_peak"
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
      619.7,
      2124.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/resumed_plays_again_stays"
    }
   },
   {
    "box": {
     "id": "step10",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      2183.0,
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
       416.0,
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
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          72.0,
          328.0,
          22.0
         ],
         "text": "t b 0 0"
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
          328.0,
          116.0,
          68.4,
          22.0
         ],
         "text": "s s_loop"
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
          110.0,
          116.0,
          68.4,
          22.0
         ],
         "text": "s s_play"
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
         "text": "delay 300"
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
          194.0,
          116.0,
          126.4,
          20.0
         ],
         "text": "the playback stops"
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
     "id": "step11",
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
      2227.0,
      76.4,
      22.0
     ],
     "text": "p play_once",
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
       727.0,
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
          90.0,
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
          134.0,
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
          488.0,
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
          488.0,
          116.0,
          219.2,
          22.0
         ],
         "text": "s soundfile~_basic_play_once_begin"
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
          254.5,
          116.0,
          68.4,
          22.0
         ],
         "text": "s s_play"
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
          382.0,
          116.0,
          97.4,
          20.0
         ],
         "text": "the file ends"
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
          96.4,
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
          202.0,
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
          176.0,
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
          176.0,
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
           383.0,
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
              144.0,
              72.0,
              219.2,
              22.0
             ],
             "text": "r soundfile~_basic_play_once_begin"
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
              144.0,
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
          48.0,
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
           383.0,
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
              144.0,
              72.0,
              219.2,
              22.0
             ],
             "text": "r soundfile~_basic_play_once_begin"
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
              144.0,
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
     "id": "step11_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      2410.0,
      513.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/a_file_that_is_played_once_ends_in_silence_min",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step11_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      2315.0,
      513.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/a_file_that_is_played_once_ends_in_silence_max",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step12",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      2469.0,
      124.4,
      22.0
     ],
     "text": "p play_returns_to_0",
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
       234.0,
       254.0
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
          128.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzsf_play"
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
          69.0,
          116.0,
          78.0,
          22.0
         ],
         "text": "float -1."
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
          69.0,
          160.0,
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
          204.0,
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
          69.0,
          204.0,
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
          "h0_0",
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
     "id": "step12_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      2557.0,
      513.2,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/the_play_parameter_goes_back_to_0_at_the_end",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step13",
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
      2616.0,
      62.0,
      22.0
     ],
     "text": "p gain",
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
       1178.0,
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
          20.0,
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
          90.0,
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
          134.0,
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
         "numoutlets": 5,
         "outlettype": [
          "",
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          72.0,
          968.0,
          22.0
         ],
         "text": "t b -6. 1 1 b"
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
          968.0,
          116.0,
          190.2,
          22.0
         ],
         "text": "s soundfile~_basic_gain_begin"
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
          884.0,
          116.0,
          68.4,
          22.0
         ],
         "text": "s s_loop"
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
          800.0,
          116.0,
          68.4,
          22.0
         ],
         "text": "s s_play"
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
          716.0,
          116.0,
          68.4,
          22.0
         ],
         "text": "s s_gain"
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
          654,
          22.0
         ],
         "text": "test.settle a l440_max 0.12529680840681806 0.02 unused 0 1000000 unused 0 1000000 unused 0 1000000"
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
          96.4,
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
          202.0,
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
          176.0,
          22.0
         ],
         "text": "t b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_l440_max",
         "maxclass": "newobj",
         "text": "p watch_l440_max",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          176.0,
          408.0,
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
           354.0,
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
              80.0,
              22.0
             ],
             "text": "r l440_max"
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
              144.0,
              72.0,
              190.2,
              22.0
             ],
             "text": "r soundfile~_basic_gain_begin"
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
              144.0,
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
              143.8,
              22.0
             ],
             "text": "- 0.12529680840681806"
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
             "text": "< 0.02"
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
         "id": "p_watch_l440_min",
         "maxclass": "newobj",
         "text": "p watch_l440_min",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          48.0,
          408.0,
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
           354.0,
           298.0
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
              80.0,
              22.0
             ],
             "text": "r l440_min"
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
              144.0,
              72.0,
              190.2,
              22.0
             ],
             "text": "r soundfile~_basic_gain_begin"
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
              144.0,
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
              143.8,
              22.0
             ],
             "text": "> 0.05011872336272723"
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
              248.0,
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
              "c1_0",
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
          4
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
          3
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
          2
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
          1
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
          "p_watch_l440_max",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_l440_max",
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
          "p_watch_l440_min",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_l440_min",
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
     "id": "step13_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      2704.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/gain_minus_6_db_peak"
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
      619.7,
      2704.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/gain_minus_6_db_stays"
    }
   },
   {
    "box": {
     "id": "step14",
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
      2763.0,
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
       1010.0,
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
          90.0,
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
          134.0,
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
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          72.0,
          800.0,
          22.0
         ],
         "text": "t b 1 0. b"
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
          800.0,
          116.0,
          190.2,
          22.0
         ],
         "text": "s soundfile~_basic_mute_begin"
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
          716.0,
          116.0,
          68.4,
          22.0
         ],
         "text": "s s_gain"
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
          632.0,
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
          96.4,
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
          202.0,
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
          176.0,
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
          176.0,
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
           354.0,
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
              144.0,
              72.0,
              190.2,
              22.0
             ],
             "text": "r soundfile~_basic_mute_begin"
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
              144.0,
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
          48.0,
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
           354.0,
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
              144.0,
              72.0,
              190.2,
              22.0
             ],
             "text": "r soundfile~_basic_mute_begin"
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
              144.0,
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
     "id": "step14_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      2851.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/mute_silences_min"
    }
   },
   {
    "box": {
     "id": "step14_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      619.7,
      2851.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/mute_silences_max"
    }
   },
   {
    "box": {
     "id": "step15",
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
      2910.0,
      129.6,
      22.0
     ],
     "text": "p sound_before_none",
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
       986.0,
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
          20.0,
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
          90.0,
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
          134.0,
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
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          72.0,
          700.0,
          22.0
         ],
         "text": "t b 0 b"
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
          700.0,
          116.0,
          265.6,
          22.0
         ],
         "text": "s soundfile~_basic_sound_before_none_begin"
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
          616.0,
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
          555,
          22.0
         ],
         "text": "test.settle a l440_max 0.25 0.02 unused 0 1000000 unused 0 1000000 unused 0 1000000"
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
          96.4,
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
          202.0,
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
          176.0,
          22.0
         ],
         "text": "t b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_l440_max",
         "maxclass": "newobj",
         "text": "p watch_l440_max",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          176.0,
          408.0,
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
           430.0,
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
              80.0,
              22.0
             ],
             "text": "r l440_max"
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
              144.0,
              72.0,
              265.6,
              22.0
             ],
             "text": "r soundfile~_basic_sound_before_none_begin"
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
              144.0,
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
             "text": "< 0.02"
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
         "id": "p_watch_l440_min",
         "maxclass": "newobj",
         "text": "p watch_l440_min",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          48.0,
          408.0,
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
           430.0,
           298.0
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
              80.0,
              22.0
             ],
             "text": "r l440_min"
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
              144.0,
              72.0,
              265.6,
              22.0
             ],
             "text": "r soundfile~_basic_sound_before_none_begin"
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
              144.0,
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
             "text": "> 0.1"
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
              248.0,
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
              "c1_0",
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
          "p_watch_l440_max",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_l440_max",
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
          "p_watch_l440_min",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_l440_min",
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
     "id": "step15_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      3093.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/plays_before_the_path_is_none_peak"
    }
   },
   {
    "box": {
     "id": "step15_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      2998.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/plays_before_the_path_is_none_stays"
    }
   },
   {
    "box": {
     "id": "step16",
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
      3152.0,
      142.6,
      22.0
     ],
     "text": "p none_closes_the_file",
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
       741.0,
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
          20.0,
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
          90.0,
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
          134.0,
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
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          72.0,
          436.0,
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
          438.0,
          116.0,
          283.0,
          22.0
         ],
         "text": "s soundfile~_basic_none_closes_the_file_begin"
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
          402.0,
          160.0,
          68.4,
          22.0
         ],
         "text": "s s_path"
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
          378.0,
          116.0,
          45.2,
          22.0
         ],
         "text": "none"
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
          268.0,
          160.0,
          126.4,
          20.0
         ],
         "text": "the file is closed"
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
          96.4,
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
          202.0,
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
          176.0,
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
          176.0,
          408.0,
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
           447.0,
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
              144.0,
              72.0,
              283.0,
              22.0
             ],
             "text": "r soundfile~_basic_none_closes_the_file_begin"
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
              144.0,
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
          48.0,
          408.0,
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
           447.0,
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
              144.0,
              72.0,
              283.0,
              22.0
             ],
             "text": "r soundfile~_basic_none_closes_the_file_begin"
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
              144.0,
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
     "id": "step16_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      3335.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/a_path_of_none_closes_the_file_min"
    }
   },
   {
    "box": {
     "id": "step16_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      3240.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/a_path_of_none_closes_the_file_max"
    }
   },
   {
    "box": {
     "id": "step17",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      3394.0,
      83.0,
      22.0
     ],
     "text": "p none_again",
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
       400.0,
       330.0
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
         "id": "done",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          30.0,
          270.0,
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
          112.2,
          150.0,
          68.4,
          22.0
         ],
         "text": "s s_path"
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
          112.2,
          110.0,
          45.2,
          22.0
         ],
         "text": "none"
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
          30.0,
          190.0,
          74.2,
          22.0
         ],
         "text": "delay 300"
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
          207.6,
          20.0
         ],
         "text": "nothing is open: nothing happens"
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
     "id": "step18",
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
      3438.0,
      62.0,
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
       666.0,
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
          336.0,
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
          108.0,
          336.0,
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
          152.0,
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
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          72.0,
          444.0,
          22.0
         ],
         "text": "t b 3. 0 b"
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
          444.0,
          116.0,
          201.8,
          22.0
         ],
         "text": "s soundfile~_basic_preset_begin"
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
          360.0,
          116.0,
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
          270.0,
          116.0,
          74.2,
          22.0
         ],
         "text": "s s_speed"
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
          222.0,
          116.0,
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
          20.0,
          160.0,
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
          256.0,
          248.0,
          68.4,
          22.0
         ],
         "text": "s sf_msg"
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
          254.0,
          204.0,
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
          20.0,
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
          98.0,
          248.0,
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
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          248.0,
          62.6,
          22.0
         ],
         "text": "t b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_zzsf_speed",
         "maxclass": "newobj",
         "text": "p watch_zzsf_speed",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          198.0,
          292.0,
          126.8,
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
           376.0,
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
              91.6,
              22.0
             ],
             "text": "r zzsf_speed"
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
              154.0,
              72.0,
              201.8,
              22.0
             ],
             "text": "r soundfile~_basic_preset_begin"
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
              154.0,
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
             "text": "- 1.0"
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
         "id": "p_watch_zzsf_loop",
         "maxclass": "newobj",
         "text": "p watch_zzsf_loop",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          62.0,
          292.0,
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
           370.0,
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
             "text": "r zzsf_loop"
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
              201.8,
              22.0
             ],
             "text": "r soundfile~_basic_preset_begin"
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
          "t2",
          2
         ],
         "destination": [
          "p_watch_zzsf_speed",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_zzsf_speed",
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
          "t2",
          1
         ],
         "destination": [
          "p_watch_zzsf_loop",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_zzsf_loop",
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
     "id": "step18_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      46.5,
      3526.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/speed_is_in_the_namespace"
    }
   },
   {
    "box": {
     "id": "step18_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      619.7,
      3526.0,
      513.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/soundfile~/basic/loop_is_in_the_namespace"
    }
   },
   {
    "box": {
     "id": "step19",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      3585.0,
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
      3629.0,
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
      247.0,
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
      619.7,
      247.0,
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
      46.5,
      152.0,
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
      619.7,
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
      46.5,
      394.0,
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
      619.7,
      394.0,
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
      46.5,
      775.0,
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
      619.7,
      775.0,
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
      46.5,
      680.0,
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
      619.7,
      680.0,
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
      46.5,
      585.0,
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
      619.7,
      585.0,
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
      46.5,
      1017.0,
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
      46.5,
      922.0,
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
      1639.0,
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
      46.5,
      1544.0,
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
      46.5,
      1449.0,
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
      46.5,
      1354.0,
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
      46.5,
      1259.0,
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
      46.5,
      1164.0,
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
      46.5,
      1786.0,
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
      619.7,
      1786.0,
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
      46.5,
      1933.0,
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
      619.7,
      1933.0,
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
      46.5,
      2080.0,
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
      619.7,
      2080.0,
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
      46.5,
      2366.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step11_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      46.5,
      2271.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step12_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      46.5,
      2513.0,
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
      46.5,
      2660.0,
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
      619.7,
      2660.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step14_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      46.5,
      2807.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step14_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      619.7,
      2807.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step15_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      46.5,
      3049.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step15_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      46.5,
      2954.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step16_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      46.5,
      3291.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step16_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      46.5,
      3196.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step18_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      46.5,
      3482.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step18_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      619.7,
      3482.0,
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
      80.0,
      3703.0,
      70.0,
      22.0
     ],
     "patcher": {
      "rect": [
       100.0,
       100.0,
       1200.0,
       800.0
      ],
      "fileversion": 1,
      "boxes": [
       {
        "box": {
         "id": "o1",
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
          112.0,
          22.0
         ],
         "text": "soundfile~.model sf"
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
          832.0,
          20.0,
          56.0,
          22.0
         ],
         "text": "r a_reset"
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
          832.0,
          92.0,
          39.0,
          22.0
         ],
         "text": "click~"
        }
       },
       {
        "box": {
         "id": "p_relays",
         "maxclass": "newobj",
         "text": "p relays",
         "numinlets": 0,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          226.0,
          51.0,
          22.0
         ],
         "patcher": {
          "rect": [
           100.0,
           100.0,
           1200.0,
           800.0
          ],
          "fileversion": 1,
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
              566.0,
              62.6,
              22.0
             ],
             "text": "r a_dsp"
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
              654.0,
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
              654.0,
              85.8,
              22.0
             ],
             "text": "; dsp start"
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
              610.0,
              62.6,
              22.0
             ],
             "text": "sel 0 1"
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
              599.8,
              566.0,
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
              599.8,
              610.0,
              56.8,
              22.0
             ],
             "text": "count~"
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
              736.3999999999996,
              928.0,
              68.4,
              22.0
             ],
             "text": "r sf_msg"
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
              736.4,
              972.0,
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
                 "text": "j.view /sf"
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
             "id": "o61",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              20.0,
              760.0,
              85.8,
              22.0
             ],
             "text": "s zzsf_path"
            }
           },
           {
            "box": {
             "id": "rc_path",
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
              716.0,
              155.4,
              22.0
             ],
             "text": "j.receive /sf/file/path"
            }
           },
           {
            "box": {
             "id": "o65",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              393.4,
              760.0,
              85.8,
              22.0
             ],
             "text": "s zzsf_play"
            }
           },
           {
            "box": {
             "id": "rc_play",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 3,
             "outlettype": [
              "",
              "",
              ""
             ],
             "patching_rect": [
              393.4000000000001,
              716.0,
              155.4,
              22.0
             ],
             "text": "j.receive /sf/file/play"
            }
           },
           {
            "box": {
             "id": "o69",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              766.8,
              760.0,
              85.8,
              22.0
             ],
             "text": "s zzsf_loop"
            }
           },
           {
            "box": {
             "id": "rc_loop",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 3,
             "outlettype": [
              "",
              "",
              ""
             ],
             "patching_rect": [
              766.8000000000002,
              716.0,
              155.4,
              22.0
             ],
             "text": "j.receive /sf/file/loop"
            }
           },
           {
            "box": {
             "id": "o73",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              20.0,
              866.0,
              91.6,
              22.0
             ],
             "text": "s zzsf_speed"
            }
           },
           {
            "box": {
             "id": "rc_speed",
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
              822.0,
              132.2,
              22.0
             ],
             "text": "j.receive /sf/speed"
            }
           },
           {
            "box": {
             "id": "o77",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              381.8,
              866.0,
              97.4,
              22.0
             ],
             "text": "s zzsf_direct"
            }
           },
           {
            "box": {
             "id": "rc_direct",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 3,
             "outlettype": [
              "",
              "",
              ""
             ],
             "patching_rect": [
              381.7999999999997,
              822.0,
              167.0,
              22.0
             ],
             "text": "j.receive /sf/file/direct"
            }
           },
           {
            "box": {
             "id": "o81",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              772.6,
              866.0,
              85.8,
              22.0
             ],
             "text": "s zzsf_gain"
            }
           },
           {
            "box": {
             "id": "rc_gain",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 3,
             "outlettype": [
              "",
              "",
              ""
             ],
             "patching_rect": [
              772.5999999999999,
              822.0,
              161.2,
              22.0
             ],
             "text": "j.receive /sf/audio/gain"
            }
           },
           {
            "box": {
             "id": "o85",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              20.0,
              972.0,
              85.8,
              22.0
             ],
             "text": "s zzsf_mute"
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
              20.0,
              928.0,
              161.2,
              22.0
             ],
             "text": "j.receive /sf/audio/mute"
            }
           },
           {
            "box": {
             "id": "o87",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              227.2,
              972.0,
              120.6,
              22.0
             ],
             "text": "s zzsf_status_abs"
            }
           },
           {
            "box": {
             "id": "rc_status_abs",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 3,
             "outlettype": [
              "",
              "",
              ""
             ],
             "patching_rect": [
              227.19999999999982,
              928.0,
              207.6,
              22.0
             ],
             "text": "j.receive /sf/file/time/absolute"
            }
           },
           {
            "box": {
             "id": "o89",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              480.8,
              972.0,
              120.6,
              22.0
             ],
             "text": "s zzsf_status_rel"
            }
           },
           {
            "box": {
             "id": "rc_status_rel",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 3,
             "outlettype": [
              "",
              "",
              ""
             ],
             "patching_rect": [
              480.7999999999997,
              928.0,
              207.6,
              22.0
             ],
             "text": "j.receive /sf/file/time/relative"
            }
           },
           {
            "box": {
             "id": "rin59",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              828.2,
              566.0,
              68.4,
              22.0
             ],
             "text": "r s_path"
            }
           },
           {
            "box": {
             "id": "snd_path",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              828.2,
              610.0,
              138.0,
              22.0
             ],
             "text": "j.send /sf/file/path"
            }
           },
           {
            "box": {
             "id": "rin63",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              229.4000000000001,
              716.0,
              68.4,
              22.0
             ],
             "text": "r s_play"
            }
           },
           {
            "box": {
             "id": "snd_play",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              229.4,
              760.0,
              138.0,
              22.0
             ],
             "text": "j.send /sf/file/play"
            }
           },
           {
            "box": {
             "id": "rin67",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              616.8000000000002,
              716.0,
              68.4,
              22.0
             ],
             "text": "r s_loop"
            }
           },
           {
            "box": {
             "id": "snd_loop",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              616.8,
              760.0,
              138.0,
              22.0
             ],
             "text": "j.send /sf/file/loop"
            }
           },
           {
            "box": {
             "id": "rin71",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              988.2000000000003,
              716.0,
              74.2,
              22.0
             ],
             "text": "r s_speed"
            }
           },
           {
            "box": {
             "id": "snd_speed",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              988.2,
              760.0,
              114.8,
              22.0
             ],
             "text": "j.send /sf/speed"
            }
           },
           {
            "box": {
             "id": "rin75",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              218.19999999999982,
              822.0,
              80.0,
              22.0
             ],
             "text": "r s_direct"
            }
           },
           {
            "box": {
             "id": "snd_direct",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              218.2,
              866.0,
              149.6,
              22.0
             ],
             "text": "j.send /sf/file/direct"
            }
           },
           {
            "box": {
             "id": "rin79",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              618.7999999999997,
              822.0,
              68.4,
              22.0
             ],
             "text": "r s_gain"
            }
           },
           {
            "box": {
             "id": "snd_gain",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              618.8,
              866.0,
              143.8,
              22.0
             ],
             "text": "j.send /sf/audio/gain"
            }
           },
           {
            "box": {
             "id": "rin83",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              999.7999999999997,
              822.0,
              68.4,
              22.0
             ],
             "text": "r s_mute"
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
              999.8,
              866.0,
              143.8,
              22.0
             ],
             "text": "j.send /sf/audio/mute"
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
              714.0,
              566.0,
              74.2,
              22.0
             ],
             "text": "dspstate~"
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
              1014.0,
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
              "rin59",
              0
             ],
             "destination": [
              "snd_path",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "rc_path",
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
              "rin63",
              0
             ],
             "destination": [
              "snd_play",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "rc_play",
              0
             ],
             "destination": [
              "o65",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "rin67",
              0
             ],
             "destination": [
              "snd_loop",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "rc_loop",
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
              "rin71",
              0
             ],
             "destination": [
              "snd_speed",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "rc_speed",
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
              "rin75",
              0
             ],
             "destination": [
              "snd_direct",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "rc_direct",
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
              "rin79",
              0
             ],
             "destination": [
              "snd_gain",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "rc_gain",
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
              "rin83",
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
              "o85",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "rc_status_abs",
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
              "rc_status_rel",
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
         "id": "p_measure_left",
         "maxclass": "newobj",
         "text": "p measure_left",
         "numinlets": 2,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          164.0,
          88.0,
          22.0
         ],
         "patcher": {
          "rect": [
           100.0,
           100.0,
           214.0,
           202.0
          ],
          "fileversion": 1,
          "boxes": [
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
              114.0,
              116.0,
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
              114.0,
              160.0,
              80.0,
              22.0
             ],
             "text": "s left_max"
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
              114.0,
              72.0,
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
              20.0,
              116.0,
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
              20.0,
              160.0,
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
              20.0,
              72.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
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
              114.0,
              20.0,
              30.0,
              30.0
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
              158.0,
              20.0,
              30.0,
              30.0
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
              "in0",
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
              "in1",
              0
             ],
             "destination": [
              "ms_left_mm",
              1
             ]
            }
           }
          ]
         }
        }
       },
       {
        "box": {
         "id": "p_measure_l440",
         "maxclass": "newobj",
         "text": "p measure_l440",
         "numinlets": 2,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          283.0,
          164.0,
          95.0,
          22.0
         ],
         "patcher": {
          "rect": [
           100.0,
           100.0,
           252.0,
           202.0
          ],
          "fileversion": 1,
          "boxes": [
           {
            "box": {
             "id": "ms_l440_max",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              152.0,
              116.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_l440_maxs",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              152.0,
              160.0,
              80.0,
              22.0
             ],
             "text": "s l440_max"
            }
           },
           {
            "box": {
             "id": "ms_l440_mm",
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
              20.0,
              72.0,
              62.6,
              22.0
             ],
             "text": "minmax~"
            }
           },
           {
            "box": {
             "id": "ms_l440_min",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              116.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_l440_mins",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              58.0,
              160.0,
              80.0,
              22.0
             ],
             "text": "s l440_min"
            }
           },
           {
            "box": {
             "id": "ms_l440_r",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              98.0,
              72.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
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
              30.0,
              30.0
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
              64.0,
              20.0,
              30.0,
              30.0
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
              "ms_l440_mm",
              0
             ],
             "destination": [
              "ms_l440_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_l440_r",
              0
             ],
             "destination": [
              "ms_l440_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_l440_min",
              0
             ],
             "destination": [
              "ms_l440_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_l440_mm",
              1
             ],
             "destination": [
              "ms_l440_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_l440_r",
              0
             ],
             "destination": [
              "ms_l440_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_l440_max",
              0
             ],
             "destination": [
              "ms_l440_maxs",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in0",
              0
             ],
             "destination": [
              "ms_l440_mm",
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
              "ms_l440_mm",
              1
             ]
            }
           }
          ]
         }
        }
       },
       {
        "box": {
         "id": "p_measure_l880",
         "maxclass": "newobj",
         "text": "p measure_l880",
         "numinlets": 2,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          418.0,
          164.0,
          95.0,
          22.0
         ],
         "patcher": {
          "rect": [
           100.0,
           100.0,
           252.0,
           202.0
          ],
          "fileversion": 1,
          "boxes": [
           {
            "box": {
             "id": "ms_l880_max",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              152.0,
              116.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_l880_maxs",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              152.0,
              160.0,
              80.0,
              22.0
             ],
             "text": "s l880_max"
            }
           },
           {
            "box": {
             "id": "ms_l880_mm",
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
              20.0,
              72.0,
              62.6,
              22.0
             ],
             "text": "minmax~"
            }
           },
           {
            "box": {
             "id": "ms_l880_min",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              116.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_l880_mins",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              58.0,
              160.0,
              80.0,
              22.0
             ],
             "text": "s l880_min"
            }
           },
           {
            "box": {
             "id": "ms_l880_r",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              98.0,
              72.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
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
              30.0,
              30.0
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
              64.0,
              20.0,
              30.0,
              30.0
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
              "ms_l880_mm",
              0
             ],
             "destination": [
              "ms_l880_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_l880_r",
              0
             ],
             "destination": [
              "ms_l880_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_l880_min",
              0
             ],
             "destination": [
              "ms_l880_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_l880_mm",
              1
             ],
             "destination": [
              "ms_l880_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_l880_r",
              0
             ],
             "destination": [
              "ms_l880_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_l880_max",
              0
             ],
             "destination": [
              "ms_l880_maxs",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in0",
              0
             ],
             "destination": [
              "ms_l880_mm",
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
              "ms_l880_mm",
              1
             ]
            }
           }
          ]
         }
        }
       },
       {
        "box": {
         "id": "p_measure_r1760",
         "maxclass": "newobj",
         "text": "p measure_r1760",
         "numinlets": 2,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          689.0,
          164.0,
          103.0,
          22.0
         ],
         "patcher": {
          "rect": [
           100.0,
           100.0,
           263.8,
           202.0
          ],
          "fileversion": 1,
          "boxes": [
           {
            "box": {
             "id": "ms_r1760_max",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              158.0,
              116.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_r1760_maxs",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              158.0,
              160.0,
              85.8,
              22.0
             ],
             "text": "s r1760_max"
            }
           },
           {
            "box": {
             "id": "ms_r1760_mm",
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
              20.0,
              72.0,
              62.6,
              22.0
             ],
             "text": "minmax~"
            }
           },
           {
            "box": {
             "id": "ms_r1760_min",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              116.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_r1760_mins",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              58.0,
              160.0,
              85.8,
              22.0
             ],
             "text": "s r1760_min"
            }
           },
           {
            "box": {
             "id": "ms_r1760_r",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              98.0,
              72.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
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
              30.0,
              30.0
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
              64.0,
              20.0,
              30.0,
              30.0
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
              "ms_r1760_mm",
              0
             ],
             "destination": [
              "ms_r1760_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_r1760_r",
              0
             ],
             "destination": [
              "ms_r1760_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_r1760_min",
              0
             ],
             "destination": [
              "ms_r1760_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_r1760_mm",
              1
             ],
             "destination": [
              "ms_r1760_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_r1760_r",
              0
             ],
             "destination": [
              "ms_r1760_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_r1760_max",
              0
             ],
             "destination": [
              "ms_r1760_maxs",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in0",
              0
             ],
             "destination": [
              "ms_r1760_mm",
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
              "ms_r1760_mm",
              1
             ]
            }
           }
          ]
         }
        }
       },
       {
        "box": {
         "id": "p_measure_r880",
         "maxclass": "newobj",
         "text": "p measure_r880",
         "numinlets": 2,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          553.0,
          164.0,
          96.0,
          22.0
         ],
         "patcher": {
          "rect": [
           100.0,
           100.0,
           252.0,
           202.0
          ],
          "fileversion": 1,
          "boxes": [
           {
            "box": {
             "id": "ms_r880_max",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              152.0,
              116.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_r880_maxs",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              152.0,
              160.0,
              80.0,
              22.0
             ],
             "text": "s r880_max"
            }
           },
           {
            "box": {
             "id": "ms_r880_mm",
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
              20.0,
              72.0,
              62.6,
              22.0
             ],
             "text": "minmax~"
            }
           },
           {
            "box": {
             "id": "ms_r880_min",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              116.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_r880_mins",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              58.0,
              160.0,
              80.0,
              22.0
             ],
             "text": "s r880_min"
            }
           },
           {
            "box": {
             "id": "ms_r880_r",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              98.0,
              72.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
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
              30.0,
              30.0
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
              64.0,
              20.0,
              30.0,
              30.0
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
              "ms_r880_mm",
              0
             ],
             "destination": [
              "ms_r880_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_r880_r",
              0
             ],
             "destination": [
              "ms_r880_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_r880_min",
              0
             ],
             "destination": [
              "ms_r880_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_r880_mm",
              1
             ],
             "destination": [
              "ms_r880_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_r880_r",
              0
             ],
             "destination": [
              "ms_r880_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_r880_max",
              0
             ],
             "destination": [
              "ms_r880_maxs",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "in0",
              0
             ],
             "destination": [
              "ms_r880_mm",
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
              "ms_r880_mm",
              1
             ]
            }
           }
          ]
         }
        }
       },
       {
        "box": {
         "id": "p_measure_right",
         "maxclass": "newobj",
         "text": "p measure_right",
         "numinlets": 2,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          148.0,
          164.0,
          95.0,
          22.0
         ],
         "patcher": {
          "rect": [
           100.0,
           100.0,
           225.8,
           202.0
          ],
          "fileversion": 1,
          "boxes": [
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
              120.0,
              116.0,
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
              120.0,
              160.0,
              85.8,
              22.0
             ],
             "text": "s right_max"
            }
           },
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
              120.0,
              72.0,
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
              20.0,
              116.0,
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
              20.0,
              160.0,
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
              20.0,
              72.0,
              68.4,
              22.0
             ],
             "text": "r a_snap"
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
              120.0,
              20.0,
              30.0,
              30.0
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
              164.0,
              20.0,
              30.0,
              30.0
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
              "in0",
              0
             ],
             "destination": [
              "ms_right_mm",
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
              "ms_right_mm",
              1
             ]
            }
           }
          ]
         }
        }
       },
       {
        "box": {
         "id": "p_tone_440",
         "maxclass": "newobj",
         "text": "p tone_440",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          283.0,
          92.0,
          69.0,
          22.0
         ],
         "patcher": {
          "rect": [
           100.0,
           100.0,
           232.6,
           518.0
          ],
          "fileversion": 1,
          "boxes": [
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
              130.0,
              248.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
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
              110.0,
              292.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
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
              96.0,
              336.0,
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
              74.0,
              380.0,
              40.0,
              22.0
             ],
             "text": "+~"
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
              56.0,
              292.0,
              40.0,
              22.0
             ],
             "text": "*~"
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
              74.0,
              424.0,
              51.0,
              22.0
             ],
             "text": "sqrt~"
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
              36.0,
              248.0,
              80.0,
              22.0
             ],
             "text": "onepole~ 2"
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
              36.0,
              204.0,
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
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              36.0,
              160.0,
              40.0,
              22.0
             ],
             "text": "*~"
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
              56.0,
              116.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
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
              44.0,
              72.0,
              85.8,
              22.0
             ],
             "text": "phasor~ 440"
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
              150.0,
              116.0,
              62.6,
              22.0
             ],
             "text": "+~ 0.25"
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
              150.0,
              160.0,
              45.2,
              22.0
             ],
             "text": "cos~"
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
              130.0,
              204.0,
              40.0,
              22.0
             ],
             "text": "*~"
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
              30.0,
              30.0
             ],
             "index": 1,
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
              74.0,
              468.0,
              30.0,
              30.0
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
              "in0",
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
              "in0",
              0
             ],
             "destination": [
              "o9",
              0
             ],
             "midpoints": [
              30.0,
              192.0,
              140.0,
              192.0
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
              "out0",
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
         "id": "p_tone_880",
         "maxclass": "newobj",
         "text": "p tone_880",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          418.0,
          92.0,
          69.0,
          22.0
         ],
         "patcher": {
          "rect": [
           100.0,
           100.0,
           232.6,
           518.0
          ],
          "fileversion": 1,
          "boxes": [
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
              130.0,
              248.0,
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
              110.0,
              292.0,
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
              96.0,
              336.0,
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
              74.0,
              380.0,
              40.0,
              22.0
             ],
             "text": "+~"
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
              56.0,
              292.0,
              40.0,
              22.0
             ],
             "text": "*~"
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
              74.0,
              424.0,
              51.0,
              22.0
             ],
             "text": "sqrt~"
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
              36.0,
              248.0,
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
              36.0,
              204.0,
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
              36.0,
              160.0,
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
              56.0,
              116.0,
              45.2,
              22.0
             ],
             "text": "cos~"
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
              44.0,
              72.0,
              85.8,
              22.0
             ],
             "text": "phasor~ 880"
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
              150.0,
              116.0,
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
              150.0,
              160.0,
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
              130.0,
              204.0,
              40.0,
              22.0
             ],
             "text": "*~"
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
              30.0,
              30.0
             ],
             "index": 1,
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
              74.0,
              468.0,
              30.0,
              30.0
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
              "in0",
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
              "in0",
              0
             ],
             "destination": [
              "o23",
              0
             ],
             "midpoints": [
              30.0,
              192.0,
              140.0,
              192.0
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
              "out0",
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
         "id": "p_tone_880_2",
         "maxclass": "newobj",
         "text": "p tone_880_2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          553.0,
          92.0,
          82.0,
          22.0
         ],
         "patcher": {
          "rect": [
           100.0,
           100.0,
           232.6,
           518.0
          ],
          "fileversion": 1,
          "boxes": [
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
              130.0,
              248.0,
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
              110.0,
              292.0,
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
              96.0,
              336.0,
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
              74.0,
              380.0,
              40.0,
              22.0
             ],
             "text": "+~"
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
              56.0,
              292.0,
              40.0,
              22.0
             ],
             "text": "*~"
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
              74.0,
              424.0,
              51.0,
              22.0
             ],
             "text": "sqrt~"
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
              36.0,
              248.0,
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
              36.0,
              204.0,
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
              36.0,
              160.0,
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
              56.0,
              116.0,
              45.2,
              22.0
             ],
             "text": "cos~"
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
              44.0,
              72.0,
              85.8,
              22.0
             ],
             "text": "phasor~ 880"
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
              150.0,
              116.0,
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
              150.0,
              160.0,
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
              130.0,
              204.0,
              40.0,
              22.0
             ],
             "text": "*~"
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
              30.0,
              30.0
             ],
             "index": 1,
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
              74.0,
              468.0,
              30.0,
              30.0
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
              "in0",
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
              "in0",
              0
             ],
             "destination": [
              "o37",
              0
             ],
             "midpoints": [
              30.0,
              192.0,
              140.0,
              192.0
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
              "out0",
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
         "id": "p_tone_1760",
         "maxclass": "newobj",
         "text": "p tone_1760",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          689.0,
          92.0,
          75.0,
          22.0
         ],
         "patcher": {
          "rect": [
           100.0,
           100.0,
           234.6,
           518.0
          ],
          "fileversion": 1,
          "boxes": [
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
              248.0,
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
              112.0,
              292.0,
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
              98.0,
              336.0,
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
              76.0,
              380.0,
              40.0,
              22.0
             ],
             "text": "+~"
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
              58.0,
              292.0,
              40.0,
              22.0
             ],
             "text": "*~"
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
              76.0,
              424.0,
              51.0,
              22.0
             ],
             "text": "sqrt~"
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
              248.0,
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
              204.0,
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
              160.0,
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
              116.0,
              45.2,
              22.0
             ],
             "text": "cos~"
            }
           },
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
              44.0,
              72.0,
              91.6,
              22.0
             ],
             "text": "phasor~ 1760"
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
              152.0,
              116.0,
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
              160.0,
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
              204.0,
              40.0,
              22.0
             ],
             "text": "*~"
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
              30.0,
              30.0
             ],
             "index": 1,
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
              76.0,
              468.0,
              30.0,
              30.0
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
              "in0",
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
              "in0",
              0
             ],
             "destination": [
              "o51",
              0
             ],
             "midpoints": [
              30.0,
              192.0,
              142.0,
              192.0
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
              "out0",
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
          "p_measure_left",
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
          "p_measure_left",
          1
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
          "p_measure_l440",
          1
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
          "p_measure_l880",
          1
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
          "p_measure_r1760",
          1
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
          "p_measure_r880",
          1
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
          "p_measure_right",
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
          "p_measure_right",
          1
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
          "p_tone_440",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_tone_440",
          0
         ],
         "destination": [
          "p_measure_l440",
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
          "p_tone_880",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_tone_880",
          0
         ],
         "destination": [
          "p_measure_l880",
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
          "p_tone_880_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_tone_880_2",
          0
         ],
         "destination": [
          "p_measure_r880",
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
          "p_tone_1760",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_tone_1760",
          0
         ],
         "destination": [
          "p_measure_r1760",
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
      3745.0,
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
      2
     ],
     "destination": [
      "tg_step11_a1",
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
      1
     ],
     "destination": [
      "tg_step12_a0",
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
      1
     ],
     "destination": [
      "tg_step14_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step14",
      2
     ],
     "destination": [
      "tg_step14_a1",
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
      "step15",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step15",
      1
     ],
     "destination": [
      "tg_step15_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step15",
      2
     ],
     "destination": [
      "tg_step15_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step15",
      0
     ],
     "destination": [
      "step16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step16",
      1
     ],
     "destination": [
      "tg_step16_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step16",
      2
     ],
     "destination": [
      "tg_step16_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step16",
      0
     ],
     "destination": [
      "step17",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step17",
      0
     ],
     "destination": [
      "step18",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step18",
      1
     ],
     "destination": [
      "tg_step18_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step18",
      2
     ],
     "destination": [
      "tg_step18_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step18",
      0
     ],
     "destination": [
      "step19",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step19",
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
      "tg_step11_a1",
      0
     ],
     "destination": [
      "step11_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step12_a0",
      0
     ],
     "destination": [
      "step12_a0",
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
      "tg_step14_a0",
      0
     ],
     "destination": [
      "step14_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step14_a1",
      0
     ],
     "destination": [
      "step14_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step15_a0",
      0
     ],
     "destination": [
      "step15_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step15_a1",
      0
     ],
     "destination": [
      "step15_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step16_a0",
      0
     ],
     "destination": [
      "step16_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step16_a1",
      0
     ],
     "destination": [
      "step16_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step18_a0",
      0
     ],
     "destination": [
      "step18_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step18_a1",
      0
     ],
     "destination": [
      "step18_a1",
      0
     ]
    }
   }
  ]
 }
}