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
   1088.2,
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
       342.0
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
          408.0,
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
      90.0,
      22.0
     ],
     "text": "p clean",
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
       874.0,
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
          80.0,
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
          160.0,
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
          204.0,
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
          248.0,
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
          292.0,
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
          20.0,
          72.0,
          635.0,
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
          636.0,
          116.0,
          184.4,
          22.0
         ],
         "text": "s degrade~_basic_clean_begin"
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
          608,
          22.0
         ],
         "text": "test.settle a left_min 0.7 0.001 left_max 0.7 0.001 right_min 0.7 0.001 right_max 0.7 0.001"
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
          386.0,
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
          298.0,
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
          376.0,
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
          102.0,
          292.0,
          265.6,
          20.0
         ],
         "text": "the snapshots arrive through the scheduler"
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
          80.0,
          336.0,
          196.0,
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
          258.0,
          380.0,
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
               348.0,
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
                  184.4,
                  22.0
                 ],
                 "text": "r degrade~_basic_clean_begin"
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
                 "text": "- 0.7"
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
               348.0,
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
                  184.4,
                  22.0
                 ],
                 "text": "r degrade~_basic_clean_begin"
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
                 "text": "- 0.7"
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
          150.0,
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
               352.0,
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
                  184.4,
                  22.0
                 ],
                 "text": "r degrade~_basic_clean_begin"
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
                 "text": "- 0.7"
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
               352.0,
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
                  184.4,
                  22.0
                 ],
                 "text": "r degrade~_basic_clean_begin"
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
                 "text": "- 0.7"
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
          "p_watch_left",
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
          "t3",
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
          "t3",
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
      47.8,
      291.0,
      375.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/degrade~/basic/default_passes_left_min",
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
      483.6,
      291.0,
      375.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/degrade~/basic/default_passes_left_max",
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
      47.8,
      196.0,
      375.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/degrade~/basic/default_passes_right_min",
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
      483.6,
      196.0,
      375.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/degrade~/basic/default_passes_right_max",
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
      350.0,
      184.2,
      22.0
     ],
     "text": "p two_bits_change_the_sound",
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
       882.0,
       518.0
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
          126.0,
          336.0,
          97.4,
          22.0
         ],
         "text": "r changed_min"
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
          114.0,
          380.0,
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
          564.0,
          72.0,
          300.4,
          22.0
         ],
         "text": "r degrade~_basic_two_bits_change_the_sound_begin"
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
          564.0,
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
          114.0,
          424.0,
          56.8,
          22.0
         ],
         "text": "> 0.05"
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
          468.0,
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
          468.0,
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
          248.0,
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
          248.0,
          116.0,
          300.4,
          22.0
         ],
         "text": "s degrade~_basic_two_bits_change_the_sound_begin"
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
          270.0,
          160.0,
          91.6,
          22.0
         ],
         "text": "s s_bitdepth"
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
          194.0,
          116.0,
          40.0,
          22.0
         ],
         "text": "2"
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
          142.0,
          160.0,
          120.6,
          20.0
         ],
         "text": "the ramps run out"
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
          208.0,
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
          120.0,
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
          186.0,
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
          74.2,
          20.0
         ],
         "text": "snapshots"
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
          20.0,
          336.0,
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
         ],
         "midpoints": [
          574.0,
          368.0,
          190.0,
          368.0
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
          "h0_0",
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
      47.8,
      438.0,
      375.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/degrade~/basic/two_bits_change_the_sound",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step3",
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
      497.0,
      62.0,
      22.0
     ],
     "text": "p bypass",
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
       898.0,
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
          190.2,
          22.0
         ],
         "text": "s degrade~_basic_bypass_begin"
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
          632.0,
          160.0,
          114.8,
          22.0
         ],
         "text": "s s_audio_bypass"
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
          632.0,
          116.0,
          40.0,
          22.0
         ],
         "text": "1"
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
         "text": "test.settle a left_min 0.7 0.001 left_max 0.7 0.001 unused 0 1000000 unused 0 1000000"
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
          386.0,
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
          298.0,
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
          376.0,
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
          102.0,
          292.0,
          265.6,
          20.0
         ],
         "text": "the snapshots arrive through the scheduler"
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
             "text": "r degrade~_basic_bypass_begin"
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
             "text": "- 0.7"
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
             "text": "r degrade~_basic_bypass_begin"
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
             "text": "- 0.7"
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
     "id": "step3_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      47.8,
      585.0,
      375.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/degrade~/basic/bypass_restores_min",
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
      483.6,
      585.0,
      375.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/degrade~/basic/bypass_restores_max",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      644.0,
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
       1023.6,
       450.0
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
          705.6,
          230.0,
          56.8,
          22.0
         ],
         "text": "r bits"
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
          638.8,
          270.0,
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
          803.4,
          190.0,
          190.2,
          22.0
         ],
         "text": "r degrade~_basic_preset_begin"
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
          803.4,
          230.0,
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
          638.8,
          310.0,
          45.2,
          22.0
         ],
         "text": "== 5"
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
          390.0,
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
          638.8,
          390.0,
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
          74.2,
          22.0
         ],
         "text": "t b b b b"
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
          475.4,
          110.0,
          190.2,
          22.0
         ],
         "text": "s degrade~_basic_preset_begin"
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
          344.6,
          150.0,
          114.8,
          22.0
         ],
         "text": "s s_audio_bypass"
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
          344.6,
          110.0,
          40.0,
          22.0
         ],
         "text": "0"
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
          48.4,
          150.0,
          74.2,
          22.0
         ],
         "text": "s deg_msg"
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
          48.4,
          110.0,
          178.6,
          22.0
         ],
         "text": "menu:choose presets crunchy"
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
          149.6,
          20.0
         ],
         "text": "the preset is recalled"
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
          230.0,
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
          1
         ],
         "destination": [
          "m0_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m0_2",
          0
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
      47.8,
      732.0,
      375.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/degrade~/basic/preset_from_the_file",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      791.0,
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
      835.0,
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
      47.8,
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
      483.6,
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
      47.8,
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
      483.6,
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
      47.8,
      394.0,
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
      47.8,
      541.0,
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
      483.6,
      541.0,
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
      47.8,
      688.0,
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
      901.0,
      70.0,
      22.0
     ],
     "patcher": {
      "rect": [
       100.0,
       100.0,
       1079.2,
       762.0
      ],
      "fileversion": 1,
      "boxes": [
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
          227.0,
          656.0,
          74.2,
          22.0
         ],
         "text": "r deg_msg"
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
          544.2,
          276.0,
          85.8,
          22.0
         ],
         "text": "s right_max"
        }
       },
       {
        "box": {
         "id": "o3",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          268.59999999999997,
          84.0,
          132.2,
          22.0
         ],
         "text": "degrade~.module mod"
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
          434.50000000000006,
          212.0,
          74.2,
          22.0
         ],
         "text": "snapshot~"
        }
       },
       {
        "box": {
         "id": "o6",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20.0,
          530.0,
          138.0,
          22.0
         ],
         "text": "j.send /deg/bitdepth"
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
          69.1,
          212.0,
          74.2,
          22.0
         ],
         "text": "snapshot~"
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
          336.2,
          212.0,
          74.2,
          22.0
         ],
         "text": "snapshot~"
        }
       },
       {
        "box": {
         "id": "o2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          118.19999999999999,
          84.0,
          126.4,
          22.0
         ],
         "text": "degrade~.model deg"
        }
       },
       {
        "box": {
         "id": "rb",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          ""
         ],
         "patching_rect": [
          903.8000000000002,
          466.0,
          155.4,
          22.0
         ],
         "text": "j.receive /deg/bitdepth"
        }
       },
       {
        "box": {
         "id": "ms_changed_mm",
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
          347.90000000000003,
          276.0,
          62.6,
          22.0
         ],
         "text": "minmax~"
        }
       },
       {
        "box": {
         "id": "ms_changed_maxs",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          469.8,
          404.0,
          97.4,
          22.0
         ],
         "text": "s changed_max"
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
          69.10000000000002,
          148.0,
          62.6,
          22.0
         ],
         "text": "minmax~"
        }
       },
       {
        "box": {
         "id": "ms_changed_mins",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          347.9,
          404.0,
          97.4,
          22.0
         ],
         "text": "s changed_min"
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
          675.4000000000001,
          466.0,
          74.2,
          22.0
         ],
         "text": "dspstate~"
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
          242.3,
          148.0,
          40.0,
          22.0
         ],
         "text": "-~"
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
          302.0,
          594.0,
          85.8,
          22.0
         ],
         "text": "; dsp start"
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
          210.59999999999997,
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
          210.6,
          212.0,
          74.2,
          22.0
         ],
         "text": "snapshot~"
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
          155.7,
          148.0,
          62.6,
          22.0
         ],
         "text": "minmax~"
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
          198.0,
          594.0,
          80.0,
          22.0
         ],
         "text": "; dsp stop"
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
          789.6000000000001,
          530.0,
          56.8,
          22.0
         ],
         "text": "count~"
        }
       },
       {
        "box": {
         "id": "ms_changed_max",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          469.8,
          340.0,
          74.2,
          22.0
         ],
         "text": "snapshot~"
        }
       },
       {
        "box": {
         "id": "rin9",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          427.8,
          466.0,
          114.8,
          22.0
         ],
         "text": "r s_audio_bypass"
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
          532.7,
          212.0,
          45.2,
          22.0
         ],
         "text": "abs~"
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
          789.6000000000001,
          466.0,
          74.2,
          22.0
         ],
         "text": "r a_count"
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
          198.0,
          530.0,
          62.6,
          22.0
         ],
         "text": "sel 0 1"
        }
       },
       {
        "box": {
         "id": "o11",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          903.8,
          530.0,
          56.8,
          22.0
         ],
         "text": "s bits"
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
          198.0,
          466.0,
          62.6,
          22.0
         ],
         "text": "r a_dsp"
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
          69.1,
          276.0,
          80.0,
          22.0
         ],
         "text": "s left_min"
        }
       },
       {
        "box": {
         "id": "ms_changed_r",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          395.4,
          20.0,
          68.4,
          22.0
         ],
         "text": "r a_snap"
        }
       },
       {
        "box": {
         "id": "o13",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          720.0,
          62.6,
          22.0
         ],
         "text": "s again"
        }
       },
       {
        "box": {
         "id": "rg",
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
          656.0,
          167.0,
          22.0
         ],
         "text": "j.receive /deg/audio/gain"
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
          227.0,
          720.0,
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
              85.8,
              22.0
             ],
             "text": "j.view /deg"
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
           192.0,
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
          68.4,
          22.0
         ],
         "text": "sig~ 0.7"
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
          210.6,
          276.0,
          80.0,
          22.0
         ],
         "text": "s left_max"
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
          427.8,
          530.0,
          161.2,
          22.0
         ],
         "text": "j.send /deg/audio/bypass"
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
         "id": "ms_right_r",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          303.00000000000006,
          20.0,
          68.4,
          22.0
         ],
         "text": "r a_snap"
        }
       },
       {
        "box": {
         "id": "ms_changed_min",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          347.9,
          340.0,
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
          434.50000000000006,
          276.0,
          85.8,
          22.0
         ],
         "text": "s right_min"
        }
       },
       {
        "box": {
         "id": "rin7",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20.0,
          466.0,
          91.6,
          22.0
         ],
         "text": "r s_bitdepth"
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
          "o1",
          0
         ],
         "destination": [
          "o2",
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
          "o3",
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
          "o3",
          1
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
          "o2",
          1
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
          "au_a_click",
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
          "o1",
          0
         ],
         "destination": [
          "o4",
          1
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
          "o5",
          0
         ],
         "destination": [
          "ms_changed_mm",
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
          "ms_changed_mm",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_changed_mm",
          0
         ],
         "destination": [
          "ms_changed_min",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_changed_r",
          0
         ],
         "destination": [
          "ms_changed_min",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_changed_min",
          0
         ],
         "destination": [
          "ms_changed_mins",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_changed_mm",
          1
         ],
         "destination": [
          "ms_changed_max",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_changed_r",
          0
         ],
         "destination": [
          "ms_changed_max",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ms_changed_max",
          0
         ],
         "destination": [
          "ms_changed_maxs",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rin7",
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
          "rin9",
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
          "rb",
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
          "rg",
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
      943.0,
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
      "tg_step4_a0",
      0
     ],
     "destination": [
      "step4_a0",
      0
     ]
    }
   }
  ]
 }
}