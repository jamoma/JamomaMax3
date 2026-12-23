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
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      64.0,
      76.0,
      22.0
     ],
     "text": "p defaults",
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
       675.0,
       546.0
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
          496.0,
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
          140.0,
          496.0,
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
          186.0,
          496.0,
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
          228.0,
          496.0,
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
          476.0,
          116.0,
          178.6,
          22.0
         ],
         "text": "s j_ui_video_defaults_begin"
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
          110.0,
          116.0,
          358.4,
          20.0
         ],
         "text": "the model, its ports and the header bind in their own time"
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
          248.0,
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
          96.4,
          336.0,
          45.2,
          22.0
         ],
         "text": "s ui"
        }
       },
       {
        "box": {
         "id": "m3_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          96.4,
          292.0,
          45.2,
          22.0
         ],
         "text": "dump"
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
         "numoutlets": 4,
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          380.0,
          320.0,
          22.0
         ],
         "text": "t b b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_ui_mute",
         "maxclass": "newobj",
         "text": "p watch_ui_mute",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          322.0,
          452.0,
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
           337.0,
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
              74.2,
              22.0
             ],
             "text": "r ui_mute"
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
              138.0,
              72.0,
              178.6,
              22.0
             ],
             "text": "r j_ui_video_defaults_begin"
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
              138.0,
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
              20.0,
              204.0,
              45.2,
              22.0
             ],
             "text": "== 0"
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
         "id": "p_watch_ui_freeze",
         "maxclass": "newobj",
         "text": "p watch_ui_freeze",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          186.0,
          452.0,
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
           347.0,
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
              85.8,
              22.0
             ],
             "text": "r ui_freeze"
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
              42.0,
              160.0,
              68.4,
              22.0
             ],
             "text": "int -999"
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
              178.6,
              22.0
             ],
             "text": "r j_ui_video_defaults_begin"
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
              45.2,
              22.0
             ],
             "text": "-999"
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
              42.0,
              204.0,
              45.2,
              22.0
             ],
             "text": "== 0"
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
              42.0,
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
              52.0,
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
       },
       {
        "box": {
         "id": "p_watch_ui_bypass",
         "maxclass": "newobj",
         "text": "p watch_ui_bypass",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          452.0,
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
           347.0,
           298.0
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
             "text": "r ui_bypass"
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
              42.0,
              160.0,
              68.4,
              22.0
             ],
             "text": "int -999"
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
              178.6,
              22.0
             ],
             "text": "r j_ui_video_defaults_begin"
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
              45.2,
              22.0
             ],
             "text": "-999"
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
              42.0,
              204.0,
              45.2,
              22.0
             ],
             "text": "== 0"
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
              42.0,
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
              "in",
              0
             ],
             "destination": [
              "h2_0",
              0
             ],
             "midpoints": [
              30.0,
              148.0,
              52.0,
              148.0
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
          "m3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m3_0",
          0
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
          3
         ],
         "destination": [
          "p_watch_ui_mute",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_ui_mute",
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
          "t5",
          2
         ],
         "destination": [
          "p_watch_ui_freeze",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_ui_freeze",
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
          "t5",
          1
         ],
         "destination": [
          "p_watch_ui_bypass",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_ui_bypass",
          0
         ],
         "destination": [
          "out2",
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
      49.0,
      152.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.ui/video/defaults_mute",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step0_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      409.0,
      152.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.ui/video/defaults_freeze",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step0_a2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      769.0,
      152.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.ui/video/defaults_bypass",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step1",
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
      211.0,
      76.0,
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
       447.0,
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
          140.0,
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
          184.0,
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
          228.0,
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
          260.0,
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
          262.0,
          116.0,
          155.4,
          22.0
         ],
         "text": "s j_ui_video_mute_begin"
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
          140.5,
          160.0,
          45.2,
          22.0
         ],
         "text": "s ui"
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
          140.5,
          116.0,
          45.2,
          22.0
         ],
         "text": "mute"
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
          204.0,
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
          96.4,
          292.0,
          45.2,
          22.0
         ],
         "text": "s ui"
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
          96.4,
          248.0,
          45.2,
          22.0
         ],
         "text": "dump"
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
         "id": "t4",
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
          336.0,
          320.0,
          22.0
         ],
         "text": "t b b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_ui_mute",
         "maxclass": "newobj",
         "text": "p watch_ui_mute",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          320.0,
          408.0,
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
           313.0,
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
              74.2,
              22.0
             ],
             "text": "r ui_mute"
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
              138.0,
              72.0,
              155.4,
              22.0
             ],
             "text": "r j_ui_video_mute_begin"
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
              138.0,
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
              20.0,
              204.0,
              45.2,
              22.0
             ],
             "text": "== 1"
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
         "id": "p_watch_ui_freeze",
         "maxclass": "newobj",
         "text": "p watch_ui_freeze",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          184.0,
          408.0,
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
           323.0,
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
              85.8,
              22.0
             ],
             "text": "r ui_freeze"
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
              42.0,
              160.0,
              68.4,
              22.0
             ],
             "text": "int -999"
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
              155.4,
              22.0
             ],
             "text": "r j_ui_video_mute_begin"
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
              45.2,
              22.0
             ],
             "text": "-999"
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
              42.0,
              204.0,
              45.2,
              22.0
             ],
             "text": "== 0"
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
              42.0,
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
              52.0,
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
       },
       {
        "box": {
         "id": "p_watch_ui_bypass",
         "maxclass": "newobj",
         "text": "p watch_ui_bypass",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          48.0,
          408.0,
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
           323.0,
           298.0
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
             "text": "r ui_bypass"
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
              42.0,
              160.0,
              68.4,
              22.0
             ],
             "text": "int -999"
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
              155.4,
              22.0
             ],
             "text": "r j_ui_video_mute_begin"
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
              45.2,
              22.0
             ],
             "text": "-999"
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
              42.0,
              204.0,
              45.2,
              22.0
             ],
             "text": "== 0"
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
              42.0,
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
              "in",
              0
             ],
             "destination": [
              "h2_0",
              0
             ],
             "midpoints": [
              30.0,
              148.0,
              52.0,
              148.0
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
          "t4",
          3
         ],
         "destination": [
          "p_watch_ui_mute",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_ui_mute",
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
          "t4",
          2
         ],
         "destination": [
          "p_watch_ui_freeze",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_ui_freeze",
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
          "t4",
          1
         ],
         "destination": [
          "p_watch_ui_bypass",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_ui_bypass",
          0
         ],
         "destination": [
          "out2",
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
      49.0,
      299.0,
      300.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.ui/video/mute_mute"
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
      409.0,
      299.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.ui/video/mute_freeze",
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
      769.0,
      299.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.ui/video/mute_bypass",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step2",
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
      358.0,
      76.0,
      22.0
     ],
     "text": "p freeze",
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
       457.0,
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
          140.0,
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
          184.0,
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
          228.0,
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
          268.0,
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
          270.0,
          116.0,
          167.0,
          22.0
         ],
         "text": "s j_ui_video_freeze_begin"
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
          144.5,
          160.0,
          45.2,
          22.0
         ],
         "text": "s ui"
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
          144.5,
          116.0,
          56.8,
          22.0
         ],
         "text": "freeze"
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
          204.0,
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
          96.4,
          292.0,
          45.2,
          22.0
         ],
         "text": "s ui"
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
          96.4,
          248.0,
          45.2,
          22.0
         ],
         "text": "dump"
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
         "id": "t4",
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
          336.0,
          320.0,
          22.0
         ],
         "text": "t b b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_ui_mute",
         "maxclass": "newobj",
         "text": "p watch_ui_mute",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          320.0,
          408.0,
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
           325.0,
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
              74.2,
              22.0
             ],
             "text": "r ui_mute"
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
              138.0,
              72.0,
              167.0,
              22.0
             ],
             "text": "r j_ui_video_freeze_begin"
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
              138.0,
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
              20.0,
              204.0,
              45.2,
              22.0
             ],
             "text": "== 1"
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
         "id": "p_watch_ui_freeze",
         "maxclass": "newobj",
         "text": "p watch_ui_freeze",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          184.0,
          408.0,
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
           335.0,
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
              85.8,
              22.0
             ],
             "text": "r ui_freeze"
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
              42.0,
              160.0,
              68.4,
              22.0
             ],
             "text": "int -999"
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
              167.0,
              22.0
             ],
             "text": "r j_ui_video_freeze_begin"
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
              45.2,
              22.0
             ],
             "text": "-999"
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
              42.0,
              204.0,
              45.2,
              22.0
             ],
             "text": "== 1"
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
              42.0,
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
              52.0,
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
       },
       {
        "box": {
         "id": "p_watch_ui_bypass",
         "maxclass": "newobj",
         "text": "p watch_ui_bypass",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          48.0,
          408.0,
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
           335.0,
           298.0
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
             "text": "r ui_bypass"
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
              42.0,
              160.0,
              68.4,
              22.0
             ],
             "text": "int -999"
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
              167.0,
              22.0
             ],
             "text": "r j_ui_video_freeze_begin"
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
              45.2,
              22.0
             ],
             "text": "-999"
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
              42.0,
              204.0,
              45.2,
              22.0
             ],
             "text": "== 0"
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
              42.0,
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
              "in",
              0
             ],
             "destination": [
              "h2_0",
              0
             ],
             "midpoints": [
              30.0,
              148.0,
              52.0,
              148.0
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
          "t4",
          3
         ],
         "destination": [
          "p_watch_ui_mute",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_ui_mute",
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
          "t4",
          2
         ],
         "destination": [
          "p_watch_ui_freeze",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_ui_freeze",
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
          "t4",
          1
         ],
         "destination": [
          "p_watch_ui_bypass",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_ui_bypass",
          0
         ],
         "destination": [
          "out2",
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
      49.0,
      446.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.ui/video/freeze_mute",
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
      409.0,
      446.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.ui/video/freeze_freeze",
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
      769.0,
      446.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.ui/video/freeze_bypass",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step3",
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
      505.0,
      76.0,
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
       457.0,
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
          140.0,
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
          184.0,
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
          228.0,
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
          268.0,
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
          270.0,
          116.0,
          167.0,
          22.0
         ],
         "text": "s j_ui_video_bypass_begin"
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
          144.5,
          160.0,
          45.2,
          22.0
         ],
         "text": "s ui"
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
          144.5,
          116.0,
          56.8,
          22.0
         ],
         "text": "bypass"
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
          204.0,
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
          96.4,
          292.0,
          45.2,
          22.0
         ],
         "text": "s ui"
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
          96.4,
          248.0,
          45.2,
          22.0
         ],
         "text": "dump"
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
         "id": "t4",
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
          336.0,
          320.0,
          22.0
         ],
         "text": "t b b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_ui_mute",
         "maxclass": "newobj",
         "text": "p watch_ui_mute",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          320.0,
          408.0,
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
           325.0,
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
              74.2,
              22.0
             ],
             "text": "r ui_mute"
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
              138.0,
              72.0,
              167.0,
              22.0
             ],
             "text": "r j_ui_video_bypass_begin"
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
              138.0,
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
              20.0,
              204.0,
              45.2,
              22.0
             ],
             "text": "== 1"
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
         "id": "p_watch_ui_freeze",
         "maxclass": "newobj",
         "text": "p watch_ui_freeze",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          184.0,
          408.0,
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
           335.0,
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
              85.8,
              22.0
             ],
             "text": "r ui_freeze"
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
              42.0,
              160.0,
              68.4,
              22.0
             ],
             "text": "int -999"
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
              167.0,
              22.0
             ],
             "text": "r j_ui_video_bypass_begin"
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
              45.2,
              22.0
             ],
             "text": "-999"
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
              42.0,
              204.0,
              45.2,
              22.0
             ],
             "text": "== 1"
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
              42.0,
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
              52.0,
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
       },
       {
        "box": {
         "id": "p_watch_ui_bypass",
         "maxclass": "newobj",
         "text": "p watch_ui_bypass",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          48.0,
          408.0,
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
           335.0,
           298.0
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
             "text": "r ui_bypass"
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
              42.0,
              160.0,
              68.4,
              22.0
             ],
             "text": "int -999"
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
              167.0,
              22.0
             ],
             "text": "r j_ui_video_bypass_begin"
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
              45.2,
              22.0
             ],
             "text": "-999"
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
              42.0,
              204.0,
              45.2,
              22.0
             ],
             "text": "== 1"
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
              42.0,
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
              "in",
              0
             ],
             "destination": [
              "h2_0",
              0
             ],
             "midpoints": [
              30.0,
              148.0,
              52.0,
              148.0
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
          "t4",
          3
         ],
         "destination": [
          "p_watch_ui_mute",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_ui_mute",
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
          "t4",
          2
         ],
         "destination": [
          "p_watch_ui_freeze",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_ui_freeze",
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
          "t4",
          1
         ],
         "destination": [
          "p_watch_ui_bypass",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_ui_bypass",
          0
         ],
         "destination": [
          "out2",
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
      49.0,
      593.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.ui/video/bypass_mute",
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
      409.0,
      593.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.ui/video/bypass_freeze",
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
      769.0,
      593.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.ui/video/bypass_bypass",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step4",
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
      652.0,
      76.0,
      22.0
     ],
     "text": "p back",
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
       601.0,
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
          140.0,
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
          184.0,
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
          228.0,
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
          424.0,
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
         "outlettype": [],
         "patching_rect": [
          426.0,
          116.0,
          155.4,
          22.0
         ],
         "text": "s j_ui_video_back_begin"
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
          323.8,
          160.0,
          45.2,
          22.0
         ],
         "text": "s ui"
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
          323.8,
          116.0,
          45.2,
          22.0
         ],
         "text": "mute"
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
          222.5,
          160.0,
          45.2,
          22.0
         ],
         "text": "s ui"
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
          222.5,
          116.0,
          68.4,
          22.0
         ],
         "text": "freeze 0"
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
          121.2,
          160.0,
          45.2,
          22.0
         ],
         "text": "s ui"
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
          121.2,
          116.0,
          68.4,
          22.0
         ],
         "text": "bypass 0"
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
          204.0,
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
          96.4,
          292.0,
          45.2,
          22.0
         ],
         "text": "s ui"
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
          96.4,
          248.0,
          45.2,
          22.0
         ],
         "text": "dump"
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
         "id": "t4",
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
          336.0,
          320.0,
          22.0
         ],
         "text": "t b b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_ui_mute",
         "maxclass": "newobj",
         "text": "p watch_ui_mute",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          320.0,
          408.0,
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
           313.0,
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
              74.2,
              22.0
             ],
             "text": "r ui_mute"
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
              138.0,
              72.0,
              155.4,
              22.0
             ],
             "text": "r j_ui_video_back_begin"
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
              138.0,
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
              20.0,
              204.0,
              45.2,
              22.0
             ],
             "text": "== 0"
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
         "id": "p_watch_ui_freeze",
         "maxclass": "newobj",
         "text": "p watch_ui_freeze",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          184.0,
          408.0,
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
           323.0,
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
              85.8,
              22.0
             ],
             "text": "r ui_freeze"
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
              42.0,
              160.0,
              68.4,
              22.0
             ],
             "text": "int -999"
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
              155.4,
              22.0
             ],
             "text": "r j_ui_video_back_begin"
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
              45.2,
              22.0
             ],
             "text": "-999"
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
              42.0,
              204.0,
              45.2,
              22.0
             ],
             "text": "== 0"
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
              42.0,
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
              52.0,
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
       },
       {
        "box": {
         "id": "p_watch_ui_bypass",
         "maxclass": "newobj",
         "text": "p watch_ui_bypass",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          48.0,
          408.0,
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
           323.0,
           298.0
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
             "text": "r ui_bypass"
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
              42.0,
              160.0,
              68.4,
              22.0
             ],
             "text": "int -999"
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
              155.4,
              22.0
             ],
             "text": "r j_ui_video_back_begin"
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
              45.2,
              22.0
             ],
             "text": "-999"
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
              42.0,
              204.0,
              45.2,
              22.0
             ],
             "text": "== 0"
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
              42.0,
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
              "in",
              0
             ],
             "destination": [
              "h2_0",
              0
             ],
             "midpoints": [
              30.0,
              148.0,
              52.0,
              148.0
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
          2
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
          1
         ],
         "destination": [
          "m0_3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m0_3",
          0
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
          "t4",
          3
         ],
         "destination": [
          "p_watch_ui_mute",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_ui_mute",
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
          "t4",
          2
         ],
         "destination": [
          "p_watch_ui_freeze",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_ui_freeze",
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
          "t4",
          1
         ],
         "destination": [
          "p_watch_ui_bypass",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_ui_bypass",
          0
         ],
         "destination": [
          "out2",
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
      49.0,
      740.0,
      300.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.ui/video/back_mute"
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
      409.0,
      740.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.ui/video/back_freeze",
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
      769.0,
      740.0,
      300.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.ui/video/back_bypass",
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
      799.0,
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
      49.0,
      108.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step0_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      409.0,
      108.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step0_a2",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      769.0,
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
      49.0,
      255.0,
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
      409.0,
      255.0,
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
      769.0,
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
      49.0,
      402.0,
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
      409.0,
      402.0,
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
      769.0,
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
      49.0,
      549.0,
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
      409.0,
      549.0,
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
      769.0,
      549.0,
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
      49.0,
      696.0,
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
      409.0,
      696.0,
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
      769.0,
      696.0,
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
      865.0,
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
       542.2,
       150.0
      ],
      "boxes": [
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
          20.0,
          64.0,
          132.2,
          22.0
         ],
         "text": "zzvideoui.model vid"
        }
       },
       {
        "box": {
         "id": "s_freeze",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          334.4,
          108.0,
          85.8,
          22.0
         ],
         "text": "s ui_freeze"
        }
       },
       {
        "box": {
         "id": "s_mute",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          242.4,
          108.0,
          74.2,
          22.0
         ],
         "text": "s ui_mute"
        }
       },
       {
        "box": {
         "id": "s_bypass",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          436.4,
          108.0,
          85.8,
          22.0
         ],
         "text": "s ui_bypass"
        }
       },
       {
        "box": {
         "id": "rt_in",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          242.4,
          20.0,
          68.4,
          22.0
         ],
         "text": "r ui_out"
        }
       },
       {
        "box": {
         "id": "mod_s1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          134.0,
          108.0,
          68.4,
          22.0
         ],
         "text": "s ui_out"
        }
       },
       {
        "box": {
         "id": "rt",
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
          242.4,
          64.0,
          161.2,
          22.0
         ],
         "text": "route mute freeze bypass"
        }
       },
       {
        "box": {
         "id": "mod_r1",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          134.0,
          20.0,
          45.2,
          22.0
         ],
         "text": "r ui"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "mod_r1",
          0
         ],
         "destination": [
          "mod",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "mod",
          1
         ],
         "destination": [
          "mod_s1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rt_in",
          0
         ],
         "destination": [
          "rt",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rt",
          0
         ],
         "destination": [
          "s_mute",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rt",
          1
         ],
         "destination": [
          "s_freeze",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "rt",
          2
         ],
         "destination": [
          "s_bypass",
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
      907.0,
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
      2
     ],
     "destination": [
      "tg_step0_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step0",
      3
     ],
     "destination": [
      "tg_step0_a2",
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
      "tg_step0_a1",
      0
     ],
     "destination": [
      "step0_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step0_a2",
      0
     ],
     "destination": [
      "step0_a2",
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
   }
  ]
 }
}