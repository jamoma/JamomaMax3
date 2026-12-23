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
   722.0
  ],
  "boxes": [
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
      20.0,
      30.0,
      68.4,
      22.0
     ],
     "text": "loadbang"
    }
   },
   {
    "box": {
     "id": "p0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      7229.0,
      346.8,
      22.0
     ],
     "text": "j.parameter p0 @type array @dataspace position @unit xyz"
    }
   },
   {
    "box": {
     "id": "p0_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      7165.0,
      62.6,
      22.0
     ],
     "text": "r p0_in"
    }
   },
   {
    "box": {
     "id": "p0_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20.0,
      7293.0,
      68.4,
      22.0
     ],
     "text": "s p0_val"
    }
   },
   {
    "box": {
     "id": "p0_s1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      347.80000000000337,
      7293.0,
      74.2,
      22.0
     ],
     "text": "s p0_dump"
    }
   },
   {
    "box": {
     "id": "p0_dr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      106.60000000000218,
      7165.0,
      74.2,
      22.0
     ],
     "text": "r p0_dump"
    }
   },
   {
    "box": {
     "id": "p0_rt",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      390.80000000000337,
      7229.0,
      97.4,
      22.0
     ],
     "text": "route default"
    }
   },
   {
    "box": {
     "id": "p0_vr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      204.8000000000029,
      7165.0,
      68.4,
      22.0
     ],
     "text": "r p0_val"
    }
   },
   {
    "box": {
     "id": "p1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      512.2000000000012,
      7229.0,
      341.0,
      22.0
     ],
     "text": "j.parameter p1 @type array @dataspace position @unit xy"
    }
   },
   {
    "box": {
     "id": "p1_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      297.2000000000007,
      7165.0,
      62.6,
      22.0
     ],
     "text": "r p1_in"
    }
   },
   {
    "box": {
     "id": "p1_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      512.2000000000012,
      7293.0,
      68.4,
      22.0
     ],
     "text": "s p1_val"
    }
   },
   {
    "box": {
     "id": "p1_s1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      834.200000000003,
      7293.0,
      74.2,
      22.0
     ],
     "text": "s p1_dump"
    }
   },
   {
    "box": {
     "id": "p1_dr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      383.80000000000337,
      7165.0,
      74.2,
      22.0
     ],
     "text": "r p1_dump"
    }
   },
   {
    "box": {
     "id": "p1_rt",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      877.200000000003,
      7229.0,
      97.4,
      22.0
     ],
     "text": "route default"
    }
   },
   {
    "box": {
     "id": "p1_vr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      482.00000000000045,
      7165.0,
      68.4,
      22.0
     ],
     "text": "r p1_val"
    }
   },
   {
    "box": {
     "id": "p2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      7419.0,
      346.8,
      22.0
     ],
     "text": "j.parameter p2 @type array @dataspace position @unit aed"
    }
   },
   {
    "box": {
     "id": "p2_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      574.4000000000019,
      7165.0,
      62.6,
      22.0
     ],
     "text": "r p2_in"
    }
   },
   {
    "box": {
     "id": "p2_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20.0,
      7483.0,
      68.4,
      22.0
     ],
     "text": "s p2_val"
    }
   },
   {
    "box": {
     "id": "p2_s1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      347.7999999999993,
      7483.0,
      74.2,
      22.0
     ],
     "text": "s p2_dump"
    }
   },
   {
    "box": {
     "id": "p2_dr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      661.0000000000023,
      7165.0,
      74.2,
      22.0
     ],
     "text": "r p2_dump"
    }
   },
   {
    "box": {
     "id": "p2_rt",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      390.7999999999993,
      7419.0,
      97.4,
      22.0
     ],
     "text": "route default"
    }
   },
   {
    "box": {
     "id": "p2_vr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      759.200000000003,
      7165.0,
      68.4,
      22.0
     ],
     "text": "r p2_val"
    }
   },
   {
    "box": {
     "id": "p3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      509.99999999999636,
      7419.0,
      341.0,
      22.0
     ],
     "text": "j.parameter p3 @type array @dataspace position @unit ad"
    }
   },
   {
    "box": {
     "id": "p3_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      851.6000000000045,
      7165.0,
      62.6,
      22.0
     ],
     "text": "r p3_in"
    }
   },
   {
    "box": {
     "id": "p3_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      509.99999999999636,
      7483.0,
      68.4,
      22.0
     ],
     "text": "s p3_val"
    }
   },
   {
    "box": {
     "id": "p3_s1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      831.9999999999945,
      7483.0,
      74.2,
      22.0
     ],
     "text": "s p3_dump"
    }
   },
   {
    "box": {
     "id": "p3_dr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      938.200000000003,
      7165.0,
      74.2,
      22.0
     ],
     "text": "r p3_dump"
    }
   },
   {
    "box": {
     "id": "p3_rt",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      874.9999999999945,
      7419.0,
      97.4,
      22.0
     ],
     "text": "route default"
    }
   },
   {
    "box": {
     "id": "p3_vr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      57.79999999999927,
      7355.0,
      68.4,
      22.0
     ],
     "text": "r p3_val"
    }
   },
   {
    "box": {
     "id": "p4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      7609.0,
      364.2,
      22.0
     ],
     "text": "j.parameter p4 @type array @dataspace position @unit openGL"
    }
   },
   {
    "box": {
     "id": "p4_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      150.20000000000073,
      7355.0,
      62.6,
      22.0
     ],
     "text": "r p4_in"
    }
   },
   {
    "box": {
     "id": "p4_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20.0,
      7673.0,
      68.4,
      22.0
     ],
     "text": "s p4_val"
    }
   },
   {
    "box": {
     "id": "p4_s1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      365.2000000000007,
      7673.0,
      74.2,
      22.0
     ],
     "text": "s p4_dump"
    }
   },
   {
    "box": {
     "id": "p4_dr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      236.79999999999927,
      7355.0,
      74.2,
      22.0
     ],
     "text": "r p4_dump"
    }
   },
   {
    "box": {
     "id": "p4_rt",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      408.2000000000007,
      7609.0,
      97.4,
      22.0
     ],
     "text": "route default"
    }
   },
   {
    "box": {
     "id": "p4_vr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      335.0,
      7355.0,
      68.4,
      22.0
     ],
     "text": "r p4_val"
    }
   },
   {
    "box": {
     "id": "p5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      529.600000000004,
      7609.0,
      346.8,
      22.0
     ],
     "text": "j.parameter p5 @type array @dataspace position @unit daz"
    }
   },
   {
    "box": {
     "id": "p5_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      427.3999999999978,
      7355.0,
      62.6,
      22.0
     ],
     "text": "r p5_in"
    }
   },
   {
    "box": {
     "id": "p5_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      529.600000000004,
      7673.0,
      68.4,
      22.0
     ],
     "text": "s p5_val"
    }
   },
   {
    "box": {
     "id": "p5_s1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      857.4000000000033,
      7673.0,
      74.2,
      22.0
     ],
     "text": "s p5_dump"
    }
   },
   {
    "box": {
     "id": "p5_dr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      900.4000000000033,
      7545.0,
      74.2,
      22.0
     ],
     "text": "r p5_dump"
    }
   },
   {
    "box": {
     "id": "p5_rt",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      900.4000000000033,
      7609.0,
      97.4,
      22.0
     ],
     "text": "route default"
    }
   },
   {
    "box": {
     "id": "p5_vr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      609.9999999999945,
      7355.0,
      68.4,
      22.0
     ],
     "text": "r p5_val"
    }
   },
   {
    "box": {
     "id": "p6",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      7799.0,
      329.4,
      22.0
     ],
     "text": "j.parameter p6 @type array @dataspace color @unit rgb"
    }
   },
   {
    "box": {
     "id": "p6_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      702.3999999999924,
      7355.0,
      62.6,
      22.0
     ],
     "text": "r p6_in"
    }
   },
   {
    "box": {
     "id": "p6_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20.0,
      7863.0,
      68.4,
      22.0
     ],
     "text": "s p6_val"
    }
   },
   {
    "box": {
     "id": "p6_s1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      330.40000000000146,
      7863.0,
      74.2,
      22.0
     ],
     "text": "s p6_dump"
    }
   },
   {
    "box": {
     "id": "p6_dr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      788.9999999999945,
      7355.0,
      74.2,
      22.0
     ],
     "text": "r p6_dump"
    }
   },
   {
    "box": {
     "id": "p6_rt",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      373.40000000000146,
      7799.0,
      97.4,
      22.0
     ],
     "text": "route default"
    }
   },
   {
    "box": {
     "id": "p6_vr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      887.1999999999916,
      7355.0,
      68.4,
      22.0
     ],
     "text": "r p6_val"
    }
   },
   {
    "box": {
     "id": "p7",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      490.7999999999993,
      7799.0,
      335.2,
      22.0
     ],
     "text": "j.parameter p7 @type array @dataspace color @unit rgb8"
    }
   },
   {
    "box": {
     "id": "p7_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      490.7999999999993,
      7735.0,
      62.6,
      22.0
     ],
     "text": "r p7_in"
    }
   },
   {
    "box": {
     "id": "p7_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      490.7999999999993,
      7863.0,
      68.4,
      22.0
     ],
     "text": "s p7_val"
    }
   },
   {
    "box": {
     "id": "p7_s1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      806.9999999999964,
      7863.0,
      74.2,
      22.0
     ],
     "text": "s p7_dump"
    }
   },
   {
    "box": {
     "id": "p7_dr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      89.79999999999927,
      7545.0,
      74.2,
      22.0
     ],
     "text": "r p7_dump"
    }
   },
   {
    "box": {
     "id": "p7_rt",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      849.9999999999964,
      7799.0,
      97.4,
      22.0
     ],
     "text": "route default"
    }
   },
   {
    "box": {
     "id": "p7_vr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      188.0,
      7545.0,
      68.4,
      22.0
     ],
     "text": "r p7_val"
    }
   },
   {
    "box": {
     "id": "p8",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      7989.0,
      329.4,
      22.0
     ],
     "text": "j.parameter p8 @type array @dataspace color @unit cmy"
    }
   },
   {
    "box": {
     "id": "p8_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      280.40000000000146,
      7545.0,
      62.6,
      22.0
     ],
     "text": "r p8_in"
    }
   },
   {
    "box": {
     "id": "p8_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20.0,
      8053.0,
      68.4,
      22.0
     ],
     "text": "s p8_val"
    }
   },
   {
    "box": {
     "id": "p8_s1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      330.400000000001,
      8053.0,
      74.2,
      22.0
     ],
     "text": "s p8_dump"
    }
   },
   {
    "box": {
     "id": "p8_dr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      373.400000000001,
      7925.0,
      74.2,
      22.0
     ],
     "text": "r p8_dump"
    }
   },
   {
    "box": {
     "id": "p8_rt",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      373.400000000001,
      7989.0,
      97.4,
      22.0
     ],
     "text": "route default"
    }
   },
   {
    "box": {
     "id": "p8_vr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      465.2000000000007,
      7545.0,
      68.4,
      22.0
     ],
     "text": "r p8_val"
    }
   },
   {
    "box": {
     "id": "p9",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      490.7999999999988,
      7989.0,
      329.4,
      22.0
     ],
     "text": "j.parameter p9 @type array @dataspace color @unit hsl"
    }
   },
   {
    "box": {
     "id": "p9_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      490.7999999999988,
      7925.0,
      62.6,
      22.0
     ],
     "text": "r p9_in"
    }
   },
   {
    "box": {
     "id": "p9_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      490.7999999999988,
      8053.0,
      68.4,
      22.0
     ],
     "text": "s p9_val"
    }
   },
   {
    "box": {
     "id": "p9_s1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      801.2000000000003,
      8053.0,
      74.2,
      22.0
     ],
     "text": "s p9_dump"
    }
   },
   {
    "box": {
     "id": "p9_dr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      844.2000000000003,
      7925.0,
      74.2,
      22.0
     ],
     "text": "r p9_dump"
    }
   },
   {
    "box": {
     "id": "p9_rt",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      844.2000000000003,
      7989.0,
      97.4,
      22.0
     ],
     "text": "route default"
    }
   },
   {
    "box": {
     "id": "p9_vr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      742.4000000000033,
      7545.0,
      68.4,
      22.0
     ],
     "text": "r p9_val"
    }
   },
   {
    "box": {
     "id": "p10",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      8179.0,
      335.2,
      22.0
     ],
     "text": "j.parameter p10 @type array @dataspace color @unit hsv"
    }
   },
   {
    "box": {
     "id": "p10_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      8115.0,
      68.4,
      22.0
     ],
     "text": "r p10_in"
    }
   },
   {
    "box": {
     "id": "p10_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20.0,
      8243.0,
      74.2,
      22.0
     ],
     "text": "s p10_val"
    }
   },
   {
    "box": {
     "id": "p10_s1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      336.2000000000012,
      8243.0,
      80.0,
      22.0
     ],
     "text": "s p10_dump"
    }
   },
   {
    "box": {
     "id": "p10_dr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      379.2000000000012,
      8115.0,
      80.0,
      22.0
     ],
     "text": "r p10_dump"
    }
   },
   {
    "box": {
     "id": "p10_rt",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      379.2000000000012,
      8179.0,
      97.4,
      22.0
     ],
     "text": "route default"
    }
   },
   {
    "box": {
     "id": "p10_vr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      29.400000000001455,
      7735.0,
      74.2,
      22.0
     ],
     "text": "r p10_val"
    }
   },
   {
    "box": {
     "id": "p11",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      496.599999999999,
      8179.0,
      410.6,
      22.0
     ],
     "text": "j.parameter p11 @type array @dataspace orientation @unit quaternion"
    }
   },
   {
    "box": {
     "id": "p11_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      496.599999999999,
      8115.0,
      68.4,
      22.0
     ],
     "text": "r p11_in"
    }
   },
   {
    "box": {
     "id": "p11_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      496.599999999999,
      8243.0,
      74.2,
      22.0
     ],
     "text": "s p11_val"
    }
   },
   {
    "box": {
     "id": "p11_s1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      888.1999999999975,
      8243.0,
      80.0,
      22.0
     ],
     "text": "s p11_dump"
    }
   },
   {
    "box": {
     "id": "p11_dr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      931.1999999999975,
      8115.0,
      80.0,
      22.0
     ],
     "text": "r p11_dump"
    }
   },
   {
    "box": {
     "id": "p11_rt",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      931.1999999999975,
      8179.0,
      97.4,
      22.0
     ],
     "text": "route default"
    }
   },
   {
    "box": {
     "id": "p11_vr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      324.0,
      7735.0,
      74.2,
      22.0
     ],
     "text": "r p11_val"
    }
   },
   {
    "box": {
     "id": "p12",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      8369.0,
      381.6,
      22.0
     ],
     "text": "j.parameter p12 @type array @dataspace orientation @unit euler"
    }
   },
   {
    "box": {
     "id": "p12_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      8305.0,
      68.4,
      22.0
     ],
     "text": "r p12_in"
    }
   },
   {
    "box": {
     "id": "p12_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20.0,
      8433.0,
      74.2,
      22.0
     ],
     "text": "s p12_val"
    }
   },
   {
    "box": {
     "id": "p12_s1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      382.5999999999949,
      8433.0,
      80.0,
      22.0
     ],
     "text": "s p12_dump"
    }
   },
   {
    "box": {
     "id": "p12_dr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      425.5999999999949,
      8305.0,
      80.0,
      22.0
     ],
     "text": "r p12_dump"
    }
   },
   {
    "box": {
     "id": "p12_rt",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      425.5999999999949,
      8369.0,
      97.4,
      22.0
     ],
     "text": "route default"
    }
   },
   {
    "box": {
     "id": "p12_vr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      614.5999999999985,
      7735.0,
      74.2,
      22.0
     ],
     "text": "r p12_val"
    }
   },
   {
    "box": {
     "id": "p13",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      542.9999999999945,
      8369.0,
      375.8,
      22.0
     ],
     "text": "j.parameter p13 @type array @dataspace orientation @unit axis"
    }
   },
   {
    "box": {
     "id": "p13_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      542.9999999999945,
      8305.0,
      68.4,
      22.0
     ],
     "text": "r p13_in"
    }
   },
   {
    "box": {
     "id": "p13_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      542.9999999999945,
      8433.0,
      74.2,
      22.0
     ],
     "text": "s p13_val"
    }
   },
   {
    "box": {
     "id": "p13_s1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      899.7999999999938,
      8433.0,
      80.0,
      22.0
     ],
     "text": "s p13_dump"
    }
   },
   {
    "box": {
     "id": "p13_dr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      942.7999999999938,
      8305.0,
      80.0,
      22.0
     ],
     "text": "r p13_dump"
    }
   },
   {
    "box": {
     "id": "p13_rt",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      942.7999999999938,
      8369.0,
      97.4,
      22.0
     ],
     "text": "route default"
    }
   },
   {
    "box": {
     "id": "p13_vr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      909.1999999999971,
      7735.0,
      74.2,
      22.0
     ],
     "text": "r p13_val"
    }
   },
   {
    "box": {
     "id": "p14",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      8559.0,
      323.6,
      22.0
     ],
     "text": "j.parameter p14 @type array @dataspace gain @unit db"
    }
   },
   {
    "box": {
     "id": "p14_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      8495.0,
      68.4,
      22.0
     ],
     "text": "r p14_in"
    }
   },
   {
    "box": {
     "id": "p14_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20.0,
      8623.0,
      74.2,
      22.0
     ],
     "text": "s p14_val"
    }
   },
   {
    "box": {
     "id": "p14_s1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      324.6000000000022,
      8623.0,
      80.0,
      22.0
     ],
     "text": "s p14_dump"
    }
   },
   {
    "box": {
     "id": "p14_dr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      367.60000000000036,
      8495.0,
      80.0,
      22.0
     ],
     "text": "r p14_dump"
    }
   },
   {
    "box": {
     "id": "p14_rt",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      367.60000000000036,
      8559.0,
      97.4,
      22.0
     ],
     "text": "route default"
    }
   },
   {
    "box": {
     "id": "p14_vr",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      252.400000000001,
      7925.0,
      74.2,
      22.0
     ],
     "text": "r p14_val"
    }
   },
   {
    "box": {
     "id": "top",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 31,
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
      20.0,
      94.0,
      387.4,
      22.0
     ],
     "text": "t b b b b b b b b b b b b b b b b b b b b b b b b b b b b b b b"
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
      670.0,
      103.2,
      22.0
     ],
     "text": "test.terminate"
    }
   },
   {
    "box": {
     "id": "p0_default_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      492.5999999999999,
      6705.5,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p0_default_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      524.5999999999999,
      6769.5,
      62.6,
      22.0
     ],
     "text": "default"
    }
   },
   {
    "box": {
     "id": "p0_default_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      524.5999999999999,
      6833.5,
      62.6,
      22.0
     ],
     "text": "s p0_in"
    }
   },
   {
    "box": {
     "id": "p0_default_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      492.5999999999999,
      6897.5,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p0_default_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      492.5999999999999,
      6961.5,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p0_default_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      597.0,
      7089.5,
      517.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/position_xyz_default",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "p0_value_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      6705.5,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p0_value_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      52.0,
      6769.5,
      45.2,
      22.0
     ],
     "text": "bang"
    }
   },
   {
    "box": {
     "id": "p0_value_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      52.0,
      6833.5,
      62.6,
      22.0
     ],
     "text": "s p0_in"
    }
   },
   {
    "box": {
     "id": "p0_value_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      6897.5,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p0_value_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      6961.5,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p0_value_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      7089.5,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/position_xyz_value"
    }
   },
   {
    "box": {
     "id": "p1_default_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      486.0,
      6246.0,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p1_default_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      518.0,
      6310.0,
      62.6,
      22.0
     ],
     "text": "default"
    }
   },
   {
    "box": {
     "id": "p1_default_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      518.0,
      6374.0,
      62.6,
      22.0
     ],
     "text": "s p1_in"
    }
   },
   {
    "box": {
     "id": "p1_default_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      486.0,
      6438.0,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p1_default_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      486.0,
      6502.0,
      114.8,
      22.0
     ],
     "text": "zl compare 0. 0."
    }
   },
   {
    "box": {
     "id": "p1_default_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      597.0,
      6630.0,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/position_xy_default"
    }
   },
   {
    "box": {
     "id": "p1_value_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      6246.0,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p1_value_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      52.0,
      6310.0,
      45.2,
      22.0
     ],
     "text": "bang"
    }
   },
   {
    "box": {
     "id": "p1_value_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      52.0,
      6374.0,
      62.6,
      22.0
     ],
     "text": "s p1_in"
    }
   },
   {
    "box": {
     "id": "p1_value_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      6438.0,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p1_value_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      6502.0,
      114.8,
      22.0
     ],
     "text": "zl compare 0. 0."
    }
   },
   {
    "box": {
     "id": "p1_value_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      6630.0,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/position_xy_value"
    }
   },
   {
    "box": {
     "id": "p2_default_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      492.59999999999945,
      5786.5,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p2_default_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      524.5999999999995,
      5850.5,
      62.6,
      22.0
     ],
     "text": "default"
    }
   },
   {
    "box": {
     "id": "p2_default_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      524.5999999999995,
      5914.5,
      62.6,
      22.0
     ],
     "text": "s p2_in"
    }
   },
   {
    "box": {
     "id": "p2_default_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      492.59999999999945,
      5978.5,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p2_default_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      492.59999999999945,
      6042.5,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p2_default_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      597.0,
      6170.5,
      517.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/position_aed_default",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "p2_value_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      5786.5,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p2_value_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      52.0,
      5850.5,
      45.2,
      22.0
     ],
     "text": "bang"
    }
   },
   {
    "box": {
     "id": "p2_value_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      52.0,
      5914.5,
      62.6,
      22.0
     ],
     "text": "s p2_in"
    }
   },
   {
    "box": {
     "id": "p2_value_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      5978.5,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p2_value_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      6042.5,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p2_value_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      6170.5,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/position_aed_value"
    }
   },
   {
    "box": {
     "id": "p3_default_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      486.0,
      5327.0,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p3_default_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      518.0,
      5391.0,
      62.6,
      22.0
     ],
     "text": "default"
    }
   },
   {
    "box": {
     "id": "p3_default_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      518.0,
      5455.0,
      62.6,
      22.0
     ],
     "text": "s p3_in"
    }
   },
   {
    "box": {
     "id": "p3_default_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      486.0,
      5519.0,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p3_default_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      486.0,
      5583.0,
      114.8,
      22.0
     ],
     "text": "zl compare 0. 0."
    }
   },
   {
    "box": {
     "id": "p3_default_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      597.0,
      5711.0,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/position_ad_default"
    }
   },
   {
    "box": {
     "id": "p3_value_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      5327.0,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p3_value_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      52.0,
      5391.0,
      45.2,
      22.0
     ],
     "text": "bang"
    }
   },
   {
    "box": {
     "id": "p3_value_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      52.0,
      5455.0,
      62.6,
      22.0
     ],
     "text": "s p3_in"
    }
   },
   {
    "box": {
     "id": "p3_value_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      5519.0,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p3_value_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      5583.0,
      114.8,
      22.0
     ],
     "text": "zl compare 0. 0."
    }
   },
   {
    "box": {
     "id": "p3_value_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      5711.0,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/position_ad_value"
    }
   },
   {
    "box": {
     "id": "p4_default_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      515.5999999999999,
      4867.5,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p4_default_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      547.5999999999999,
      4931.5,
      62.6,
      22.0
     ],
     "text": "default"
    }
   },
   {
    "box": {
     "id": "p4_default_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      547.5999999999999,
      4995.5,
      62.6,
      22.0
     ],
     "text": "s p4_in"
    }
   },
   {
    "box": {
     "id": "p4_default_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      515.5999999999999,
      5059.5,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p4_default_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      515.5999999999999,
      5123.5,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p4_default_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      597.0,
      5251.5,
      517.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/position_openGL_default",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "p4_value_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      4867.5,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p4_value_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      52.0,
      4931.5,
      45.2,
      22.0
     ],
     "text": "bang"
    }
   },
   {
    "box": {
     "id": "p4_value_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      52.0,
      4995.5,
      62.6,
      22.0
     ],
     "text": "s p4_in"
    }
   },
   {
    "box": {
     "id": "p4_value_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      5059.5,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p4_value_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      5123.5,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p4_value_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      5251.5,
      517.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/position_openGL_value",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "p5_default_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      492.5999999999999,
      4408.0,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p5_default_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      524.5999999999999,
      4472.0,
      62.6,
      22.0
     ],
     "text": "default"
    }
   },
   {
    "box": {
     "id": "p5_default_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      524.5999999999999,
      4536.0,
      62.6,
      22.0
     ],
     "text": "s p5_in"
    }
   },
   {
    "box": {
     "id": "p5_default_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      492.5999999999999,
      4600.0,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p5_default_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      492.5999999999999,
      4664.0,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p5_default_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      597.0,
      4792.0,
      517.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/position_daz_default",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "p5_value_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      4408.0,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p5_value_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      52.0,
      4472.0,
      45.2,
      22.0
     ],
     "text": "bang"
    }
   },
   {
    "box": {
     "id": "p5_value_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      52.0,
      4536.0,
      62.6,
      22.0
     ],
     "text": "s p5_in"
    }
   },
   {
    "box": {
     "id": "p5_value_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      4600.0,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p5_value_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      4664.0,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p5_value_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      4792.0,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/position_daz_value"
    }
   },
   {
    "box": {
     "id": "p6_default_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      473.5999999999992,
      3948.5,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p6_default_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      505.5999999999992,
      4012.5,
      62.6,
      22.0
     ],
     "text": "default"
    }
   },
   {
    "box": {
     "id": "p6_default_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      505.5999999999992,
      4076.5,
      62.6,
      22.0
     ],
     "text": "s p6_in"
    }
   },
   {
    "box": {
     "id": "p6_default_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      473.5999999999992,
      4140.5,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p6_default_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      473.5999999999992,
      4204.5,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p6_default_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      597.0,
      4332.5,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/color_rgb_default"
    }
   },
   {
    "box": {
     "id": "p6_value_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      3948.5,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p6_value_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      52.0,
      4012.5,
      45.2,
      22.0
     ],
     "text": "bang"
    }
   },
   {
    "box": {
     "id": "p6_value_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      52.0,
      4076.5,
      62.6,
      22.0
     ],
     "text": "s p6_in"
    }
   },
   {
    "box": {
     "id": "p6_value_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      4140.5,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p6_value_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      4204.5,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p6_value_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      4332.5,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/color_rgb_value"
    }
   },
   {
    "box": {
     "id": "p7_default_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      480.20000000000005,
      3489.0,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p7_default_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      480.20000000000005,
      3553.0,
      62.6,
      22.0
     ],
     "text": "default"
    }
   },
   {
    "box": {
     "id": "p7_default_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      480.20000000000005,
      3617.0,
      62.6,
      22.0
     ],
     "text": "s p7_in"
    }
   },
   {
    "box": {
     "id": "p7_default_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      480.20000000000005,
      3681.0,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p7_default_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      480.20000000000005,
      3745.0,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p7_default_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      597.0,
      3873.0,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/color_rgb8_default"
    }
   },
   {
    "box": {
     "id": "p7_value_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      3489.0,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p7_value_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      3553.0,
      45.2,
      22.0
     ],
     "text": "bang"
    }
   },
   {
    "box": {
     "id": "p7_value_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20.0,
      3617.0,
      62.6,
      22.0
     ],
     "text": "s p7_in"
    }
   },
   {
    "box": {
     "id": "p7_value_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      3681.0,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p7_value_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      3745.0,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p7_value_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      3873.0,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/color_rgb8_value"
    }
   },
   {
    "box": {
     "id": "p8_default_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      479.0,
      3029.5,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p8_default_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      511.0,
      3093.5,
      62.6,
      22.0
     ],
     "text": "default"
    }
   },
   {
    "box": {
     "id": "p8_default_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      511.0,
      3157.5,
      62.6,
      22.0
     ],
     "text": "s p8_in"
    }
   },
   {
    "box": {
     "id": "p8_default_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      479.0,
      3221.5,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p8_default_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      479.0,
      3285.5,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p8_default_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      597.0,
      3413.5,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/color_cmy_default"
    }
   },
   {
    "box": {
     "id": "p8_value_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      3029.5,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p8_value_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      52.0,
      3093.5,
      45.2,
      22.0
     ],
     "text": "bang"
    }
   },
   {
    "box": {
     "id": "p8_value_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      52.0,
      3157.5,
      62.6,
      22.0
     ],
     "text": "s p8_in"
    }
   },
   {
    "box": {
     "id": "p8_value_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      3221.5,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p8_value_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      3285.5,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p8_value_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      3413.5,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/color_cmy_value"
    }
   },
   {
    "box": {
     "id": "p9_default_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      472.79999999999995,
      2570.0,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p9_default_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      504.79999999999995,
      2634.0,
      62.6,
      22.0
     ],
     "text": "default"
    }
   },
   {
    "box": {
     "id": "p9_default_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      504.79999999999995,
      2698.0,
      62.6,
      22.0
     ],
     "text": "s p9_in"
    }
   },
   {
    "box": {
     "id": "p9_default_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      472.79999999999995,
      2762.0,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p9_default_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      472.79999999999995,
      2826.0,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p9_default_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      597.0,
      2954.0,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/color_hsl_default"
    }
   },
   {
    "box": {
     "id": "p9_value_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      2570.0,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p9_value_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      52.0,
      2634.0,
      45.2,
      22.0
     ],
     "text": "bang"
    }
   },
   {
    "box": {
     "id": "p9_value_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      52.0,
      2698.0,
      62.6,
      22.0
     ],
     "text": "s p9_in"
    }
   },
   {
    "box": {
     "id": "p9_value_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      2762.0,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p9_value_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      2826.0,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p9_value_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      2954.0,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/color_hsl_value"
    }
   },
   {
    "box": {
     "id": "p10_default_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      475.59999999999945,
      2110.5,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p10_default_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      507.59999999999945,
      2174.5,
      62.6,
      22.0
     ],
     "text": "default"
    }
   },
   {
    "box": {
     "id": "p10_default_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      507.59999999999945,
      2238.5,
      68.4,
      22.0
     ],
     "text": "s p10_in"
    }
   },
   {
    "box": {
     "id": "p10_default_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      475.59999999999945,
      2302.5,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p10_default_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      475.59999999999945,
      2366.5,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p10_default_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      597.0,
      2494.5,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/color_hsv_default"
    }
   },
   {
    "box": {
     "id": "p10_value_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      2110.5,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p10_value_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      52.0,
      2174.5,
      45.2,
      22.0
     ],
     "text": "bang"
    }
   },
   {
    "box": {
     "id": "p10_value_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      52.0,
      2238.5,
      68.4,
      22.0
     ],
     "text": "s p10_in"
    }
   },
   {
    "box": {
     "id": "p10_value_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      2302.5,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p10_value_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      2366.5,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p10_value_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      2494.5,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/color_hsv_value"
    }
   },
   {
    "box": {
     "id": "p11_default_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      547.8000000000001,
      1651.0,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p11_default_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      579.8000000000001,
      1715.0,
      62.6,
      22.0
     ],
     "text": "default"
    }
   },
   {
    "box": {
     "id": "p11_default_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      579.8000000000001,
      1779.0,
      68.4,
      22.0
     ],
     "text": "s p11_in"
    }
   },
   {
    "box": {
     "id": "p11_default_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      547.8000000000001,
      1843.0,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p11_default_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      547.8000000000001,
      1907.0,
      149.6,
      22.0
     ],
     "text": "zl compare 0. 0. 0. 1."
    }
   },
   {
    "box": {
     "id": "p11_default_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      597.0,
      2035.0,
      517.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/orientation_quaternion_default",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "p11_value_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      1651.0,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p11_value_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      52.000000000000114,
      1715.0,
      45.2,
      22.0
     ],
     "text": "bang"
    }
   },
   {
    "box": {
     "id": "p11_value_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      52.000000000000114,
      1779.0,
      68.4,
      22.0
     ],
     "text": "s p11_in"
    }
   },
   {
    "box": {
     "id": "p11_value_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      1843.0,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p11_value_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      1907.0,
      149.6,
      22.0
     ],
     "text": "zl compare 0. 0. 0. 1."
    }
   },
   {
    "box": {
     "id": "p11_value_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      2035.0,
      517.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/orientation_quaternion_value",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "p12_default_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      516.8000000000001,
      1191.5,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p12_default_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      548.8000000000001,
      1255.5,
      62.6,
      22.0
     ],
     "text": "default"
    }
   },
   {
    "box": {
     "id": "p12_default_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      548.8000000000001,
      1319.5,
      68.4,
      22.0
     ],
     "text": "s p12_in"
    }
   },
   {
    "box": {
     "id": "p12_default_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      516.8000000000001,
      1383.5,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p12_default_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      516.8000000000001,
      1447.5,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p12_default_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      597.0,
      1575.5,
      517.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/orientation_euler_default",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "p12_value_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      1191.5,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p12_value_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      51.999999999999886,
      1255.5,
      45.2,
      22.0
     ],
     "text": "bang"
    }
   },
   {
    "box": {
     "id": "p12_value_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      51.999999999999886,
      1319.5,
      68.4,
      22.0
     ],
     "text": "s p12_in"
    }
   },
   {
    "box": {
     "id": "p12_value_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      1383.5,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p12_value_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      1447.5,
      132.2,
      22.0
     ],
     "text": "zl compare 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p12_value_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      1575.5,
      517.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/orientation_euler_value",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "p13_default_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      512.2,
      732.0,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p13_default_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      544.2,
      796.0,
      62.6,
      22.0
     ],
     "text": "default"
    }
   },
   {
    "box": {
     "id": "p13_default_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      544.2,
      860.0,
      68.4,
      22.0
     ],
     "text": "s p13_in"
    }
   },
   {
    "box": {
     "id": "p13_default_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      512.2,
      924.0,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p13_default_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      512.2,
      988.0,
      149.6,
      22.0
     ],
     "text": "zl compare 0. 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p13_default_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      597.0,
      1116.0,
      517.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/orientation_axis_default",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "p13_value_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      732.0,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p13_value_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      52.0,
      796.0,
      45.2,
      22.0
     ],
     "text": "bang"
    }
   },
   {
    "box": {
     "id": "p13_value_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      52.0,
      860.0,
      68.4,
      22.0
     ],
     "text": "s p13_in"
    }
   },
   {
    "box": {
     "id": "p13_value_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      924.0,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p13_value_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      988.0,
      149.6,
      22.0
     ],
     "text": "zl compare 0. 0. 0. 0."
    }
   },
   {
    "box": {
     "id": "p13_value_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      1116.0,
      517.0,
      35.5
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/orientation_axis_value",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "p14_default_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      464.4,
      158.0,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p14_default_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      496.4,
      222.0,
      62.6,
      22.0
     ],
     "text": "default"
    }
   },
   {
    "box": {
     "id": "p14_default_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      496.4,
      286.0,
      68.4,
      22.0
     ],
     "text": "s p14_in"
    }
   },
   {
    "box": {
     "id": "p14_default_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      464.4,
      350.0,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p14_default_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      464.4,
      414.0,
      97.4,
      22.0
     ],
     "text": "zl compare 0."
    }
   },
   {
    "box": {
     "id": "p14_default_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      597.0,
      542.0,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/gain_db_default"
    }
   },
   {
    "box": {
     "id": "p14_value_t",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      158.0,
      51.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "p14_value_m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      52.0,
      222.0,
      45.2,
      22.0
     ],
     "text": "bang"
    }
   },
   {
    "box": {
     "id": "p14_value_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      52.0,
      286.0,
      68.4,
      22.0
     ],
     "text": "s p14_in"
    }
   },
   {
    "box": {
     "id": "p14_value_h",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      350.0,
      56.8,
      22.0
     ],
     "text": "zl reg"
    }
   },
   {
    "box": {
     "id": "p14_value_c",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      414.0,
      97.4,
      22.0
     ],
     "text": "zl compare 0."
    }
   },
   {
    "box": {
     "id": "p14_value_a",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      542.0,
      517.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/gain_db_value"
    }
   },
   {
    "box": {
     "id": "tg_p0_default_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      597.0,
      7025.5,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p0_value_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20.0,
      7025.5,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p1_default_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      597.0,
      6566.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p1_value_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20.0,
      6566.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p2_default_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      597.0,
      6106.5,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p2_value_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20.0,
      6106.5,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p3_default_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      597.0,
      5647.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p3_value_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20.0,
      5647.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p4_default_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      597.0,
      5187.5,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p4_value_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20.0,
      5187.5,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p5_default_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      597.0,
      4728.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p5_value_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20.0,
      4728.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p6_default_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      597.0,
      4268.5,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p6_value_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20.0,
      4268.5,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p7_default_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      597.0,
      3809.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p7_value_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20.0,
      3809.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p8_default_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      597.0,
      3349.5,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p8_value_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20.0,
      3349.5,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p9_default_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      597.0,
      2890.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p9_value_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20.0,
      2890.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p10_default_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      597.0,
      2430.5,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p10_value_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20.0,
      2430.5,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p11_default_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      597.0,
      1971.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p11_value_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20.0,
      1971.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p12_default_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      597.0,
      1511.5,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p12_value_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20.0,
      1511.5,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p13_default_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      597.0,
      1052.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p13_value_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20.0,
      1052.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p14_default_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      597.0,
      478.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "tg_p14_value_a",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20.0,
      478.0,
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
      20,
      8665.0,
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
      8705.0,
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
      "p0_r0",
      0
     ],
     "destination": [
      "p0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p0",
      0
     ],
     "destination": [
      "p0_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p0",
      1
     ],
     "destination": [
      "p0_s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p0_dr",
      0
     ],
     "destination": [
      "p0_rt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1_r0",
      0
     ],
     "destination": [
      "p1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1",
      0
     ],
     "destination": [
      "p1_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1",
      1
     ],
     "destination": [
      "p1_s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1_dr",
      0
     ],
     "destination": [
      "p1_rt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p2_r0",
      0
     ],
     "destination": [
      "p2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p2",
      0
     ],
     "destination": [
      "p2_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p2",
      1
     ],
     "destination": [
      "p2_s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p2_dr",
      0
     ],
     "destination": [
      "p2_rt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p3_r0",
      0
     ],
     "destination": [
      "p3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p3",
      0
     ],
     "destination": [
      "p3_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p3",
      1
     ],
     "destination": [
      "p3_s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p3_dr",
      0
     ],
     "destination": [
      "p3_rt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p4_r0",
      0
     ],
     "destination": [
      "p4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p4",
      0
     ],
     "destination": [
      "p4_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p4",
      1
     ],
     "destination": [
      "p4_s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p4_dr",
      0
     ],
     "destination": [
      "p4_rt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p5_r0",
      0
     ],
     "destination": [
      "p5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p5",
      0
     ],
     "destination": [
      "p5_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p5",
      1
     ],
     "destination": [
      "p5_s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p5_dr",
      0
     ],
     "destination": [
      "p5_rt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p6_r0",
      0
     ],
     "destination": [
      "p6",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p6",
      0
     ],
     "destination": [
      "p6_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p6",
      1
     ],
     "destination": [
      "p6_s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p6_dr",
      0
     ],
     "destination": [
      "p6_rt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p7_r0",
      0
     ],
     "destination": [
      "p7",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p7",
      0
     ],
     "destination": [
      "p7_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p7",
      1
     ],
     "destination": [
      "p7_s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p7_dr",
      0
     ],
     "destination": [
      "p7_rt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p8_r0",
      0
     ],
     "destination": [
      "p8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p8",
      0
     ],
     "destination": [
      "p8_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p8",
      1
     ],
     "destination": [
      "p8_s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p8_dr",
      0
     ],
     "destination": [
      "p8_rt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p9_r0",
      0
     ],
     "destination": [
      "p9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p9",
      0
     ],
     "destination": [
      "p9_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p9",
      1
     ],
     "destination": [
      "p9_s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p9_dr",
      0
     ],
     "destination": [
      "p9_rt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p10_r0",
      0
     ],
     "destination": [
      "p10",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p10",
      0
     ],
     "destination": [
      "p10_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p10",
      1
     ],
     "destination": [
      "p10_s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p10_dr",
      0
     ],
     "destination": [
      "p10_rt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p11_r0",
      0
     ],
     "destination": [
      "p11",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p11",
      0
     ],
     "destination": [
      "p11_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p11",
      1
     ],
     "destination": [
      "p11_s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p11_dr",
      0
     ],
     "destination": [
      "p11_rt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p12_r0",
      0
     ],
     "destination": [
      "p12",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p12",
      0
     ],
     "destination": [
      "p12_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p12",
      1
     ],
     "destination": [
      "p12_s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p12_dr",
      0
     ],
     "destination": [
      "p12_rt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p13_r0",
      0
     ],
     "destination": [
      "p13",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p13",
      0
     ],
     "destination": [
      "p13_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p13",
      1
     ],
     "destination": [
      "p13_s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p13_dr",
      0
     ],
     "destination": [
      "p13_rt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p14_r0",
      0
     ],
     "destination": [
      "p14",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p14",
      0
     ],
     "destination": [
      "p14_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p14",
      1
     ],
     "destination": [
      "p14_s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p14_dr",
      0
     ],
     "destination": [
      "p14_rt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "start",
      0
     ],
     "destination": [
      "top",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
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
      "top",
      30
     ],
     "destination": [
      "p0_default_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p0_default_t",
      1
     ],
     "destination": [
      "p0_default_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p0_default_m0",
      0
     ],
     "destination": [
      "p0_default_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p0_default_t",
      0
     ],
     "destination": [
      "p0_default_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p0_rt",
      0
     ],
     "destination": [
      "p0_default_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p0_default_h",
      0
     ],
     "destination": [
      "p0_default_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p0_default_c",
      0
     ],
     "destination": [
      "tg_p0_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      29
     ],
     "destination": [
      "p0_value_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p0_value_t",
      1
     ],
     "destination": [
      "p0_value_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p0_value_m0",
      0
     ],
     "destination": [
      "p0_value_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p0_value_t",
      0
     ],
     "destination": [
      "p0_value_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p0_vr",
      0
     ],
     "destination": [
      "p0_value_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p0_value_h",
      0
     ],
     "destination": [
      "p0_value_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p0_value_c",
      0
     ],
     "destination": [
      "tg_p0_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      28
     ],
     "destination": [
      "p1_default_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1_default_t",
      1
     ],
     "destination": [
      "p1_default_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1_default_m0",
      0
     ],
     "destination": [
      "p1_default_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1_default_t",
      0
     ],
     "destination": [
      "p1_default_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1_rt",
      0
     ],
     "destination": [
      "p1_default_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1_default_h",
      0
     ],
     "destination": [
      "p1_default_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1_default_c",
      0
     ],
     "destination": [
      "tg_p1_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      27
     ],
     "destination": [
      "p1_value_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1_value_t",
      1
     ],
     "destination": [
      "p1_value_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1_value_m0",
      0
     ],
     "destination": [
      "p1_value_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1_value_t",
      0
     ],
     "destination": [
      "p1_value_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1_vr",
      0
     ],
     "destination": [
      "p1_value_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1_value_h",
      0
     ],
     "destination": [
      "p1_value_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1_value_c",
      0
     ],
     "destination": [
      "tg_p1_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      26
     ],
     "destination": [
      "p2_default_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p2_default_t",
      1
     ],
     "destination": [
      "p2_default_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p2_default_m0",
      0
     ],
     "destination": [
      "p2_default_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p2_default_t",
      0
     ],
     "destination": [
      "p2_default_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p2_rt",
      0
     ],
     "destination": [
      "p2_default_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p2_default_h",
      0
     ],
     "destination": [
      "p2_default_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p2_default_c",
      0
     ],
     "destination": [
      "tg_p2_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      25
     ],
     "destination": [
      "p2_value_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p2_value_t",
      1
     ],
     "destination": [
      "p2_value_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p2_value_m0",
      0
     ],
     "destination": [
      "p2_value_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p2_value_t",
      0
     ],
     "destination": [
      "p2_value_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p2_vr",
      0
     ],
     "destination": [
      "p2_value_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p2_value_h",
      0
     ],
     "destination": [
      "p2_value_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p2_value_c",
      0
     ],
     "destination": [
      "tg_p2_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      24
     ],
     "destination": [
      "p3_default_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p3_default_t",
      1
     ],
     "destination": [
      "p3_default_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p3_default_m0",
      0
     ],
     "destination": [
      "p3_default_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p3_default_t",
      0
     ],
     "destination": [
      "p3_default_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p3_rt",
      0
     ],
     "destination": [
      "p3_default_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p3_default_h",
      0
     ],
     "destination": [
      "p3_default_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p3_default_c",
      0
     ],
     "destination": [
      "tg_p3_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      23
     ],
     "destination": [
      "p3_value_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p3_value_t",
      1
     ],
     "destination": [
      "p3_value_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p3_value_m0",
      0
     ],
     "destination": [
      "p3_value_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p3_value_t",
      0
     ],
     "destination": [
      "p3_value_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p3_vr",
      0
     ],
     "destination": [
      "p3_value_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p3_value_h",
      0
     ],
     "destination": [
      "p3_value_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p3_value_c",
      0
     ],
     "destination": [
      "tg_p3_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      22
     ],
     "destination": [
      "p4_default_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p4_default_t",
      1
     ],
     "destination": [
      "p4_default_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p4_default_m0",
      0
     ],
     "destination": [
      "p4_default_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p4_default_t",
      0
     ],
     "destination": [
      "p4_default_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p4_rt",
      0
     ],
     "destination": [
      "p4_default_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p4_default_h",
      0
     ],
     "destination": [
      "p4_default_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p4_default_c",
      0
     ],
     "destination": [
      "tg_p4_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      21
     ],
     "destination": [
      "p4_value_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p4_value_t",
      1
     ],
     "destination": [
      "p4_value_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p4_value_m0",
      0
     ],
     "destination": [
      "p4_value_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p4_value_t",
      0
     ],
     "destination": [
      "p4_value_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p4_vr",
      0
     ],
     "destination": [
      "p4_value_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p4_value_h",
      0
     ],
     "destination": [
      "p4_value_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p4_value_c",
      0
     ],
     "destination": [
      "tg_p4_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      20
     ],
     "destination": [
      "p5_default_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p5_default_t",
      1
     ],
     "destination": [
      "p5_default_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p5_default_m0",
      0
     ],
     "destination": [
      "p5_default_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p5_default_t",
      0
     ],
     "destination": [
      "p5_default_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p5_rt",
      0
     ],
     "destination": [
      "p5_default_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p5_default_h",
      0
     ],
     "destination": [
      "p5_default_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p5_default_c",
      0
     ],
     "destination": [
      "tg_p5_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      19
     ],
     "destination": [
      "p5_value_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p5_value_t",
      1
     ],
     "destination": [
      "p5_value_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p5_value_m0",
      0
     ],
     "destination": [
      "p5_value_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p5_value_t",
      0
     ],
     "destination": [
      "p5_value_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p5_vr",
      0
     ],
     "destination": [
      "p5_value_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p5_value_h",
      0
     ],
     "destination": [
      "p5_value_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p5_value_c",
      0
     ],
     "destination": [
      "tg_p5_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      18
     ],
     "destination": [
      "p6_default_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p6_default_t",
      1
     ],
     "destination": [
      "p6_default_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p6_default_m0",
      0
     ],
     "destination": [
      "p6_default_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p6_default_t",
      0
     ],
     "destination": [
      "p6_default_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p6_rt",
      0
     ],
     "destination": [
      "p6_default_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p6_default_h",
      0
     ],
     "destination": [
      "p6_default_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p6_default_c",
      0
     ],
     "destination": [
      "tg_p6_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      17
     ],
     "destination": [
      "p6_value_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p6_value_t",
      1
     ],
     "destination": [
      "p6_value_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p6_value_m0",
      0
     ],
     "destination": [
      "p6_value_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p6_value_t",
      0
     ],
     "destination": [
      "p6_value_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p6_vr",
      0
     ],
     "destination": [
      "p6_value_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p6_value_h",
      0
     ],
     "destination": [
      "p6_value_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p6_value_c",
      0
     ],
     "destination": [
      "tg_p6_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      16
     ],
     "destination": [
      "p7_default_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p7_default_t",
      1
     ],
     "destination": [
      "p7_default_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p7_default_m0",
      0
     ],
     "destination": [
      "p7_default_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p7_default_t",
      0
     ],
     "destination": [
      "p7_default_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p7_rt",
      0
     ],
     "destination": [
      "p7_default_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p7_default_h",
      0
     ],
     "destination": [
      "p7_default_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p7_default_c",
      0
     ],
     "destination": [
      "tg_p7_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      15
     ],
     "destination": [
      "p7_value_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p7_value_t",
      1
     ],
     "destination": [
      "p7_value_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p7_value_m0",
      0
     ],
     "destination": [
      "p7_value_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p7_value_t",
      0
     ],
     "destination": [
      "p7_value_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p7_vr",
      0
     ],
     "destination": [
      "p7_value_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p7_value_h",
      0
     ],
     "destination": [
      "p7_value_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p7_value_c",
      0
     ],
     "destination": [
      "tg_p7_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      14
     ],
     "destination": [
      "p8_default_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p8_default_t",
      1
     ],
     "destination": [
      "p8_default_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p8_default_m0",
      0
     ],
     "destination": [
      "p8_default_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p8_default_t",
      0
     ],
     "destination": [
      "p8_default_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p8_rt",
      0
     ],
     "destination": [
      "p8_default_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p8_default_h",
      0
     ],
     "destination": [
      "p8_default_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p8_default_c",
      0
     ],
     "destination": [
      "tg_p8_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      13
     ],
     "destination": [
      "p8_value_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p8_value_t",
      1
     ],
     "destination": [
      "p8_value_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p8_value_m0",
      0
     ],
     "destination": [
      "p8_value_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p8_value_t",
      0
     ],
     "destination": [
      "p8_value_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p8_vr",
      0
     ],
     "destination": [
      "p8_value_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p8_value_h",
      0
     ],
     "destination": [
      "p8_value_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p8_value_c",
      0
     ],
     "destination": [
      "tg_p8_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      12
     ],
     "destination": [
      "p9_default_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p9_default_t",
      1
     ],
     "destination": [
      "p9_default_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p9_default_m0",
      0
     ],
     "destination": [
      "p9_default_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p9_default_t",
      0
     ],
     "destination": [
      "p9_default_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p9_rt",
      0
     ],
     "destination": [
      "p9_default_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p9_default_h",
      0
     ],
     "destination": [
      "p9_default_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p9_default_c",
      0
     ],
     "destination": [
      "tg_p9_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      11
     ],
     "destination": [
      "p9_value_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p9_value_t",
      1
     ],
     "destination": [
      "p9_value_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p9_value_m0",
      0
     ],
     "destination": [
      "p9_value_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p9_value_t",
      0
     ],
     "destination": [
      "p9_value_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p9_vr",
      0
     ],
     "destination": [
      "p9_value_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p9_value_h",
      0
     ],
     "destination": [
      "p9_value_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p9_value_c",
      0
     ],
     "destination": [
      "tg_p9_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      10
     ],
     "destination": [
      "p10_default_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p10_default_t",
      1
     ],
     "destination": [
      "p10_default_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p10_default_m0",
      0
     ],
     "destination": [
      "p10_default_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p10_default_t",
      0
     ],
     "destination": [
      "p10_default_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p10_rt",
      0
     ],
     "destination": [
      "p10_default_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p10_default_h",
      0
     ],
     "destination": [
      "p10_default_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p10_default_c",
      0
     ],
     "destination": [
      "tg_p10_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      9
     ],
     "destination": [
      "p10_value_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p10_value_t",
      1
     ],
     "destination": [
      "p10_value_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p10_value_m0",
      0
     ],
     "destination": [
      "p10_value_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p10_value_t",
      0
     ],
     "destination": [
      "p10_value_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p10_vr",
      0
     ],
     "destination": [
      "p10_value_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p10_value_h",
      0
     ],
     "destination": [
      "p10_value_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p10_value_c",
      0
     ],
     "destination": [
      "tg_p10_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      8
     ],
     "destination": [
      "p11_default_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p11_default_t",
      1
     ],
     "destination": [
      "p11_default_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p11_default_m0",
      0
     ],
     "destination": [
      "p11_default_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p11_default_t",
      0
     ],
     "destination": [
      "p11_default_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p11_rt",
      0
     ],
     "destination": [
      "p11_default_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p11_default_h",
      0
     ],
     "destination": [
      "p11_default_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p11_default_c",
      0
     ],
     "destination": [
      "tg_p11_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      7
     ],
     "destination": [
      "p11_value_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p11_value_t",
      1
     ],
     "destination": [
      "p11_value_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p11_value_m0",
      0
     ],
     "destination": [
      "p11_value_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p11_value_t",
      0
     ],
     "destination": [
      "p11_value_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p11_vr",
      0
     ],
     "destination": [
      "p11_value_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p11_value_h",
      0
     ],
     "destination": [
      "p11_value_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p11_value_c",
      0
     ],
     "destination": [
      "tg_p11_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      6
     ],
     "destination": [
      "p12_default_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p12_default_t",
      1
     ],
     "destination": [
      "p12_default_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p12_default_m0",
      0
     ],
     "destination": [
      "p12_default_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p12_default_t",
      0
     ],
     "destination": [
      "p12_default_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p12_rt",
      0
     ],
     "destination": [
      "p12_default_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p12_default_h",
      0
     ],
     "destination": [
      "p12_default_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p12_default_c",
      0
     ],
     "destination": [
      "tg_p12_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      5
     ],
     "destination": [
      "p12_value_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p12_value_t",
      1
     ],
     "destination": [
      "p12_value_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p12_value_m0",
      0
     ],
     "destination": [
      "p12_value_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p12_value_t",
      0
     ],
     "destination": [
      "p12_value_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p12_vr",
      0
     ],
     "destination": [
      "p12_value_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p12_value_h",
      0
     ],
     "destination": [
      "p12_value_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p12_value_c",
      0
     ],
     "destination": [
      "tg_p12_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      4
     ],
     "destination": [
      "p13_default_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p13_default_t",
      1
     ],
     "destination": [
      "p13_default_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p13_default_m0",
      0
     ],
     "destination": [
      "p13_default_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p13_default_t",
      0
     ],
     "destination": [
      "p13_default_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p13_rt",
      0
     ],
     "destination": [
      "p13_default_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p13_default_h",
      0
     ],
     "destination": [
      "p13_default_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p13_default_c",
      0
     ],
     "destination": [
      "tg_p13_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      3
     ],
     "destination": [
      "p13_value_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p13_value_t",
      1
     ],
     "destination": [
      "p13_value_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p13_value_m0",
      0
     ],
     "destination": [
      "p13_value_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p13_value_t",
      0
     ],
     "destination": [
      "p13_value_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p13_vr",
      0
     ],
     "destination": [
      "p13_value_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p13_value_h",
      0
     ],
     "destination": [
      "p13_value_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p13_value_c",
      0
     ],
     "destination": [
      "tg_p13_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      2
     ],
     "destination": [
      "p14_default_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p14_default_t",
      1
     ],
     "destination": [
      "p14_default_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p14_default_m0",
      0
     ],
     "destination": [
      "p14_default_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p14_default_t",
      0
     ],
     "destination": [
      "p14_default_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p14_rt",
      0
     ],
     "destination": [
      "p14_default_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p14_default_h",
      0
     ],
     "destination": [
      "p14_default_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p14_default_c",
      0
     ],
     "destination": [
      "tg_p14_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "top",
      1
     ],
     "destination": [
      "p14_value_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p14_value_t",
      1
     ],
     "destination": [
      "p14_value_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p14_value_m0",
      0
     ],
     "destination": [
      "p14_value_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p14_value_t",
      0
     ],
     "destination": [
      "p14_value_h",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p14_vr",
      0
     ],
     "destination": [
      "p14_value_h",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p14_value_h",
      0
     ],
     "destination": [
      "p14_value_c",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p14_value_c",
      0
     ],
     "destination": [
      "tg_p14_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p0_default_a",
      0
     ],
     "destination": [
      "p0_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p0_value_a",
      0
     ],
     "destination": [
      "p0_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p1_default_a",
      0
     ],
     "destination": [
      "p1_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p1_value_a",
      0
     ],
     "destination": [
      "p1_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p2_default_a",
      0
     ],
     "destination": [
      "p2_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p2_value_a",
      0
     ],
     "destination": [
      "p2_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p3_default_a",
      0
     ],
     "destination": [
      "p3_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p3_value_a",
      0
     ],
     "destination": [
      "p3_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p4_default_a",
      0
     ],
     "destination": [
      "p4_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p4_value_a",
      0
     ],
     "destination": [
      "p4_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p5_default_a",
      0
     ],
     "destination": [
      "p5_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p5_value_a",
      0
     ],
     "destination": [
      "p5_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p6_default_a",
      0
     ],
     "destination": [
      "p6_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p6_value_a",
      0
     ],
     "destination": [
      "p6_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p7_default_a",
      0
     ],
     "destination": [
      "p7_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p7_value_a",
      0
     ],
     "destination": [
      "p7_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p8_default_a",
      0
     ],
     "destination": [
      "p8_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p8_value_a",
      0
     ],
     "destination": [
      "p8_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p9_default_a",
      0
     ],
     "destination": [
      "p9_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p9_value_a",
      0
     ],
     "destination": [
      "p9_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p10_default_a",
      0
     ],
     "destination": [
      "p10_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p10_value_a",
      0
     ],
     "destination": [
      "p10_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p11_default_a",
      0
     ],
     "destination": [
      "p11_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p11_value_a",
      0
     ],
     "destination": [
      "p11_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p12_default_a",
      0
     ],
     "destination": [
      "p12_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p12_value_a",
      0
     ],
     "destination": [
      "p12_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p13_default_a",
      0
     ],
     "destination": [
      "p13_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p13_value_a",
      0
     ],
     "destination": [
      "p13_value_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p14_default_a",
      0
     ],
     "destination": [
      "p14_default_a",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tg_p14_value_a",
      0
     ],
     "destination": [
      "p14_value_a",
      0
     ]
    }
   }
  ]
 }
}