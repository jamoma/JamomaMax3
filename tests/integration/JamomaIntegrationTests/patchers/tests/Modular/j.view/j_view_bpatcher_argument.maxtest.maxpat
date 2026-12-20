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
   788.2,
   699.0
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
      486.0,
      20.0
     ],
     "text": "The argument of a bpatcher names a model and binds a view; an own argument wins."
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
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      108.0,
      112.4,
      22.0
     ],
     "text": "p ask_every_view",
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
       490.0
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
          70.0,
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
          420.0,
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
          587.8,
          482.0,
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
          807.8,
          482.0,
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
          1126.2,
          482.0,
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
          1011.8,
          85.0,
          32.0,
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
          1011.8,
          132.0,
          187.0,
          22.0
         ],
         "text": "s vw_bpa_ask_every_view_begin"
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
          70.0,
          132.0,
          54.0,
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
          70.0,
          204.0,
          54.0,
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
          70.0,
          276.0,
          54.0,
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
          70.0,
          348.0,
          82.0,
          22.0
         ],
         "text": "t b b b b b b b"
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
          888.8,
          526.0,
          103.0,
          22.0
         ],
         "text": "s vw_bpa_to_one"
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
          888.8,
          420.0,
          39.0,
          22.0
         ],
         "text": "dump"
        }
       },
       {
        "box": {
         "id": "s3_1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          767.8,
          526.0,
          101.0,
          22.0
         ],
         "text": "s vw_bpa_to_two"
        }
       },
       {
        "box": {
         "id": "m3_1",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          767.8,
          420.0,
          39.0,
          22.0
         ],
         "text": "dump"
        }
       },
       {
        "box": {
         "id": "s3_2",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          637.8,
          492.0,
          110.0,
          22.0
         ],
         "text": "s vw_bpa_to_three"
        }
       },
       {
        "box": {
         "id": "m3_2",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          612.0,
          420.0,
          39.0,
          22.0
         ],
         "text": "dump"
        }
       },
       {
        "box": {
         "id": "p_block_vw_bpa_from_one",
         "maxclass": "newobj",
         "text": "p block_vw_bpa_from_one",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          420.0,
          420.0,
          152.0,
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
           434.2,
           342.0
          ],
          "boxes": [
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
              38.0,
              248.0,
              136.0,
              22.0
             ],
             "text": "int 0"
            }
           },
           {
            "box": {
             "id": "o0_0_2",
             "maxclass": "newobj",
             "numinlets": 1,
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
             "text": "t 1"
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
              94.0,
              160.0,
              109.0,
              22.0
             ],
             "text": "route /bp_named"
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
              78.0,
              116.0,
              132.2,
              22.0
             ],
             "text": "route model:address"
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
              78.0,
              72.0,
              120.6,
              22.0
             ],
             "text": "r vw_bpa_from_one"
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
              226.0,
              116.0,
              40.0,
              22.0
             ],
             "text": "0"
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
              224.0,
              72.0,
              190.2,
              22.0
             ],
             "text": "r vw_bpa_ask_every_view_begin"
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
              38.0,
              292.0,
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
              "r0_0",
              0
             ],
             "destination": [
              "o0_0_0",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o0_0_0",
              0
             ],
             "destination": [
              "o0_0_1",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o0_0_1",
              0
             ],
             "destination": [
              "o0_0_2",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o0_0_2",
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
              "in0",
              0
             ],
             "destination": [
              "h0_0",
              0
             ],
             "midpoints": [
              30.0,
              236.0,
              48.0,
              236.0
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
         "id": "p_block_vw_bpa_from_two",
         "maxclass": "newobj",
         "text": "p block_vw_bpa_from_two",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          249.0,
          420.0,
          151.0,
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
           434.2,
           342.0
          ],
          "boxes": [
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
              38.0,
              248.0,
              136.0,
              22.0
             ],
             "text": "int 0"
            }
           },
           {
            "box": {
             "id": "o1_0_2",
             "maxclass": "newobj",
             "numinlets": 1,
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
             "text": "t 1"
            }
           },
           {
            "box": {
             "id": "o1_0_1",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              94.0,
              160.0,
              109.0,
              22.0
             ],
             "text": "route /bp_given"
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
              78.0,
              116.0,
              132.2,
              22.0
             ],
             "text": "route model:address"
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
              78.0,
              72.0,
              120.6,
              22.0
             ],
             "text": "r vw_bpa_from_two"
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
              226.0,
              116.0,
              40.0,
              22.0
             ],
             "text": "0"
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
              224.0,
              72.0,
              190.2,
              22.0
             ],
             "text": "r vw_bpa_ask_every_view_begin"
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
              38.0,
              292.0,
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
              "o1_0_1",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o1_0_1",
              0
             ],
             "destination": [
              "o1_0_2",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o1_0_2",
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
              "in0",
              0
             ],
             "destination": [
              "h1_0",
              0
             ],
             "midpoints": [
              30.0,
              236.0,
              48.0,
              236.0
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
         "id": "p_block_vw_bpa_from_three",
         "maxclass": "newobj",
         "text": "p block_vw_bpa_from_three",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          70.0,
          420.0,
          159.0,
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
           436.2,
           342.0
          ],
          "boxes": [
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
              38.0,
              248.0,
              136.0,
              22.0
             ],
             "text": "int 0"
            }
           },
           {
            "box": {
             "id": "o2_0_2",
             "maxclass": "newobj",
             "numinlets": 1,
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
             "text": "t 1"
            }
           },
           {
            "box": {
             "id": "o2_0_1",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              94.0,
              160.0,
              109.0,
              22.0
             ],
             "text": "route /bp_given"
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
              78.0,
              116.0,
              132.2,
              22.0
             ],
             "text": "route model:address"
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
              78.0,
              72.0,
              132.2,
              22.0
             ],
             "text": "r vw_bpa_from_three"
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
              226.0,
              116.0,
              40.0,
              22.0
             ],
             "text": "0"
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
              226.0,
              72.0,
              190.2,
              22.0
             ],
             "text": "r vw_bpa_ask_every_view_begin"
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
              38.0,
              292.0,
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
              0
             ],
             "destination": [
              "o2_0_1",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o2_0_1",
              0
             ],
             "destination": [
              "o2_0_2",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o2_0_2",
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
              "in0",
              0
             ],
             "destination": [
              "h2_0",
              0
             ],
             "midpoints": [
              30.0,
              236.0,
              48.0,
              236.0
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
         "id": "scroll_padding",
         "maxclass": "comment",
         "text": "",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          568.0,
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
          6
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
          5
         ],
         "destination": [
          "m3_1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m3_1",
          0
         ],
         "destination": [
          "s3_1",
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
          "m3_2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m3_2",
          0
         ],
         "destination": [
          "s3_2",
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
          "p_block_vw_bpa_from_one",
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
          3
         ],
         "destination": [
          "p_block_vw_bpa_from_one",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_block_vw_bpa_from_two",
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
          "t3",
          2
         ],
         "destination": [
          "p_block_vw_bpa_from_two",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "p_block_vw_bpa_from_three",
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
          "t3",
          1
         ],
         "destination": [
          "p_block_vw_bpa_from_three",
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
      61.1,
      386.0,
      565.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.view/bpatcher_argument/model_is_named_by_the_bpatcher_argument",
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
      61.1,
      291.0,
      565.8,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.view/bpatcher_argument/view_binds_by_the_bpatcher_argument"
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
      61.1,
      196.0,
      565.8,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.view/bpatcher_argument/own_argument_wins_over_the_bpatcher_argument",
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
      445.0,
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
      61.1,
      342.0,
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
      61.1,
      247.0,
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
      61.1,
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
      511.0,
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
       659.4,
       150.0
      ],
      "boxes": [
       {
        "box": {
         "id": "m1",
         "maxclass": "bpatcher",
         "numinlets": 0,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          20.0,
          40.0,
          22.0
         ],
         "embed": 1,
         "args": [
          "bp_named"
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
           90.0,
           62.0
          ],
          "boxes": [
           {
            "box": {
             "id": "o",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              20.0,
              20.0,
              50.0,
              22.0
             ],
             "text": "j.model"
            }
           }
          ],
          "lines": []
         }
        }
       },
       {
        "box": {
         "id": "v1_s0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          180.0,
          108.0,
          120.6,
          22.0
         ],
         "text": "s vw_bpa_from_one"
        }
       },
       {
        "box": {
         "id": "v3",
         "maxclass": "bpatcher",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          503.20000000000005,
          64.0,
          40.0,
          22.0
         ],
         "embed": 1,
         "args": [
          "/bp_nothing"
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
           176.0,
           150.0
          ],
          "boxes": [
           {
            "box": {
             "id": "o",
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
              114.8,
              22.0
             ],
             "text": "j.view /bp_given"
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
              40.0,
              22.0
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
             "outlettype": [],
             "patching_rect": [
              116.0,
              108.0,
              40.0,
              22.0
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
              "in",
              0
             ],
             "destination": [
              "o",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o",
              1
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
         "id": "v1_r0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          180.0,
          20.0,
          109.0,
          22.0
         ],
         "text": "r vw_bpa_to_one"
        }
       },
       {
        "box": {
         "id": "v3_r0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          503.20000000000005,
          20.0,
          120.6,
          22.0
         ],
         "text": "r vw_bpa_to_three"
        }
       },
       {
        "box": {
         "id": "v2",
         "maxclass": "bpatcher",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          340.6,
          64.0,
          40.0,
          22.0
         ],
         "embed": 1,
         "args": [
          "/bp_given"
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
           118.0,
           150.0
          ],
          "boxes": [
           {
            "box": {
             "id": "o",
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
              56.8,
              22.0
             ],
             "text": "j.view"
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
              40.0,
              22.0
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
             "outlettype": [],
             "patching_rect": [
              58.0,
              108.0,
              40.0,
              22.0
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
              "in",
              0
             ],
             "destination": [
              "o",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o",
              1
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
         "id": "v2_s0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          340.6,
          108.0,
          120.6,
          22.0
         ],
         "text": "s vw_bpa_from_two"
        }
       },
       {
        "box": {
         "id": "v2_r0",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          340.6,
          20.0,
          109.0,
          22.0
         ],
         "text": "r vw_bpa_to_two"
        }
       },
       {
        "box": {
         "id": "v3_s0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          503.2,
          108.0,
          132.2,
          22.0
         ],
         "text": "s vw_bpa_from_three"
        }
       },
       {
        "box": {
         "id": "m2",
         "maxclass": "bpatcher",
         "numinlets": 0,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          100.0,
          20.0,
          40.0,
          22.0
         ],
         "embed": 1,
         "args": [
          "bp_other"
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
           145.0,
           62.0
          ],
          "boxes": [
           {
            "box": {
             "id": "o",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 2,
             "outlettype": [
              "",
              ""
             ],
             "patching_rect": [
              20.0,
              20.0,
              105.0,
              22.0
             ],
             "text": "j.model bp_given"
            }
           }
          ],
          "lines": []
         }
        }
       },
       {
        "box": {
         "id": "v1",
         "maxclass": "bpatcher",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          180.0,
          64.0,
          40.0,
          22.0
         ],
         "embed": 1,
         "args": [],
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
           176.0,
           150.0
          ],
          "boxes": [
           {
            "box": {
             "id": "o",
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
              114.8,
              22.0
             ],
             "text": "j.view /bp_named"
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
              40.0,
              22.0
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
             "outlettype": [],
             "patching_rect": [
              116.0,
              108.0,
              40.0,
              22.0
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
              "in",
              0
             ],
             "destination": [
              "o",
              0
             ]
            }
           },
           {
            "patchline": {
             "source": [
              "o",
              1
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
          "v1_r0",
          0
         ],
         "destination": [
          "v1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "v1",
          0
         ],
         "destination": [
          "v1_s0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "v2_r0",
          0
         ],
         "destination": [
          "v2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "v2",
          0
         ],
         "destination": [
          "v2_s0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "v3_r0",
          0
         ],
         "destination": [
          "v3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "v3",
          0
         ],
         "destination": [
          "v3_s0",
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
   }
  ]
 }
}