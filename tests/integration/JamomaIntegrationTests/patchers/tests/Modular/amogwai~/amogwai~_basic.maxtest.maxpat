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
      20.0,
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
      20.0,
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
      108.0,
      104.0,
      22.0
     ],
     "text": "p at_load",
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
       824.0,
       326.0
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
          276.0,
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
          206.0,
          276.0,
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
          250.0,
          276.0,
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
          292.0,
          276.0,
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
          338.0,
          276.0,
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
          382.0,
          276.0,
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
          712.0,
          22.0
         ],
         "text": "t b b b b b b"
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
          712.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "s zzlq_shift"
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
          606.0,
          116.0,
          91.6,
          22.0
         ],
         "text": "s zzlq_scale"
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
          512.0,
          116.0,
          80.0,
          22.0
         ],
         "text": "s zzlq_pre"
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
          418.0,
          116.0,
          80.0,
          22.0
         ],
         "text": "s zzlq_fbg"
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
          158.6,
          116.0,
          80.0,
          22.0
         ],
         "text": "s zzlq_fbt"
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
          248.0,
          116.0,
          68.4,
          20.0
         ],
         "text": "answered"
        }
       },
       {
        "box": {
         "id": "t1",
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
          160.0,
          548.0,
          22.0
         ],
         "text": "t b b b b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_zzl_shift",
         "maxclass": "newobj",
         "text": "p watch_zzl_shift",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          550.0,
          232.0,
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
           208.0,
           342.0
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
              102.0,
              72.0,
              85.8,
              22.0
             ],
             "text": "r zzl_shift"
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
              24.0,
              116.0,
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
              24.0,
              160.0,
              97.4,
              22.0
             ],
             "text": "- -344.985197"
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
              24.0,
              204.0,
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
              24.0,
              248.0,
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
              24.0,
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
              24.0,
              292.0,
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
         "id": "p_watch_zzl_scale",
         "maxclass": "newobj",
         "text": "p watch_zzl_scale",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          414.0,
          232.0,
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
           208.0,
           342.0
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
              102.0,
              72.0,
              85.8,
              22.0
             ],
             "text": "r zzl_scale"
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
              24.0,
              116.0,
              97.4,
              22.0
             ],
             "text": "float -99999."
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
              24.0,
              160.0,
              85.8,
              22.0
             ],
             "text": "- -2.038182"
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
              24.0,
              204.0,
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
              24.0,
              248.0,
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
              24.0,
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
              24.0,
              292.0,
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
         "id": "p_watch_zzl_pre",
         "maxclass": "newobj",
         "text": "p watch_zzl_pre",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          292.0,
          232.0,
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
           196.0,
           342.0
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
              102.0,
              72.0,
              74.2,
              22.0
             ],
             "text": "r zzl_pre"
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
              24.0,
              116.0,
              97.4,
              22.0
             ],
             "text": "float -99999."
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
              24.0,
              160.0,
              80.0,
              22.0
             ],
             "text": "- 6.000000"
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
              24.0,
              204.0,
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
              24.0,
              248.0,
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
              24.0,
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
              24.0,
              292.0,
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
         "id": "p_watch_zzl_fbg",
         "maxclass": "newobj",
         "text": "p watch_zzl_fbg",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          170.0,
          232.0,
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
           196.0,
           342.0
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
              102.0,
              72.0,
              74.2,
              22.0
             ],
             "text": "r zzl_fbg"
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
              24.0,
              116.0,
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
              24.0,
              160.0,
              91.6,
              22.0
             ],
             "text": "- -60.000000"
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
              24.0,
              204.0,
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
              24.0,
              248.0,
              56.8,
              22.0
             ],
             "text": "< 1.01"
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
              24.0,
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
              24.0,
              292.0,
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
         "id": "p_watch_zzl_fbt",
         "maxclass": "newobj",
         "text": "p watch_zzl_fbt",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          48.0,
          232.0,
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
           196.0,
           342.0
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
              102.0,
              72.0,
              74.2,
              22.0
             ],
             "text": "r zzl_fbt"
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
              24.0,
              116.0,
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
              24.0,
              160.0,
              80.0,
              22.0
             ],
             "text": "- 0.000000"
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
              24.0,
              204.0,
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
              24.0,
              248.0,
              56.8,
              22.0
             ],
             "text": "< 1.01"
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
              24.0,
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
              24.0,
              292.0,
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
          5
         ],
         "destination": [
          "p_watch_zzl_shift",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_zzl_shift",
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
          4
         ],
         "destination": [
          "p_watch_zzl_scale",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_zzl_scale",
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
          "t1",
          3
         ],
         "destination": [
          "p_watch_zzl_pre",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_zzl_pre",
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
          "t1",
          2
         ],
         "destination": [
          "p_watch_zzl_fbg",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_zzl_fbg",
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
          "t1",
          1
         ],
         "destination": [
          "p_watch_zzl_fbt",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_zzl_fbt",
          0
         ],
         "destination": [
          "out4",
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
      36.5,
      576.0,
      563.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/after_loading_frequency_shift_is_the_default_of_amogwai",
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
      36.5,
      481.0,
      563.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/after_loading_frequency_scale_is_the_default_of_amogwai",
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
      36.5,
      386.0,
      563.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/after_loading_limiter_preamp_is_the_default_of_amogwai",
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
      36.5,
      291.0,
      563.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/after_loading_feedback_gain_is_the_default_of_amogwai",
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
      36.5,
      196.0,
      563.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/after_loading_feedback_time_is_the_default_of_amogwai",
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
      20.0,
      635.0,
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
       1005.0,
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
         "text": "r zzam_offset"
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
          172.0,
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
          180.0,
          276.0,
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
          180.0,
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
          180.0,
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
         "text": "r zzam_puck"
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
          274.0,
          276.0,
          85.8,
          22.0
         ],
         "text": "- -0.516949"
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
          274.0,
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
          274.0,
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
          642.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzam_puck"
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
          376.0,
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
          376.0,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 0.008475"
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
          376.0,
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
          376.0,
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
          91.6,
          22.0
         ],
         "text": "r zzam_shift"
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
          468.0,
          276.0,
          97.4,
          22.0
         ],
         "text": "- -344.985197"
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
          468.0,
          364.0,
          149.6,
          22.0
         ],
         "text": "< 0.034498519746810404"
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
          756.0,
          188.0,
          91.6,
          22.0
         ],
         "text": "r zzam_scale"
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
          677.6,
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
          677.6,
          276.0,
          85.8,
          22.0
         ],
         "text": "- -2.038182"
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
          677.6,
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
          677.6,
          364.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          864.0,
          188.0,
          120.6,
          22.0
         ],
         "text": "r zzam_status_fbt"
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
          785.6,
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
          785.6,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 0.000000"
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
          785.6,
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
          785.6,
          364.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          142.0,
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
          180.0,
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
          274.0,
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
          376.0,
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
          468.0,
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
          677.6,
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
          785.6,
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
         "text": "s am_msg"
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
          350.0,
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
          724.0,
          164.0,
          440.0,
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
          152.0,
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
     "id": "step2_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      36.5,
      1008.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/default_offset"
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
      620.1,
      1008.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/default_puck_x"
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
      36.5,
      913.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/default_puck_y"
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
      620.1,
      913.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/default_frequency_shift_is_the_mix"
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
      620.1,
      818.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/default_frequency_scale_is_the_mix"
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
      620.1,
      723.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/default_feedback_time_is_the_mix"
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
      20.0,
      1067.0,
      138.4,
      22.0
     ],
     "text": "p preset_Barking_Ring",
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
       1005.0,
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
         "text": "r zzam_offset"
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
          178.0,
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
          186.0,
          248.0,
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
          186.0,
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
          186.0,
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
         "text": "r zzam_puck"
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
          292.0,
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
          280.0,
          248.0,
          85.8,
          22.0
         ],
         "text": "- -0.372881"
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
          280.0,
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
          656.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzam_puck"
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
          382.0,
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
          382.0,
          248.0,
          85.8,
          22.0
         ],
         "text": "- -0.686441"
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
          382.0,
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
          382.0,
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
          91.6,
          22.0
         ],
         "text": "r zzam_shift"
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
          569.6,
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
          569.6,
          248.0,
          91.6,
          22.0
         ],
         "text": "- 130.000000"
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
          569.6,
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
          569.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          756.0,
          160.0,
          91.6,
          22.0
         ],
         "text": "r zzam_scale"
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
          677.6,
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
          677.6,
          248.0,
          85.8,
          22.0
         ],
         "text": "- 24.000000"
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
          677.6,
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
          677.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          864.0,
          160.0,
          120.6,
          22.0
         ],
         "text": "r zzam_status_fbt"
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
          785.6,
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
          785.6,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.000000"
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
          785.6,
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
          785.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          142.0,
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
          186.0,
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
          280.0,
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
          382.0,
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
          569.6,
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
          677.6,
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
          785.6,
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
         "text": "s am_msg"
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
         "text": "menu:choose presets Barking_Ring"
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
          356.0,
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
          738.0,
          148.0,
          446.0,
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
          152.0,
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
     "id": "step3_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      36.5,
      1440.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Barking_Ring_offset"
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
      620.1,
      1440.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Barking_Ring_puck_x"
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
      36.5,
      1345.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Barking_Ring_puck_y"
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
      620.1,
      1345.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Barking_Ring_frequency_shift_is_the_mix"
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
      620.1,
      1250.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Barking_Ring_frequency_scale_is_the_mix"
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
      620.1,
      1155.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Barking_Ring_feedback_time_is_the_mix"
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
      20.0,
      1499.0,
      218.4,
      22.0
     ],
     "text": "p preset_Effervescent_Horn_Queues",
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
       1005.0,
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
         "text": "r zzam_offset"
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
          180.0,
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
         "text": "r zzam_puck"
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
          294.0,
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
          284.0,
          248.0,
          85.8,
          22.0
         ],
         "text": "- -0.347458"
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
          284.0,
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
          284.0,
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
          694.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzam_puck"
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
          384.0,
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
          384.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.008475"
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
          384.0,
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
          384.0,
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
          91.6,
          22.0
         ],
         "text": "r zzam_shift"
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
          569.6,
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
          569.6,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.000000"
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
          569.6,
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
          569.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          756.0,
          160.0,
          91.6,
          22.0
         ],
         "text": "r zzam_scale"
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
          677.6,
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
          677.6,
          248.0,
          85.8,
          22.0
         ],
         "text": "- -4.153095"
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
          677.6,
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
          677.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          864.0,
          160.0,
          120.6,
          22.0
         ],
         "text": "r zzam_status_fbt"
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
          785.6,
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
          785.6,
          248.0,
          85.8,
          22.0
         ],
         "text": "- 89.300966"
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
          785.6,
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
          785.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          142.0,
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
          284.0,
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
          384.0,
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
          569.6,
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
          677.6,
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
          785.6,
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
         "text": "s am_msg"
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
         "text": "menu:choose presets Effervescent_Horn_Queues"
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
          358.0,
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
          776.0,
          148.0,
          448.0,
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
          152.0,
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
     "id": "step4_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      36.5,
      1967.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Effervescent_Horn_Queues_offset"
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
      36.5,
      1872.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Effervescent_Horn_Queues_puck_x"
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
      620.1,
      1872.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Effervescent_Horn_Queues_puck_y"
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
      36.5,
      1777.0,
      563.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Effervescent_Horn_Queues_frequency_shift_is_the_mix",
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
      620.1,
      1682.0,
      563.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Effervescent_Horn_Queues_frequency_scale_is_the_mix",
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
      620.1,
      1587.0,
      563.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Effervescent_Horn_Queues_feedback_time_is_the_mix",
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
      20.0,
      2026.0,
      213.4,
      22.0
     ],
     "text": "p preset_Globe_of_Smeary_Echoes",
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
       1005.0,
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
         "text": "r zzam_offset"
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
          180.0,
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
         "text": "r zzam_puck"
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
          292.0,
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
          292.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.491525"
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
          292.0,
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
          292.0,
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
          684.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzam_puck"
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
          684.0,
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
          382.0,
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
          382.0,
          248.0,
          85.8,
          22.0
         ],
         "text": "- -0.508475"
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
          382.0,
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
          382.0,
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
          91.6,
          22.0
         ],
         "text": "r zzam_shift"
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
          569.6,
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
          569.6,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.000000"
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
          569.6,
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
          569.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          756.0,
          160.0,
          91.6,
          22.0
         ],
         "text": "r zzam_scale"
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
          677.6,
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
          677.6,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.000000"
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
          677.6,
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
          677.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          864.0,
          160.0,
          120.6,
          22.0
         ],
         "text": "r zzam_status_fbt"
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
          785.6,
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
          785.6,
          248.0,
          91.6,
          22.0
         ],
         "text": "- 135.664400"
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
          785.6,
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
          785.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          142.0,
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
          292.0,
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
          382.0,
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
          569.6,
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
          677.6,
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
          785.6,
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
         "text": "s am_msg"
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
          404.0,
          116.0,
          265.6,
          22.0
         ],
         "text": "menu:choose presets Globe_of_Smeary_Echoes"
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
          356.0,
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
          766.0,
          148.0,
          446.0,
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
          152.0,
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
     "id": "step5_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      36.5,
      2494.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Globe_of_Smeary_Echoes_offset"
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
      36.5,
      2399.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Globe_of_Smeary_Echoes_puck_x"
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
      620.1,
      2399.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Globe_of_Smeary_Echoes_puck_y"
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
      36.5,
      2304.0,
      563.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Globe_of_Smeary_Echoes_frequency_shift_is_the_mix",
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
      620.1,
      2209.0,
      563.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Globe_of_Smeary_Echoes_frequency_scale_is_the_mix",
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
      620.1,
      2114.0,
      563.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Globe_of_Smeary_Echoes_feedback_time_is_the_mix",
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
      20.0,
      2553.0,
      172.2,
      22.0
     ],
     "text": "p preset_Scratching_Ranges",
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
       1005.0,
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
         "text": "r zzam_offset"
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
          180.0,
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
         "text": "r zzam_puck"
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
          292.0,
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
          292.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.050847"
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
          292.0,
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
          292.0,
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
          672.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzam_puck"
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
          672.0,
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
          382.0,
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
          382.0,
          248.0,
          85.8,
          22.0
         ],
         "text": "- -0.000000"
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
          382.0,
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
          382.0,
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
          91.6,
          22.0
         ],
         "text": "r zzam_shift"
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
          569.6,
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
          569.6,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 1.000000"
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
          569.6,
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
          569.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          756.0,
          160.0,
          91.6,
          22.0
         ],
         "text": "r zzam_scale"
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
          677.6,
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
          677.6,
          248.0,
          85.8,
          22.0
         ],
         "text": "- -2.949180"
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
          677.6,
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
          677.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          864.0,
          160.0,
          120.6,
          22.0
         ],
         "text": "r zzam_status_fbt"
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
          785.6,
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
          785.6,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.000000"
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
          785.6,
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
          785.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          142.0,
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
          292.0,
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
          382.0,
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
          569.6,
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
          677.6,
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
          785.6,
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
         "text": "s am_msg"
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
          420.0,
          116.0,
          236.6,
          22.0
         ],
         "text": "menu:choose presets Scratching_Ranges"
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
          356.0,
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
          754.0,
          148.0,
          446.0,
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
          152.0,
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
      36.5,
      3021.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Scratching_Ranges_offset"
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
      36.5,
      2926.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Scratching_Ranges_puck_x"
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
      620.1,
      2926.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Scratching_Ranges_puck_y"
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
      36.5,
      2831.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Scratching_Ranges_frequency_shift_is_the_mix"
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
      620.1,
      2736.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Scratching_Ranges_frequency_scale_is_the_mix"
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
      620.1,
      2641.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Scratching_Ranges_feedback_time_is_the_mix"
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
      20.0,
      3080.0,
      155.0,
      22.0
     ],
     "text": "p preset_Shakin'_Remora",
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
       1005.0,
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
         "text": "r zzam_offset"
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
          178.0,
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
          186.0,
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
          186.0,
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
          186.0,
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
         "text": "r zzam_puck"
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
          290.0,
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
          290.0,
          248.0,
          85.8,
          22.0
         ],
         "text": "- -0.796610"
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
          290.0,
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
          290.0,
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
          662.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzam_puck"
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
          662.0,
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
          384.0,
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
          384.0,
          248.0,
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
          384.0,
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
          384.0,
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
          91.6,
          22.0
         ],
         "text": "r zzam_shift"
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
          569.6,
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
          569.6,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.010000"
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
          569.6,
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
          569.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          756.0,
          160.0,
          91.6,
          22.0
         ],
         "text": "r zzam_scale"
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
          677.6,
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
          677.6,
          248.0,
          91.6,
          22.0
         ],
         "text": "- -24.000000"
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
          677.6,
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
          677.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          864.0,
          160.0,
          120.6,
          22.0
         ],
         "text": "r zzam_status_fbt"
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
          785.6,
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
          785.6,
          248.0,
          91.6,
          22.0
         ],
         "text": "- 150.000000"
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
          785.6,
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
          785.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          142.0,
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
          186.0,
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
          290.0,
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
          384.0,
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
          569.6,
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
          677.6,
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
          785.6,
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
         "text": "s am_msg"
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
          428.0,
          116.0,
          219.2,
          22.0
         ],
         "text": "menu:choose presets Shakin'_Remora"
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
          354.0,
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
          744.0,
          192.0,
          448.0,
          192.0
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
          152.0,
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
      36.5,
      3453.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Shakin'_Remora_offset"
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
      620.1,
      3453.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Shakin'_Remora_puck_x"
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
      36.5,
      3358.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Shakin'_Remora_puck_y"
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
      620.1,
      3358.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Shakin'_Remora_frequency_shift_is_the_mix"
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
      620.1,
      3263.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Shakin'_Remora_frequency_scale_is_the_mix"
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
      620.1,
      3168.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Shakin'_Remora_feedback_time_is_the_mix"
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
      20.0,
      3512.0,
      149.6,
      22.0
     ],
     "text": "p preset_Slap_Labyrinth",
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
       1005.0,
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
         "text": "r zzam_offset"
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
          180.0,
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
         "text": "r zzam_puck"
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
          292.0,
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
          292.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.864407"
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
          292.0,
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
          292.0,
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
          662.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzam_puck"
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
          662.0,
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
          382.0,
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
          382.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.194915"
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
          382.0,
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
          382.0,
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
          91.6,
          22.0
         ],
         "text": "r zzam_shift"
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
          569.6,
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
          569.6,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 1.000000"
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
          569.6,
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
          569.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          756.0,
          160.0,
          91.6,
          22.0
         ],
         "text": "r zzam_scale"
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
          677.6,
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
          677.6,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 1.000032"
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
          677.6,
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
          677.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          864.0,
          160.0,
          120.6,
          22.0
         ],
         "text": "r zzam_status_fbt"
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
          785.6,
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
          785.6,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 9.790200"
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
          785.6,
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
          785.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          142.0,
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
          292.0,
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
          382.0,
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
          569.6,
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
          677.6,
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
          785.6,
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
         "text": "s am_msg"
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
          428.0,
          116.0,
          219.2,
          22.0
         ],
         "text": "menu:choose presets Slap_Labyrinth"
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
          356.0,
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
          744.0,
          192.0,
          446.0,
          192.0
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
          152.0,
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
     "id": "step8_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      36.5,
      3885.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Slap_Labyrinth_offset"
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
      620.1,
      3885.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Slap_Labyrinth_puck_x"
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
      36.5,
      3790.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Slap_Labyrinth_puck_y"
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
      620.1,
      3790.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Slap_Labyrinth_frequency_shift_is_the_mix"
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
      620.1,
      3695.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Slap_Labyrinth_frequency_scale_is_the_mix"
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
      620.1,
      3600.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Slap_Labyrinth_feedback_time_is_the_mix"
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
      20.0,
      3944.0,
      169.4,
      22.0
     ],
     "text": "p preset_Swamp_Taxonomy",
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
       1005.0,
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
         "text": "r zzam_offset"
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
          180.0,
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
         "text": "r zzam_puck"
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
          292.0,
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
          292.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.593220"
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
          292.0,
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
          292.0,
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
          662.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzam_puck"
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
          662.0,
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
          382.0,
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
          382.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.618644"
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
          382.0,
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
          382.0,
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
          91.6,
          22.0
         ],
         "text": "r zzam_shift"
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
          569.6,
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
          569.6,
          248.0,
          91.6,
          22.0
         ],
         "text": "- 200.000000"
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
          569.6,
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
          569.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          756.0,
          160.0,
          91.6,
          22.0
         ],
         "text": "r zzam_scale"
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
          677.6,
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
          677.6,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.000000"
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
          677.6,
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
          677.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          864.0,
          160.0,
          120.6,
          22.0
         ],
         "text": "r zzam_status_fbt"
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
          785.6,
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
          785.6,
          248.0,
          91.6,
          22.0
         ],
         "text": "- 100.000000"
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
          785.6,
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
          785.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          142.0,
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
          292.0,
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
          382.0,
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
          569.6,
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
          677.6,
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
          785.6,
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
         "text": "s am_msg"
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
          428.0,
          116.0,
          219.2,
          22.0
         ],
         "text": "menu:choose presets Swamp_Taxonomy"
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
          356.0,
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
          744.0,
          192.0,
          446.0,
          192.0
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
          152.0,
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
      36.5,
      4412.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Swamp_Taxonomy_offset"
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
      36.5,
      4317.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Swamp_Taxonomy_puck_x"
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
      620.1,
      4317.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Swamp_Taxonomy_puck_y"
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
      36.5,
      4222.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Swamp_Taxonomy_frequency_shift_is_the_mix"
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
      620.1,
      4127.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Swamp_Taxonomy_frequency_scale_is_the_mix"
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
      620.1,
      4032.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Swamp_Taxonomy_feedback_time_is_the_mix"
    }
   },
   {
    "box": {
     "id": "step10",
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
      4471.0,
      177.4,
      22.0
     ],
     "text": "p preset_The_Queasy_Cruise",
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
       1005.0,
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
         "text": "r zzam_offset"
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
          184.0,
          276.0,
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
          184.0,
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
          184.0,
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
         "text": "r zzam_puck"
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
          286.0,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 0.413168"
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
          286.0,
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
          672.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzam_puck"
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
          672.0,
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
          376.0,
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
          376.0,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 0.910655"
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
          376.0,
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
          376.0,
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
          91.6,
          22.0
         ],
         "text": "r zzam_shift"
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
          466.0,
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
          466.0,
          276.0,
          97.4,
          22.0
         ],
         "text": "- -214.294116"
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
          466.0,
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
          466.0,
          364.0,
          149.6,
          22.0
         ],
         "text": "< 0.021429411588829748"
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
          756.0,
          188.0,
          91.6,
          22.0
         ],
         "text": "r zzam_scale"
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
          677.6,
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
          677.6,
          276.0,
          91.6,
          22.0
         ],
         "text": "- -22.988094"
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
          677.6,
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
          677.6,
          364.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          864.0,
          188.0,
          120.6,
          22.0
         ],
         "text": "r zzam_status_fbt"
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
          785.6,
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
          785.6,
          276.0,
          85.8,
          22.0
         ],
         "text": "- 50.687665"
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
          785.6,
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
          785.6,
          364.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          142.0,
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
          184.0,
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
          286.0,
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
          376.0,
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
          466.0,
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
          677.6,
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
          785.6,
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
         "text": "s am_msg"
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
          420.0,
          116.0,
          236.6,
          22.0
         ],
         "text": "menu:choose presets The_Queasy_Cruise"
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
          350.0,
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
          754.0,
          164.0,
          440.0,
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
          152.0,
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
     "id": "step10_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      36.5,
      4939.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/The_Queasy_Cruise_offset"
    }
   },
   {
    "box": {
     "id": "step10_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      36.5,
      4844.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/The_Queasy_Cruise_puck_x"
    }
   },
   {
    "box": {
     "id": "step10_a2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620.1,
      4844.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/The_Queasy_Cruise_puck_y"
    }
   },
   {
    "box": {
     "id": "step10_a3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      36.5,
      4749.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/The_Queasy_Cruise_frequency_shift_is_the_mix"
    }
   },
   {
    "box": {
     "id": "step10_a4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620.1,
      4654.0,
      563.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/The_Queasy_Cruise_frequency_scale_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step10_a5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620.1,
      4559.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/The_Queasy_Cruise_feedback_time_is_the_mix"
    }
   },
   {
    "box": {
     "id": "step11",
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
      4998.0,
      163.0,
      22.0
     ],
     "text": "p preset_Try_The_Corners",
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
       1005.0,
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
         "text": "r zzam_offset"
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
          180.0,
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
         "text": "- 9.000000"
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
         "text": "r zzam_puck"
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
          294.0,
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
          294.0,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.525424"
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
          294.0,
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
          294.0,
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
         "text": "r zzam_puck"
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
          384.0,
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
          384.0,
          248.0,
          85.8,
          22.0
         ],
         "text": "- -0.525424"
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
          384.0,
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
          384.0,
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
          91.6,
          22.0
         ],
         "text": "r zzam_shift"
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
          569.6,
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
          569.6,
          248.0,
          91.6,
          22.0
         ],
         "text": "- 165.619203"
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
          569.6,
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
          569.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          756.0,
          160.0,
          91.6,
          22.0
         ],
         "text": "r zzam_scale"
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
          677.6,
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
          677.6,
          248.0,
          85.8,
          22.0
         ],
         "text": "- -0.343802"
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
          677.6,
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
          677.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          864.0,
          160.0,
          120.6,
          22.0
         ],
         "text": "r zzam_status_fbt"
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
          785.6,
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
          785.6,
          248.0,
          91.6,
          22.0
         ],
         "text": "- 105.650003"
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
          785.6,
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
          785.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          142.0,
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
          294.0,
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
          384.0,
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
          569.6,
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
          677.6,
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
          785.6,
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
         "text": "s am_msg"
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
         "text": "menu:choose presets Try_The_Corners"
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
          358.0,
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
          192.0,
          448.0,
          192.0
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
          152.0,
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
      36.5,
      5466.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Try_The_Corners_offset"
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
      36.5,
      5371.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Try_The_Corners_puck_x"
    }
   },
   {
    "box": {
     "id": "step11_a2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620.1,
      5371.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Try_The_Corners_puck_y"
    }
   },
   {
    "box": {
     "id": "step11_a3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      36.5,
      5276.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Try_The_Corners_frequency_shift_is_the_mix"
    }
   },
   {
    "box": {
     "id": "step11_a4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620.1,
      5181.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Try_The_Corners_frequency_scale_is_the_mix"
    }
   },
   {
    "box": {
     "id": "step11_a5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620.1,
      5086.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Try_The_Corners_feedback_time_is_the_mix"
    }
   },
   {
    "box": {
     "id": "step12",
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
      5525.0,
      118.0,
      22.0
     ],
     "text": "p preset_Midnight!",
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
       1005.0,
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
         "text": "r zzam_offset"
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
          85.8,
          22.0
         ],
         "text": "- 10.000000"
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
          178.0,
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
         "text": "r zzam_puck"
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
          85.8,
          22.0
         ],
         "text": "- -0.525424"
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
          648.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzam_puck"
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
          648.0,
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
          382.0,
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
          382.0,
          248.0,
          85.8,
          22.0
         ],
         "text": "- -0.483051"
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
          382.0,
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
          382.0,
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
          91.6,
          22.0
         ],
         "text": "r zzam_shift"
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
          569.6,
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
          569.6,
          248.0,
          91.6,
          22.0
         ],
         "text": "- 100.000000"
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
          569.6,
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
          569.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          756.0,
          160.0,
          91.6,
          22.0
         ],
         "text": "r zzam_scale"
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
          677.6,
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
          677.6,
          248.0,
          91.6,
          22.0
         ],
         "text": "- -47.783904"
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
          677.6,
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
          677.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          864.0,
          160.0,
          120.6,
          22.0
         ],
         "text": "r zzam_status_fbt"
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
          785.6,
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
          785.6,
          248.0,
          80.0,
          22.0
         ],
         "text": "- 0.000000"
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
          785.6,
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
          785.6,
          336.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          140.0,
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
          178.0,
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
          382.0,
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
          569.6,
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
          677.6,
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
          785.6,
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
         "text": "s am_msg"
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
          442.0,
          116.0,
          190.2,
          22.0
         ],
         "text": "menu:choose presets Midnight!"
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
          730.0,
          148.0,
          446.0,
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
          150.0,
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
     "id": "step12_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      36.5,
      5898.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Midnight!_offset"
    }
   },
   {
    "box": {
     "id": "step12_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620.1,
      5898.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Midnight!_puck_x"
    }
   },
   {
    "box": {
     "id": "step12_a2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      36.5,
      5803.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Midnight!_puck_y"
    }
   },
   {
    "box": {
     "id": "step12_a3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620.1,
      5803.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Midnight!_frequency_shift_is_the_mix"
    }
   },
   {
    "box": {
     "id": "step12_a4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620.1,
      5708.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Midnight!_frequency_scale_is_the_mix"
    }
   },
   {
    "box": {
     "id": "step12_a5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620.1,
      5613.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Midnight!_feedback_time_is_the_mix"
    }
   },
   {
    "box": {
     "id": "step13",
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
      5957.0,
      201.2,
      22.0
     ],
     "text": "p preset_Watch_out_for_Gizmo...",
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
       1005.0,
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
         "text": "r zzam_offset"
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
          168.0,
          276.0,
          85.8,
          22.0
         ],
         "text": "- 11.000000"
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
         "text": "r zzam_puck"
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
          85.8,
          22.0
         ],
         "text": "- -0.508475"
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
          684.0,
          72.0,
          85.8,
          22.0
         ],
         "text": "r zzam_puck"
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
          684.0,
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
          374.0,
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
          374.0,
          276.0,
          85.8,
          22.0
         ],
         "text": "- -0.016949"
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
          374.0,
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
          374.0,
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
          91.6,
          22.0
         ],
         "text": "r zzam_shift"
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
          474.0,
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
          474.0,
          276.0,
          97.4,
          22.0
         ],
         "text": "- -325.376615"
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
          474.0,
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
          474.0,
          364.0,
          149.6,
          22.0
         ],
         "text": "< 0.032537661528822606"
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
          756.0,
          188.0,
          91.6,
          22.0
         ],
         "text": "r zzam_scale"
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
          677.6,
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
          677.6,
          276.0,
          85.8,
          22.0
         ],
         "text": "- -3.218229"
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
          677.6,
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
          677.6,
          364.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          864.0,
          188.0,
          120.6,
          22.0
         ],
         "text": "r zzam_status_fbt"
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
          785.6,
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
          785.6,
          276.0,
          80.0,
          22.0
         ],
         "text": "- 0.000000"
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
          785.6,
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
          785.6,
          364.0,
          56.8,
          22.0
         ],
         "text": "< 0.02"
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
          140.0,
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
          374.0,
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
          474.0,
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
          677.6,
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
          785.6,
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
         "text": "s am_msg"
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
          404.0,
          116.0,
          265.6,
          22.0
         ],
         "text": "menu:choose presets Watch_out_for_Gizmo..."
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
          766.0,
          164.0,
          438.0,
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
          150.0,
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
     "id": "step13_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      36.5,
      6425.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Watch_out_for_Gizmo..._offset"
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
      36.5,
      6330.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Watch_out_for_Gizmo..._puck_x"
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
      620.1,
      6330.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Watch_out_for_Gizmo..._puck_y"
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
      36.5,
      6235.0,
      563.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Watch_out_for_Gizmo..._frequency_shift_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step13_a4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620.1,
      6140.0,
      563.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Watch_out_for_Gizmo..._frequency_scale_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step13_a5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620.1,
      6045.0,
      563.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/Watch_out_for_Gizmo..._feedback_time_is_the_mix",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step14",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      6484.0,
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
       398.0,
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
          91.6,
          22.0
         ],
         "text": "r zzam_shift"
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
          97.4,
          22.0
         ],
         "text": "- -131.122997"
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
         "text": "< 0.05"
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
     "id": "step14_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      36.5,
      6572.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/moving_the_puck_changes_the_mix"
    }
   },
   {
    "box": {
     "id": "step15",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      6631.0,
      121.8,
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
       398.0,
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
          91.6,
          22.0
         ],
         "text": "r zzam_shift"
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
          80.0,
          22.0
         ],
         "text": "- 0.007714"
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
         "text": "< 0.05"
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
     "id": "step15_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      36.5,
      6719.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/offset_5_mixes_other_presets"
    }
   },
   {
    "box": {
     "id": "step16",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      6778.0,
      94.8,
      22.0
     ],
     "text": "p shifter_setup",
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
       582.0,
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
          488.0,
          22.0
         ],
         "text": "t b 100. -60. 0. 0. 300."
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
          74.2,
          22.0
         ],
         "text": "s s_shift"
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
          395.2,
          116.0,
          74.2,
          22.0
         ],
         "text": "s s_scale"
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
          320.0,
          116.0,
          62.6,
          22.0
         ],
         "text": "s s_pre"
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
          242.0,
          116.0,
          62.6,
          22.0
         ],
         "text": "s s_fbg"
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
          68.4,
          22.0
         ],
         "text": "s s_amix"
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
     "id": "step17",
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
      6822.0,
      133.2,
      22.0
     ],
     "text": "p a_signal_is_shifted",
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
       684.0,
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
          86.0,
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
          130.0,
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
          180.0,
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
          218.0,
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
          262.0,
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
          306.0,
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
          107.0,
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
          398.0,
          116.0,
          265.6,
          22.0
         ],
         "text": "s amogwai~_basic_a_signal_is_shifted_begin"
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
         "text": "delay 3500"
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
          264.0,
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
          212.0,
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
          284.0,
          22.0
         ],
         "text": "t b b b b b b b"
        }
       },
       {
        "box": {
         "id": "p_watch_m600",
         "maxclass": "newobj",
         "text": "p watch_m600",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          284.0,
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
             "id": "p_watch_m600_min",
             "maxclass": "newobj",
             "text": "p watch_m600_min",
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
                 "text": "r m600_min"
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
                 "text": "r amogwai~_basic_a_signal_is_shifted_begin"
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
                 "text": "< 0.03"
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
             "id": "p_watch_m600_max",
             "maxclass": "newobj",
             "text": "p watch_m600_max",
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
               430.0,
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
                 "text": "r m600_max"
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
                 "text": "r amogwai~_basic_a_signal_is_shifted_begin"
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
                 "text": "< 0.03"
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
              "p_watch_m600_min",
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
              "p_watch_m600_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_m600_min",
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
              "p_watch_m600_max",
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
         "id": "p_watch_m300",
         "maxclass": "newobj",
         "text": "p watch_m300",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          180.0,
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
             "id": "p_watch_m300_min",
             "maxclass": "newobj",
             "text": "p watch_m300_min",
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
               430.0,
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
                 "text": "r m300_min"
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
                  265.6,
                  22.0
                 ],
                 "text": "r amogwai~_basic_a_signal_is_shifted_begin"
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
                 "text": "< 0.03"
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
             "id": "p_watch_m300_max",
             "maxclass": "newobj",
             "text": "p watch_m300_max",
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
               430.0,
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
                 "text": "r m300_max"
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
                  265.6,
                  22.0
                 ],
                 "text": "r amogwai~_basic_a_signal_is_shifted_begin"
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
                 "text": "< 0.03"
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
              "p_watch_m300_min",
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
              "p_watch_m300_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_m300_min",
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
              "p_watch_m300_max",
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
         "id": "p_watch_ret600",
         "maxclass": "newobj",
         "text": "p watch_ret600",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          64.0,
          380.0,
          100.39999999999999,
          22.0
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {},
          "classnamespace": "box",
          "rect": [
           100.0,
           100.0,
           309.0,
           166.0
          ],
          "boxes": [
           {
            "box": {
             "id": "p_watch_ret600_min",
             "maxclass": "newobj",
             "text": "p watch_ret600_min",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              72.0,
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
               440.0,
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
                  91.6,
                  22.0
                 ],
                 "text": "r ret600_min"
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
                  154.0,
                  72.0,
                  265.6,
                  22.0
                 ],
                 "text": "r amogwai~_basic_a_signal_is_shifted_begin"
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
                  56.8,
                  22.0
                 ],
                 "text": "- 0.25"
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
                 "text": "< 0.05"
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
             "id": "p_watch_ret600_max",
             "maxclass": "newobj",
             "text": "p watch_ret600_max",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              160.0,
              72.0,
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
               440.0,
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
                  48.0,
                  116.0,
                  91.6,
                  22.0
                 ],
                 "text": "r ret600_max"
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
                  154.0,
                  72.0,
                  265.6,
                  22.0
                 ],
                 "text": "r amogwai~_basic_a_signal_is_shifted_begin"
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
                 "text": "- 0.25"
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
                  56.8,
                  22.0
                 ],
                 "text": "< 0.05"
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
              160.0,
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
              160.0,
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
              "p_watch_ret600_min",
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
              "p_watch_ret600_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "p_watch_ret600_min",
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
              "p_watch_ret600_max",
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
          6
         ],
         "destination": [
          "p_watch_m600",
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
          "p_watch_m600",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_m600",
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
          "p_watch_m600",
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
          "p_watch_m300",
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
          "p_watch_m300",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_m300",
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
          "p_watch_m300",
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
          "p_watch_ret600",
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
          "p_watch_ret600",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_ret600",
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
          "p_watch_ret600",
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
     "id": "step17_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      36.5,
      7195.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/shifted_to_600_hz_min"
    }
   },
   {
    "box": {
     "id": "step17_a1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620.1,
      7195.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/shifted_to_600_hz_max"
    }
   },
   {
    "box": {
     "id": "step17_a2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      36.5,
      7100.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/nothing_left_at_300_hz_min"
    }
   },
   {
    "box": {
     "id": "step17_a3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620.1,
      7100.0,
      563.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/nothing_left_at_300_hz_max"
    }
   },
   {
    "box": {
     "id": "step17_a4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620.1,
      7005.0,
      563.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/the_return_audio_out_L_of_the_shifter_has_it_min",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step17_a5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620.1,
      6910.0,
      563.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/amogwai~/basic/the_return_audio_out_L_of_the_shifter_has_it_max",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step18",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      7254.0,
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
      20.0,
      7298.0,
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
      36.5,
      532.0,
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
      36.5,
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
      36.5,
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
      36.5,
      247.0,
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
      36.5,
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
      36.5,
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
      620.1,
      964.0,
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
      36.5,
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
      620.1,
      869.0,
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
      620.1,
      774.0,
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
      620.1,
      679.0,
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
      36.5,
      1396.0,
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
      620.1,
      1396.0,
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
      36.5,
      1301.0,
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
      620.1,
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
      620.1,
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
      620.1,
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
      36.5,
      1923.0,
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
      36.5,
      1828.0,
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
      620.1,
      1828.0,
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
      36.5,
      1733.0,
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
      620.1,
      1638.0,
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
      620.1,
      1543.0,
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
      36.5,
      2450.0,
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
      36.5,
      2355.0,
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
      620.1,
      2355.0,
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
      36.5,
      2260.0,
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
      620.1,
      2165.0,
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
      620.1,
      2070.0,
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
      36.5,
      2977.0,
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
      36.5,
      2882.0,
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
      620.1,
      2882.0,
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
      36.5,
      2787.0,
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
      620.1,
      2692.0,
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
      620.1,
      2597.0,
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
      36.5,
      3409.0,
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
      620.1,
      3409.0,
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
      36.5,
      3314.0,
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
      620.1,
      3314.0,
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
      620.1,
      3219.0,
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
      620.1,
      3124.0,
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
      36.5,
      3841.0,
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
      620.1,
      3841.0,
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
      36.5,
      3746.0,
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
      620.1,
      3746.0,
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
      620.1,
      3651.0,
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
      620.1,
      3556.0,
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
      36.5,
      4368.0,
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
      36.5,
      4273.0,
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
      620.1,
      4273.0,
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
      36.5,
      4178.0,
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
      620.1,
      4083.0,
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
      620.1,
      3988.0,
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
      36.5,
      4895.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step10_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      36.5,
      4800.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step10_a2",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      620.1,
      4800.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step10_a3",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      36.5,
      4705.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step10_a4",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      620.1,
      4610.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step10_a5",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      620.1,
      4515.0,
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
      36.5,
      5422.0,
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
      36.5,
      5327.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step11_a2",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      620.1,
      5327.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step11_a3",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      36.5,
      5232.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step11_a4",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      620.1,
      5137.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step11_a5",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      620.1,
      5042.0,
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
      36.5,
      5854.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step12_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      620.1,
      5854.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step12_a2",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      36.5,
      5759.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step12_a3",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      620.1,
      5759.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step12_a4",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      620.1,
      5664.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step12_a5",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      620.1,
      5569.0,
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
      36.5,
      6381.0,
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
      36.5,
      6286.0,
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
      620.1,
      6286.0,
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
      36.5,
      6191.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step13_a4",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      620.1,
      6096.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step13_a5",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      620.1,
      6001.0,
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
      36.5,
      6528.0,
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
      36.5,
      6675.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step17_a0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      36.5,
      7151.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step17_a1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      620.1,
      7151.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step17_a2",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      36.5,
      7056.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step17_a3",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      620.1,
      7056.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step17_a4",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      620.1,
      6961.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step17_a5",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      620.1,
      6866.0,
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
      70.0,
      7372.0,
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
          304.0,
          164.0,
          120.0,
          22.0
         ],
         "text": "amogwai~.model am"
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
          304.0,
          92.0,
          40.0,
          22.0
         ],
         "text": "*~ 0.5"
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
          528.0,
          236.0,
          39.0,
          22.0
         ],
         "text": "click~"
        }
       },
       {
        "box": {
         "id": "ret",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          528.0,
          139.0,
          169.0,
          22.0
         ],
         "text": "j.receive~ /am/dsp/audio/out.L"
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
          528.0,
          164.0,
          56.0,
          22.0
         ],
         "text": "r a_reset"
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
          304.0,
          20.0,
          66.0,
          22.0
         ],
         "text": "cycle~ 300"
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
          345.0,
          51.0,
          22.0
         ],
         "patcher": {
          "rect": [
           100.0,
           100.0,
           1173.6,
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
             "id": "o64",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              212.4,
              1122.0,
              85.8,
              22.0
             ],
             "text": "s zzl_shift"
            }
           },
           {
            "box": {
             "id": "rin65",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              212.4,
              1034.0,
              91.6,
              22.0
             ],
             "text": "r zzlq_shift"
            }
           },
           {
            "box": {
             "id": "zl_shift",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 3,
             "outlettype": [
              "",
              "",
              ""
             ],
             "patching_rect": [
              212.4000000000001,
              1078.0,
              213.4,
              22.0
             ],
             "text": "j.receive /am/dsp/frequency/shift"
            }
           },
           {
            "box": {
             "id": "o67",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              465.8000000000002,
              1122.0,
              85.8,
              22.0
             ],
             "text": "s zzl_scale"
            }
           },
           {
            "box": {
             "id": "rin68",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              465.8000000000002,
              1034.0,
              91.6,
              22.0
             ],
             "text": "r zzlq_scale"
            }
           },
           {
            "box": {
             "id": "zl_scale",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 3,
             "outlettype": [
              "",
              "",
              ""
             ],
             "patching_rect": [
              465.8000000000002,
              1078.0,
              213.4,
              22.0
             ],
             "text": "j.receive /am/dsp/frequency/scale"
            }
           },
           {
            "box": {
             "id": "o70",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              719.2000000000003,
              1122.0,
              74.2,
              22.0
             ],
             "text": "s zzl_pre"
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
              719.2000000000003,
              1034.0,
              80.0,
              22.0
             ],
             "text": "r zzlq_pre"
            }
           },
           {
            "box": {
             "id": "zl_pre",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 3,
             "outlettype": [
              "",
              "",
              ""
             ],
             "patching_rect": [
              719.2000000000003,
              1078.0,
              207.6,
              22.0
             ],
             "text": "j.receive /am/dsp/limiter/preamp"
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
              1272.0,
              74.2,
              22.0
             ],
             "text": "s zzl_fbg"
            }
           },
           {
            "box": {
             "id": "rin74",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              20.0,
              1184.0,
              80.0,
              22.0
             ],
             "text": "r zzlq_fbg"
            }
           },
           {
            "box": {
             "id": "zl_fbg",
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
              1228.0,
              201.8,
              22.0
             ],
             "text": "j.receive /am/dsp/feedback/gain"
            }
           },
           {
            "box": {
             "id": "o76",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              265.8,
              1272.0,
              74.2,
              22.0
             ],
             "text": "s zzl_fbt"
            }
           },
           {
            "box": {
             "id": "rin77",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              265.8000000000002,
              1184.0,
              80.0,
              22.0
             ],
             "text": "r zzlq_fbt"
            }
           },
           {
            "box": {
             "id": "zl_fbt",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 3,
             "outlettype": [
              "",
              "",
              ""
             ],
             "patching_rect": [
              265.8,
              1228.0,
              201.8,
              22.0
             ],
             "text": "j.receive /am/dsp/feedback/time"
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
              459.8,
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
              459.8,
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
              104.0,
              1034.0,
              68.4,
              22.0
             ],
             "text": "r am_msg"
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
              104.0,
              1078.0,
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
                 "text": "j.view /am"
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
             "id": "o35",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              889.4,
              610.0,
              97.4,
              22.0
             ],
             "text": "s zzam_offset"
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
              889.4000000000001,
              566.0,
              178.6,
              22.0
             ],
             "text": "j.receive /am/preset_offset"
            }
           },
           {
            "box": {
             "id": "o39",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              403.0,
              760.0,
              85.8,
              22.0
             ],
             "text": "s zzam_puck"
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
              285.0,
              716.0,
              242.4,
              22.0
             ],
             "text": "j.receive /am/hipnoscope/puck_position"
            }
           },
           {
            "box": {
             "id": "o43",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              887.4000000000001,
              760.0,
              91.6,
              22.0
             ],
             "text": "s zzam_shift"
            }
           },
           {
            "box": {
             "id": "rc_shift",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 3,
             "outlettype": [
              "",
              "",
              ""
             ],
             "patching_rect": [
              887.4,
              716.0,
              213.4,
              22.0
             ],
             "text": "j.receive /am/dsp/frequency/shift"
            }
           },
           {
            "box": {
             "id": "o47",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              336.0,
              866.0,
              91.6,
              22.0
             ],
             "text": "s zzam_scale"
            }
           },
           {
            "box": {
             "id": "rc_scale",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 3,
             "outlettype": [
              "",
              "",
              ""
             ],
             "patching_rect": [
              256.0,
              822.0,
              213.4,
              22.0
             ],
             "text": "j.receive /am/dsp/frequency/scale"
            }
           },
           {
            "box": {
             "id": "o49",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              513.4,
              866.0,
              120.6,
              22.0
             ],
             "text": "s zzam_status_fbt"
            }
           },
           {
            "box": {
             "id": "rc_status_fbt",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 3,
             "outlettype": [
              "",
              "",
              ""
             ],
             "patching_rect": [
              513.4000000000001,
              822.0,
              201.8,
              22.0
             ],
             "text": "j.receive /am/dsp/feedback/time"
            }
           },
           {
            "box": {
             "id": "o53",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              20.0,
              972.0,
              80.0,
              22.0
             ],
             "text": "s zzam_pre"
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
              20.0,
              928.0,
              207.6,
              22.0
             ],
             "text": "j.receive /am/dsp/limiter/preamp"
            }
           },
           {
            "box": {
             "id": "o57",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              492.0,
              972.0,
              80.0,
              22.0
             ],
             "text": "s zzam_fbg"
            }
           },
           {
            "box": {
             "id": "rc_fbg",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 3,
             "outlettype": [
              "",
              "",
              ""
             ],
             "patching_rect": [
              492.0,
              928.0,
              201.8,
              22.0
             ],
             "text": "j.receive /am/dsp/feedback/gain"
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
              935.0,
              972.0,
              85.8,
              22.0
             ],
             "text": "s zzam_amix"
            }
           },
           {
            "box": {
             "id": "rc_amix",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 3,
             "outlettype": [
              "",
              "",
              ""
             ],
             "patching_rect": [
              935.0,
              928.0,
              178.6,
              22.0
             ],
             "text": "j.receive /am/dsp/audio/mix"
            }
           },
           {
            "box": {
             "id": "rin33",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              688.2,
              566.0,
              80.0,
              22.0
             ],
             "text": "r s_offset"
            }
           },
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
              688.2,
              610.0,
              161.2,
              22.0
             ],
             "text": "j.send /am/preset_offset"
            }
           },
           {
            "box": {
             "id": "rin37",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              58.0,
              716.0,
              68.4,
              22.0
             ],
             "text": "r s_puck"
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
              58.0,
              760.0,
              225.0,
              22.0
             ],
             "text": "j.send /am/hipnoscope/puck_position"
            }
           },
           {
            "box": {
             "id": "rin41",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              603.4000000000001,
              716.0,
              74.2,
              22.0
             ],
             "text": "r s_shift"
            }
           },
           {
            "box": {
             "id": "snd_shift",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              603.4,
              760.0,
              196.0,
              22.0
             ],
             "text": "j.send /am/dsp/frequency/shift"
            }
           },
           {
            "box": {
             "id": "rin45",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              60.0,
              822.0,
              74.2,
              22.0
             ],
             "text": "r s_scale"
            }
           },
           {
            "box": {
             "id": "snd_scale",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              60.0,
              866.0,
              196.0,
              22.0
             ],
             "text": "j.send /am/dsp/frequency/scale"
            }
           },
           {
            "box": {
             "id": "rin51",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              841.2000000000003,
              822.0,
              62.6,
              22.0
             ],
             "text": "r s_pre"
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
              841.2,
              866.0,
              190.2,
              22.0
             ],
             "text": "j.send /am/dsp/limiter/preamp"
            }
           },
           {
            "box": {
             "id": "rin55",
             "maxclass": "newobj",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              267.6,
              928.0,
              62.6,
              22.0
             ],
             "text": "r s_fbg"
            }
           },
           {
            "box": {
             "id": "snd_fbg",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              267.5999999999999,
              972.0,
              184.4,
              22.0
             ],
             "text": "j.send /am/dsp/feedback/gain"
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
              733.8,
              928.0,
              68.4,
              22.0
             ],
             "text": "r s_amix"
            }
           },
           {
            "box": {
             "id": "snd_amix",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              733.8000000000002,
              972.0,
              161.2,
              22.0
             ],
             "text": "j.send /am/dsp/audio/mix"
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
              574.0,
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
              1314.0,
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
              "rin33",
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
              "o35",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "rin37",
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
              "o39",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "rin41",
              0
             ],
             "destination": [
              "snd_shift",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "rc_shift",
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
              "rin45",
              0
             ],
             "destination": [
              "snd_scale",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "rc_scale",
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
              "rc_status_fbt",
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
              "rin51",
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
              "o53",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "rin55",
              0
             ],
             "destination": [
              "snd_fbg",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "rc_fbg",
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
              "rin59",
              0
             ],
             "destination": [
              "snd_amix",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "rc_amix",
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
              "zl_shift",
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
              "rin65",
              0
             ],
             "destination": [
              "zl_shift",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "zl_scale",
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
              "rin68",
              0
             ],
             "destination": [
              "zl_scale",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "zl_pre",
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
              "rin71",
              0
             ],
             "destination": [
              "zl_pre",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "zl_fbg",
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
              "rin74",
              0
             ],
             "destination": [
              "zl_fbg",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "zl_fbt",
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
              "rin77",
              0
             ],
             "destination": [
              "zl_fbt",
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
          304.0,
          283.0,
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
         "id": "p_measure_m300",
         "maxclass": "newobj",
         "text": "p measure_m300",
         "numinlets": 2,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          283.0,
          102.0,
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
             "id": "ms_m300_max",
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
             "id": "ms_m300_maxs",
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
             "text": "s m300_max"
            }
           },
           {
            "box": {
             "id": "ms_m300_mm",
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
             "id": "ms_m300_min",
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
             "id": "ms_m300_mins",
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
             "text": "s m300_min"
            }
           },
           {
            "box": {
             "id": "ms_m300_r",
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
              "ms_m300_mm",
              0
             ],
             "destination": [
              "ms_m300_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_m300_r",
              0
             ],
             "destination": [
              "ms_m300_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_m300_min",
              0
             ],
             "destination": [
              "ms_m300_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_m300_mm",
              1
             ],
             "destination": [
              "ms_m300_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_m300_r",
              0
             ],
             "destination": [
              "ms_m300_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_m300_max",
              0
             ],
             "destination": [
              "ms_m300_maxs",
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
              "ms_m300_mm",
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
              "ms_m300_mm",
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
         "id": "p_measure_m600",
         "maxclass": "newobj",
         "text": "p measure_m600",
         "numinlets": 2,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          162.0,
          283.0,
          102.0,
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
             "id": "ms_m600_max",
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
             "id": "ms_m600_maxs",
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
             "text": "s m600_max"
            }
           },
           {
            "box": {
             "id": "ms_m600_mm",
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
             "id": "ms_m600_min",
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
             "id": "ms_m600_mins",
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
             "text": "s m600_min"
            }
           },
           {
            "box": {
             "id": "ms_m600_r",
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
              "ms_m600_mm",
              0
             ],
             "destination": [
              "ms_m600_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_m600_r",
              0
             ],
             "destination": [
              "ms_m600_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_m600_min",
              0
             ],
             "destination": [
              "ms_m600_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_m600_mm",
              1
             ],
             "destination": [
              "ms_m600_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_m600_r",
              0
             ],
             "destination": [
              "ms_m600_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_m600_max",
              0
             ],
             "destination": [
              "ms_m600_maxs",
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
              "ms_m600_mm",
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
              "ms_m600_mm",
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
         "id": "p_measure_ret600",
         "maxclass": "newobj",
         "text": "p measure_ret600",
         "numinlets": 2,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          528.0,
          283.0,
          106.0,
          22.0
         ],
         "patcher": {
          "rect": [
           100.0,
           100.0,
           275.6,
           202.0
          ],
          "fileversion": 1,
          "boxes": [
           {
            "box": {
             "id": "ms_ret600_max",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              164.0,
              116.0,
              74.2,
              22.0
             ],
             "text": "snapshot~"
            }
           },
           {
            "box": {
             "id": "ms_ret600_maxs",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              164.0,
              160.0,
              91.6,
              22.0
             ],
             "text": "s ret600_max"
            }
           },
           {
            "box": {
             "id": "ms_ret600_mm",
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
             "id": "ms_ret600_min",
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
             "id": "ms_ret600_mins",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 0,
             "outlettype": [],
             "patching_rect": [
              58.0,
              160.0,
              91.6,
              22.0
             ],
             "text": "s ret600_min"
            }
           },
           {
            "box": {
             "id": "ms_ret600_r",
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
              "ms_ret600_mm",
              0
             ],
             "destination": [
              "ms_ret600_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_ret600_r",
              0
             ],
             "destination": [
              "ms_ret600_min",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_ret600_min",
              0
             ],
             "destination": [
              "ms_ret600_mins",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_ret600_mm",
              1
             ],
             "destination": [
              "ms_ret600_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_ret600_r",
              0
             ],
             "destination": [
              "ms_ret600_max",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "ms_ret600_max",
              0
             ],
             "destination": [
              "ms_ret600_maxs",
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
              "ms_ret600_mm",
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
              "ms_ret600_mm",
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
         "id": "p_tone_300",
         "maxclass": "newobj",
         "text": "p tone_300",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20.0,
          211.0,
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
             "id": "o14",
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
             "id": "o16",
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
             "id": "o15",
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
             "id": "o13",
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
             "id": "o12",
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
             "id": "o17",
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
             "id": "o7",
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
             "id": "o6",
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
             "id": "o4",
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
             "text": "phasor~ 300"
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
             "id": "o8",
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
             "id": "o9",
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
              "o4",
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
              "o5",
              0
             ],
             "destination": [
              "o8",
              1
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
              "o7",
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
              "o10",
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
              "o13",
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
              "o13",
              0
             ],
             "destination": [
              "o15",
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
              "o16",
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
              "o17",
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
              "o8",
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
              "o11",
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
              "o17",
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
         "id": "p_tone_600",
         "maxclass": "newobj",
         "text": "p tone_600",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          162.0,
          211.0,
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
             "id": "o28",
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
             "id": "o30",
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
             "id": "o29",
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
             "id": "o27",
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
             "id": "o26",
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
             "id": "o31",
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
             "id": "o21",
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
             "id": "o20",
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
             "id": "o18",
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
             "text": "phasor~ 600"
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
             "id": "o22",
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
             "id": "o23",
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
              "o18",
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
              "o21",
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
              "o22",
              1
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
              "o21",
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
              "o24",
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
              "o27",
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
              "o27",
              0
             ],
             "destination": [
              "o29",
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
              "o30",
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
              "o31",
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
              "o22",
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
              "o25",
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
              "o31",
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
         "id": "p_tone_600_2",
         "maxclass": "newobj",
         "text": "p tone_600_2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          528.0,
          211.0,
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
             "id": "o85",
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
             "id": "o89",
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
             "id": "o91",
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
             "id": "o90",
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
             "id": "o88",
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
             "id": "o87",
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
             "id": "o86",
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
             "id": "o92",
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
             "id": "o82",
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
             "id": "o81",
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
             "id": "o79",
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
             "text": "phasor~ 600"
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
             "id": "o83",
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
             "id": "o84",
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
              "o79",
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
              "o81",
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
              "o80",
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
              "o83",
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
              "o82",
              0
             ],
             "destination": [
              "o86",
              1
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
              "o87",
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
              "o88",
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
              "o89",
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
              "o89",
              1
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
              "o90",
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
              "o90",
              1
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
              "o91",
              0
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
              1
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
              "in0",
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
              "in0",
              0
             ],
             "destination": [
              "o86",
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
              "o92",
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
          "o2",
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
          "o3",
          1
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
          "p_measure_m300",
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
          "p_measure_m600",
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
          "p_measure_ret600",
          1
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
          "p_tone_300",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_tone_300",
          0
         ],
         "destination": [
          "p_measure_m300",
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
          "p_tone_600",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_tone_600",
          0
         ],
         "destination": [
          "p_measure_m600",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "ret",
          0
         ],
         "destination": [
          "p_tone_600_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_tone_600_2",
          0
         ],
         "destination": [
          "p_measure_ret600",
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
      7414.0,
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
      2
     ],
     "destination": [
      "tg_step10_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step10",
      3
     ],
     "destination": [
      "tg_step10_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step10",
      4
     ],
     "destination": [
      "tg_step10_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step10",
      5
     ],
     "destination": [
      "tg_step10_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step10",
      6
     ],
     "destination": [
      "tg_step10_a5",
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
      3
     ],
     "destination": [
      "tg_step11_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step11",
      4
     ],
     "destination": [
      "tg_step11_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step11",
      5
     ],
     "destination": [
      "tg_step11_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step11",
      6
     ],
     "destination": [
      "tg_step11_a5",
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
      2
     ],
     "destination": [
      "tg_step12_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step12",
      3
     ],
     "destination": [
      "tg_step12_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step12",
      4
     ],
     "destination": [
      "tg_step12_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step12",
      5
     ],
     "destination": [
      "tg_step12_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step12",
      6
     ],
     "destination": [
      "tg_step12_a5",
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
      5
     ],
     "destination": [
      "tg_step13_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step13",
      6
     ],
     "destination": [
      "tg_step13_a5",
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
      1
     ],
     "destination": [
      "tg_step17_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step17",
      2
     ],
     "destination": [
      "tg_step17_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step17",
      3
     ],
     "destination": [
      "tg_step17_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step17",
      4
     ],
     "destination": [
      "tg_step17_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step17",
      5
     ],
     "destination": [
      "tg_step17_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step17",
      6
     ],
     "destination": [
      "tg_step17_a5",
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
      "tg_step10_a1",
      0
     ],
     "destination": [
      "step10_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step10_a2",
      0
     ],
     "destination": [
      "step10_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step10_a3",
      0
     ],
     "destination": [
      "step10_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step10_a4",
      0
     ],
     "destination": [
      "step10_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step10_a5",
      0
     ],
     "destination": [
      "step10_a5",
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
      "tg_step11_a2",
      0
     ],
     "destination": [
      "step11_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step11_a3",
      0
     ],
     "destination": [
      "step11_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step11_a4",
      0
     ],
     "destination": [
      "step11_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step11_a5",
      0
     ],
     "destination": [
      "step11_a5",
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
      "tg_step12_a1",
      0
     ],
     "destination": [
      "step12_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step12_a2",
      0
     ],
     "destination": [
      "step12_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step12_a3",
      0
     ],
     "destination": [
      "step12_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step12_a4",
      0
     ],
     "destination": [
      "step12_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step12_a5",
      0
     ],
     "destination": [
      "step12_a5",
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
   },
   {
    "patchline": {
     "source": [
      "tg_step13_a4",
      0
     ],
     "destination": [
      "step13_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step13_a5",
      0
     ],
     "destination": [
      "step13_a5",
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
      "tg_step17_a0",
      0
     ],
     "destination": [
      "step17_a0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step17_a1",
      0
     ],
     "destination": [
      "step17_a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step17_a2",
      0
     ],
     "destination": [
      "step17_a2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step17_a3",
      0
     ],
     "destination": [
      "step17_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step17_a4",
      0
     ],
     "destination": [
      "step17_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step17_a5",
      0
     ],
     "destination": [
      "step17_a5",
      0
     ]
    }
   }
  ]
 }
}