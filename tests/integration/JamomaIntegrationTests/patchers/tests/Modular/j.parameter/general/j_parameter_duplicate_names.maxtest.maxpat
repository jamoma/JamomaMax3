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
   969.0,
   509.0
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
      30.0,
      20.0,
      335.2,
      20.0
     ],
     "text": "Two parameters of the same name keep their own values."
    }
   },
   {
    "box": {
     "id": "start",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      64.0,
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
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      108.0,
      68.6,
      22.0
     ],
     "text": "p set_both",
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
          135.2,
          204.0,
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
          182.0,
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
          492.0,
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
          494.0,
          116.0,
          161.2,
          22.0
         ],
         "text": "s par_dup_set_both_begin"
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
          504.0,
          160.0,
          103.2,
          22.0
         ],
         "text": "s par_dup_to_a"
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
          438.0,
          116.0,
          40.0,
          22.0
         ],
         "text": "0.5"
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
          382.0,
          160.0,
          103.2,
          22.0
         ],
         "text": "s par_dup_to_b"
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
          382.0,
          116.0,
          40.0,
          22.0
         ],
         "text": "0.7"
        }
       },
       {
        "box": {
         "id": "p_watch_par_dup_from_a",
         "maxclass": "newobj",
         "text": "p watch_par_dup_from_a",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          209.2,
          116.0,
          153.2,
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
           359.0,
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
              114.8,
              22.0
             ],
             "text": "r par_dup_from_a"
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
              48.0,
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
              178.0,
              72.0,
              161.2,
              22.0
             ],
             "text": "r par_dup_set_both_begin"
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
              178.0,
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
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              48.0,
              204.0,
              56.8,
              22.0
             ],
             "text": "== 0.5"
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
              48.0,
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
              58.0,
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
         "id": "p_watch_par_dup_from_b",
         "maxclass": "newobj",
         "text": "p watch_par_dup_from_b",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          44.0,
          116.0,
          153.2,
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
           359.0,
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
              114.8,
              22.0
             ],
             "text": "r par_dup_from_b"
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
              48.0,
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
              178.0,
              72.0,
              161.2,
              22.0
             ],
             "text": "r par_dup_set_both_begin"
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
              178.0,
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
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              48.0,
              204.0,
              56.8,
              22.0
             ],
             "text": "== 0.7"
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
              48.0,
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
              58.0,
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
          3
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
          "done",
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
          "p_watch_par_dup_from_a",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_par_dup_from_a",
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
          "t0",
          1
         ],
         "destination": [
          "p_watch_par_dup_from_b",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_watch_par_dup_from_b",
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
     "id": "step0_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      54.8,
      196.0,
      373.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/general/duplicate_names/first",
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
      488.4,
      196.0,
      373.6,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/general/duplicate_names/second",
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
      255.0,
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
      54.8,
      152.0,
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
      488.4,
      152.0,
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
      321.0,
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
       464.0,
       150.0
      ],
      "boxes": [
       {
        "box": {
         "id": "pb_r0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          252.0,
          20.0,
          103.2,
          22.0
         ],
         "text": "r par_dup_to_b"
        }
       },
       {
        "box": {
         "id": "pb",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          252.0,
          64.0,
          192.0,
          22.0
         ],
         "text": "j.parameter same @type decimal"
        }
       },
       {
        "box": {
         "id": "pa_s0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          108.0,
          114.8,
          22.0
         ],
         "text": "s par_dup_from_a"
        }
       },
       {
        "box": {
         "id": "pb_s0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          252.0,
          108.0,
          114.8,
          22.0
         ],
         "text": "s par_dup_from_b"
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
          20.0,
          20.0,
          103.2,
          22.0
         ],
         "text": "r par_dup_to_a"
        }
       },
       {
        "box": {
         "id": "pa",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          64.0,
          192.0,
          22.0
         ],
         "text": "j.parameter same @type decimal"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "pa_r0",
          0
         ],
         "destination": [
          "pa",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "pa",
          0
         ],
         "destination": [
          "pa_s0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "pb_r0",
          0
         ],
         "destination": [
          "pb",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "pb",
          0
         ],
         "destination": [
          "pb_s0",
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
      "start",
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
   }
  ]
 }
}