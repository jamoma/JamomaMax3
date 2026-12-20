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
     "id": "about",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      30.0,
      20.0,
      433.8,
      20.0
     ],
     "text": "At initialisation the model outputs the parameters that have a default."
    }
   },
   {
    "box": {
     "id": "obj-1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      709.0,
      62.6,
      22.0
     ],
     "text": "j.model"
    }
   },
   {
    "box": {
     "id": "obj-1_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      30.0,
      773.0,
      138.0,
      22.0
     ],
     "text": "s mod_ini_from_model"
    }
   },
   {
    "box": {
     "id": "obj-2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      198.0,
      709.0,
      271.4,
      22.0
     ],
     "text": "j.parameter aaa @type decimal @default 3.14"
    }
   },
   {
    "box": {
     "id": "obj-23",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      499.4,
      709.0,
      259.8,
      22.0
     ],
     "text": "j.parameter bbb @type integer @default 54"
    }
   },
   {
    "box": {
     "id": "obj-24",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      789.2,
      709.0,
      271.4,
      22.0
     ],
     "text": "j.parameter ccc @type string @default hello"
    }
   },
   {
    "box": {
     "id": "obj-25",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      825.0,
      254.0,
      22.0
     ],
     "text": "j.parameter ddd @type boolean @default 1"
    }
   },
   {
    "box": {
     "id": "obj-26",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      534.2,
      825.0,
      300.4,
      22.0
     ],
     "text": "j.parameter eee @type array @default 1.1 2.2 3.3"
    }
   },
   {
    "box": {
     "id": "obj-27",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      864.6,
      825.0,
      306.2,
      22.0
     ],
     "text": "j.parameter fff @type generic @default 5.67 foo 2"
    }
   },
   {
    "box": {
     "id": "obj-10",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      877.0,
      190.2,
      22.0
     ],
     "text": "j.parameter ggg @type decimal"
    }
   },
   {
    "box": {
     "id": "obj-8",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      314.0,
      825.0,
      190.2,
      22.0
     ],
     "text": "j.parameter hhh @type integer"
    }
   },
   {
    "box": {
     "id": "obj-11",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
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
     "numoutlets": 9,
     "outlettype": [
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
      67.8,
      108.0,
      146.0,
      22.0
     ],
     "text": "p after_initialisation",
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
       298.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-16",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 2,
           "revision": 3,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "box",
          "rect": [
           0.0,
           0.0,
           1000.0,
           780.0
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
              50.0,
              100.0,
              138.0,
              22.0
             ],
             "text": "r mod_ini_from_model"
            }
           },
           {
            "box": {
             "id": "o7_0_0",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              50.0,
              144.0,
              74.2,
              22.0
             ],
             "text": "route hhh"
            }
           },
           {
            "box": {
             "comment": "",
             "id": "obj-15",
             "index": 1,
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              50.0,
              226.0,
              30.0,
              30.0
             ]
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-15",
              0
             ],
             "source": [
              "o7_0_0",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "o7_0_0",
              0
             ],
             "source": [
              "r7_0",
              0
             ]
            }
           }
          ]
         },
         "patching_rect": [
          1111.2,
          97.0,
          109.0,
          22.0
         ],
         "text": "p from_model_hhh"
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 2,
           "revision": 3,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "box",
          "rect": [
           0.0,
           0.0,
           1000.0,
           780.0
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
              50.0,
              100.0,
              138.0,
              22.0
             ],
             "text": "r mod_ini_from_model"
            }
           },
           {
            "box": {
             "id": "o6_0_0",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              50.0,
              144.0,
              74.2,
              22.0
             ],
             "text": "route ggg"
            }
           },
           {
            "box": {
             "comment": "",
             "id": "obj-13",
             "index": 1,
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              50.0,
              226.0,
              30.0,
              30.0
             ]
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-13",
              0
             ],
             "source": [
              "o6_0_0",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "o6_0_0",
              0
             ],
             "source": [
              "r6_0",
              0
             ]
            }
           }
          ]
         },
         "patching_rect": [
          982.2,
          97.0,
          109.0,
          22.0
         ],
         "text": "p from_model_ggg"
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 2,
           "revision": 3,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "box",
          "rect": [
           0.0,
           0.0,
           1000.0,
           780.0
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
              50.0,
              100.0,
              138.0,
              22.0
             ],
             "text": "r mod_ini_from_model"
            }
           },
           {
            "box": {
             "id": "o5_0_0",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              50.0,
              144.0,
              74.2,
              22.0
             ],
             "text": "route fff"
            }
           },
           {
            "box": {
             "comment": "",
             "id": "obj-11",
             "index": 1,
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              50.0,
              226.0,
              30.0,
              30.0
             ]
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-11",
              0
             ],
             "source": [
              "o5_0_0",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "o5_0_0",
              0
             ],
             "source": [
              "r5_0",
              0
             ]
            }
           }
          ]
         },
         "patching_rect": [
          834.0,
          97.0,
          99.0,
          22.0
         ],
         "text": "p from_model_fff"
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 2,
           "revision": 3,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "box",
          "rect": [
           0.0,
           0.0,
           1000.0,
           780.0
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
              50.0,
              100.0,
              138.0,
              22.0
             ],
             "text": "r mod_ini_from_model"
            }
           },
           {
            "box": {
             "id": "o4_0_0",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              50.0,
              151.0,
              74.2,
              22.0
             ],
             "text": "route eee"
            }
           },
           {
            "box": {
             "comment": "",
             "id": "obj-9",
             "index": 1,
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              50.0,
              233.0,
              30.0,
              30.0
             ]
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-9",
              0
             ],
             "source": [
              "o4_0_0",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "o4_0_0",
              0
             ],
             "source": [
              "r4_0",
              0
             ]
            }
           }
          ]
         },
         "patching_rect": [
          686.0,
          97.0,
          109.0,
          22.0
         ],
         "text": "p from_model_eee"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 2,
           "revision": 3,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "box",
          "rect": [
           0.0,
           0.0,
           1000.0,
           780.0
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
              50.0,
              100.0,
              138.0,
              22.0
             ],
             "text": "r mod_ini_from_model"
            }
           },
           {
            "box": {
             "id": "o3_0_0",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              50.0,
              144.0,
              74.2,
              22.0
             ],
             "text": "route ddd"
            }
           },
           {
            "box": {
             "comment": "",
             "id": "obj-7",
             "index": 1,
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              49.99998799999997,
              226.0,
              30.0,
              30.0
             ]
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-7",
              0
             ],
             "source": [
              "o3_0_0",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "o3_0_0",
              0
             ],
             "source": [
              "r3_0",
              0
             ]
            }
           }
          ]
         },
         "patching_rect": [
          571.0,
          97.0,
          109.0,
          22.0
         ],
         "text": "p from_model_ddd"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 2,
           "revision": 3,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "box",
          "rect": [
           0.0,
           0.0,
           1000.0,
           780.0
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
              50.0,
              100.0,
              138.0,
              22.0
             ],
             "text": "r mod_ini_from_model"
            }
           },
           {
            "box": {
             "id": "o2_0_0",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              50.0,
              144.0,
              74.2,
              22.0
             ],
             "text": "route ccc"
            }
           },
           {
            "box": {
             "comment": "",
             "id": "obj-5",
             "index": 1,
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              50.0,
              226.0,
              30.0,
              30.0
             ]
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "o2_0_0",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "o2_0_0",
              0
             ],
             "source": [
              "r2_0",
              0
             ]
            }
           }
          ]
         },
         "patching_rect": [
          444.0,
          97.0,
          107.0,
          22.0
         ],
         "text": "p from_model_ccc"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 2,
           "revision": 3,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "box",
          "rect": [
           0.0,
           0.0,
           1000.0,
           780.0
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
              50.0,
              100.0,
              138.0,
              22.0
             ],
             "text": "r mod_ini_from_model"
            }
           },
           {
            "box": {
             "id": "o1_0_0",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              50.0,
              144.0,
              74.2,
              22.0
             ],
             "text": "route bbb"
            }
           },
           {
            "box": {
             "comment": "",
             "id": "obj-3",
             "index": 1,
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              49.99998799999997,
              226.0,
              30.0,
              30.0
             ]
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-3",
              0
             ],
             "source": [
              "o1_0_0",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "o1_0_0",
              0
             ],
             "source": [
              "r1_0",
              0
             ]
            }
           }
          ]
         },
         "patching_rect": [
          315.0,
          97.0,
          109.0,
          22.0
         ],
         "text": "p from_model_bbb"
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 2,
           "revision": 3,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "box",
          "rect": [
           0.0,
           0.0,
           1000.0,
           780.0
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
              50.0,
              100.0,
              138.0,
              22.0
             ],
             "text": "r mod_ini_from_model"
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
              50.0,
              144.0,
              74.2,
              22.0
             ],
             "text": "route aaa"
            }
           },
           {
            "box": {
             "comment": "",
             "id": "obj-1",
             "index": 1,
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              49.99999700000001,
              226.0,
              30.0,
              30.0
             ]
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-1",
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
              "o0_0_0",
              0
             ],
             "source": [
              "r0_0",
              0
             ]
            }
           }
          ]
         },
         "patching_rect": [
          186.0,
          97.0,
          109.0,
          22.0
         ],
         "text": "p from_model_aaa"
        }
       },
       {
        "box": {
         "comment": "",
         "id": "in",
         "index": 0,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          47.0,
          45.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "h0_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          131.0,
          291.0,
          49.0,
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
          "int"
         ],
         "patching_rect": [
          131.0,
          335.0,
          49.0,
          22.0
         ],
         "text": "== 3.14"
        }
       },
       {
        "box": {
         "id": "h1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          227.0,
          291.0,
          35.0,
          22.0
         ],
         "text": "int -1"
        }
       },
       {
        "box": {
         "id": "c1_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          227.0,
          335.0,
          39.0,
          22.0
         ],
         "text": "== 54"
        }
       },
       {
        "box": {
         "id": "h2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          299.0,
          291.0,
          68.0,
          22.0
         ],
         "text": "zl reg none"
        }
       },
       {
        "box": {
         "id": "c2_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          299.0,
          335.0,
          96.0,
          22.0
         ],
         "text": "zl compare hello"
        }
       },
       {
        "box": {
         "id": "h3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          501.0,
          291.0,
          35.0,
          22.0
         ],
         "text": "int -1"
        }
       },
       {
        "box": {
         "id": "c3_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          501.0,
          335.0,
          33.0,
          22.0
         ],
         "text": "== 1"
        }
       },
       {
        "box": {
         "id": "h4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          605.0,
          291.0,
          68.0,
          22.0
         ],
         "text": "zl reg none"
        }
       },
       {
        "box": {
         "id": "c4_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          605.0,
          335.0,
          127.0,
          22.0
         ],
         "text": "zl compare 1.1 2.2 3.3"
        }
       },
       {
        "box": {
         "id": "h5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          767.0,
          291.0,
          68.0,
          22.0
         ],
         "text": "zl reg none"
        }
       },
       {
        "box": {
         "id": "c5_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          767.0,
          335.0,
          124.0,
          22.0
         ],
         "text": "zl compare 5.67 foo 2"
        }
       },
       {
        "box": {
         "id": "h6_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          927.0,
          291.0,
          49.0,
          22.0
         ],
         "text": "float -1."
        }
       },
       {
        "box": {
         "id": "c6_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          927.0,
          335.0,
          36.0,
          22.0
         ],
         "text": "== 0."
        }
       },
       {
        "box": {
         "id": "h7_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          1017.0,
          291.0,
          35.0,
          22.0
         ],
         "text": "int -1"
        }
       },
       {
        "box": {
         "id": "c7_0",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          1017.0,
          330.0,
          33.0,
          22.0
         ],
         "text": "== 0"
        }
       },
       {
        "box": {
         "comment": "",
         "id": "done",
         "index": 0,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          47.0,
          376.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "",
         "id": "out0",
         "index": 0,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          131.0,
          376.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "",
         "id": "out1",
         "index": 0,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          227.0,
          376.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "",
         "id": "out2",
         "index": 0,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          299.0,
          376.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "",
         "id": "out3",
         "index": 0,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          501.0,
          376.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "",
         "id": "out4",
         "index": 0,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          605.0,
          376.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "",
         "id": "out5",
         "index": 0,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          767.0,
          376.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "",
         "id": "out6",
         "index": 0,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          927.0,
          376.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "",
         "id": "out7",
         "index": 0,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1017.0,
          376.0,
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
         "numoutlets": 9,
         "outlettype": [
          "bang",
          "bang",
          "bang",
          "bang",
          "bang",
          "bang",
          "bang",
          "bang",
          "bang"
         ],
         "patching_rect": [
          47.0,
          97.0,
          102.0,
          22.0
         ],
         "text": "t b b b b b b b b b"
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
          426.0,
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
          "out1",
          0
         ],
         "source": [
          "c1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "out2",
          0
         ],
         "source": [
          "c2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "out3",
          0
         ],
         "source": [
          "c3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "out4",
          0
         ],
         "source": [
          "c4_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "out5",
          0
         ],
         "source": [
          "c5_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "out6",
          0
         ],
         "source": [
          "c6_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "out7",
          0
         ],
         "source": [
          "c7_0",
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
          "c1_0",
          0
         ],
         "source": [
          "h1_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "c2_0",
          0
         ],
         "source": [
          "h2_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "c3_0",
          0
         ],
         "source": [
          "h3_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "c4_0",
          0
         ],
         "source": [
          "h4_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "c5_0",
          0
         ],
         "source": [
          "h5_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "c6_0",
          0
         ],
         "source": [
          "h6_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "c7_0",
          0
         ],
         "source": [
          "h7_0",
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
          "h4_0",
          1
         ],
         "source": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "h5_0",
          1
         ],
         "source": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "h6_0",
          1
         ],
         "source": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "h7_0",
          1
         ],
         "source": [
          "obj-16",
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
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "h1_0",
          1
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "h2_0",
          1
         ],
         "source": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "h3_0",
          1
         ],
         "source": [
          "obj-8",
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
          "h1_0",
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
          "h2_0",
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
          "h3_0",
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
          "h4_0",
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
          "h5_0",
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
          "h6_0",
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
          "h7_0",
          0
         ],
         "source": [
          "t0",
          8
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
      83.7,
      576.0,
      504.4,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.model/outputs_parameter_change/decimal_with_value"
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
      648.1,
      576.0,
      504.4,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.model/outputs_parameter_change/integer_with_value"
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
      83.7,
      481.0,
      504.4,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.model/outputs_parameter_change/string_with_value"
    }
   },
   {
    "box": {
     "id": "step0_a3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      648.1,
      481.0,
      504.4,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.model/outputs_parameter_change/boolean_with_value"
    }
   },
   {
    "box": {
     "id": "step0_a4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      83.7,
      386.0,
      504.4,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.model/outputs_parameter_change/array_with_value"
    }
   },
   {
    "box": {
     "id": "step0_a5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      648.1,
      386.0,
      504.4,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.model/outputs_parameter_change/generic_with_value"
    }
   },
   {
    "box": {
     "id": "step0_a6",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      648.1,
      291.0,
      504.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.model/outputs_parameter_change/decimal_without_default_value",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step0_a7",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      648.1,
      196.0,
      504.4,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.model/outputs_parameter_change/integer_without_default_value",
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
      67.8,
      635.0,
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
      83.7,
      532.0,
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
      648.1,
      532.0,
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
      83.7,
      437.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step0_a3",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      648.1,
      437.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step0_a4",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      83.7,
      342.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step0_a5",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      648.1,
      342.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step0_a6",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      648.1,
      247.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_step0_a7",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      648.1,
      152.0,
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
      919.0,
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
      959.0,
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
      "obj-1",
      0
     ],
     "destination": [
      "obj-1_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-11",
      1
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
      4
     ],
     "destination": [
      "tg_step0_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step0",
      5
     ],
     "destination": [
      "tg_step0_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step0",
      6
     ],
     "destination": [
      "tg_step0_a5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step0",
      7
     ],
     "destination": [
      "tg_step0_a6",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "step0",
      8
     ],
     "destination": [
      "tg_step0_a7",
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
      "tg_step0_a3",
      0
     ],
     "destination": [
      "step0_a3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step0_a4",
      0
     ],
     "destination": [
      "step0_a4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step0_a5",
      0
     ],
     "destination": [
      "step0_a5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step0_a6",
      0
     ],
     "destination": [
      "step0_a6",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_step0_a7",
      0
     ],
     "destination": [
      "step0_a7",
      0
     ]
    }
   }
  ]
 }
}