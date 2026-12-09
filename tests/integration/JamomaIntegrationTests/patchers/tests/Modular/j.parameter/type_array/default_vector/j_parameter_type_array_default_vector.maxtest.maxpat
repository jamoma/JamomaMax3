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
   24181.4,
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
      30.0,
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
      16757.6,
      222.0,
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
      16757.6,
      158.0,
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
      16757.6,
      286.0,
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
      16850.0,
      286.0,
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
      16844.2,
      158.0,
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
      17128.4,
      222.0,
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
      16942.4,
      158.0,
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
      17249.8,
      222.0,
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
      17034.8,
      158.0,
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
      17249.8,
      286.0,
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
      17342.2,
      286.0,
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
      17121.4,
      158.0,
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
      17614.8,
      222.0,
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
      17219.6,
      158.0,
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
      17736.2,
      222.0,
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
      17312.0,
      158.0,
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
      17736.2,
      286.0,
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
      17828.6,
      286.0,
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
      17398.6,
      158.0,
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
      18107.0,
      222.0,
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
      17496.8,
      158.0,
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
      18228.4,
      222.0,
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
      17589.2,
      158.0,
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
      18228.4,
      286.0,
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
      18320.8,
      286.0,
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
      17675.8,
      158.0,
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
      18593.4,
      222.0,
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
      17774.0,
      158.0,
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
      18714.8,
      222.0,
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
      17866.4,
      158.0,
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
      18714.8,
      286.0,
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
      18807.2,
      286.0,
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
      17953.0,
      158.0,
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
      19103.0,
      222.0,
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
      18051.2,
      158.0,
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
      19224.4,
      222.0,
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
      18143.6,
      158.0,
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
      19224.4,
      286.0,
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
      19316.8,
      286.0,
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
      18230.2,
      158.0,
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
      19595.2,
      222.0,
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
      18328.4,
      158.0,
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
      19716.6,
      222.0,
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
      18420.8,
      158.0,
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
      19716.6,
      286.0,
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
      19809.0,
      286.0,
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
      18507.4,
      158.0,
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
      20070.0,
      222.0,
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
      18605.6,
      158.0,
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
      20191.4,
      222.0,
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
      18698.0,
      158.0,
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
      20191.4,
      286.0,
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
      20283.8,
      286.0,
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
      18784.6,
      158.0,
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
      20550.6,
      222.0,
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
      18882.8,
      158.0,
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
      20672.0,
      222.0,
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
      18975.2,
      158.0,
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
      20672.0,
      286.0,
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
      20764.4,
      286.0,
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
      19061.8,
      158.0,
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
      21025.4,
      222.0,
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
      19160.0,
      158.0,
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
      21146.8,
      222.0,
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
      19252.4,
      158.0,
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
      21146.8,
      286.0,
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
      21239.2,
      286.0,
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
      19339.0,
      158.0,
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
      21500.2,
      222.0,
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
      19437.2,
      158.0,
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
      21621.6,
      222.0,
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
      19529.6,
      158.0,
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
      21621.6,
      286.0,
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
      21719.8,
      286.0,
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
      19622.0,
      158.0,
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
      21980.8,
      222.0,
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
      19726.0,
      158.0,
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
      22102.2,
      222.0,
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
      19824.2,
      158.0,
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
      22102.2,
      286.0,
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
      22200.4,
      286.0,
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
      19916.6,
      158.0,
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
      22536.8,
      222.0,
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
      20020.6,
      158.0,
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
      22658.2,
      222.0,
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
      20118.8,
      158.0,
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
      22658.2,
      286.0,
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
      22756.4,
      286.0,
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
      20211.2,
      158.0,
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
      23063.8,
      222.0,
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
      20315.2,
      158.0,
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
      23185.2,
      222.0,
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
      20413.4,
      158.0,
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
      23185.2,
      286.0,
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
      23283.4,
      286.0,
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
      20505.8,
      158.0,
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
      23585.0,
      222.0,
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
      20609.8,
      158.0,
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
      23706.4,
      222.0,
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
      20708.0,
      158.0,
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
      23706.4,
      286.0,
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
      23804.6,
      286.0,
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
      20800.4,
      158.0,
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
      24054.0,
      222.0,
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
      20904.4,
      158.0,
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
      30.0,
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
      30.0,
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
      16194.6,
      158.0,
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
      16194.6,
      222.0,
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
      16194.6,
      286.0,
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
      16194.6,
      350.0,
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
      16194.6,
      414.0,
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
      16194.6,
      542.0,
      515.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/position_xyz_default"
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
      15643.2,
      158.0,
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
      15643.2,
      222.0,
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
      15643.2,
      286.0,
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
      15643.2,
      350.0,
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
      15643.2,
      414.0,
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
      15643.2,
      542.0,
      503.4,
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
      15086.0,
      158.0,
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
      15086.0,
      222.0,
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
      15086.0,
      286.0,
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
      15086.0,
      350.0,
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
      15086.0,
      414.0,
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
      15086.0,
      542.0,
      509.2,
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
      14540.4,
      158.0,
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
      14540.4,
      222.0,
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
      14540.4,
      286.0,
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
      14540.4,
      350.0,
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
      14540.4,
      414.0,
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
      14540.4,
      542.0,
      497.6,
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
      13977.4,
      158.0,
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
      13977.4,
      222.0,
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
      13977.4,
      286.0,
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
      13977.4,
      350.0,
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
      13977.4,
      414.0,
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
      13977.4,
      542.0,
      515.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/position_aed_default"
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
      13426.0,
      158.0,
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
      13426.0,
      222.0,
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
      13426.0,
      286.0,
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
      13426.0,
      350.0,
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
      13426.0,
      414.0,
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
      13426.0,
      542.0,
      503.4,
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
      12868.8,
      158.0,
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
      12868.8,
      222.0,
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
      12868.8,
      286.0,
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
      12868.8,
      350.0,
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
      12868.8,
      414.0,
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
      12868.8,
      542.0,
      509.2,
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
      12323.2,
      158.0,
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
      12323.2,
      222.0,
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
      12323.2,
      286.0,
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
      12323.2,
      350.0,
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
      12323.2,
      414.0,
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
      12323.2,
      542.0,
      497.6,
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
      11742.8,
      158.0,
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
      11742.8,
      222.0,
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
      11742.8,
      286.0,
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
      11742.8,
      350.0,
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
      11742.8,
      414.0,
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
      11742.8,
      542.0,
      532.4,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/position_openGL_default"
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
      11174.0,
      158.0,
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
      11174.0,
      222.0,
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
      11174.0,
      286.0,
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
      11174.0,
      350.0,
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
      11174.0,
      414.0,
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
      11174.0,
      542.0,
      520.8,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/position_openGL_value"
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
      10611.0,
      158.0,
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
      10611.0,
      222.0,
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
      10611.0,
      286.0,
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
      10611.0,
      350.0,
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
      10611.0,
      414.0,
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
      10611.0,
      542.0,
      515.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/position_daz_default"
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
      10059.6,
      158.0,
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
      10059.6,
      222.0,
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
      10059.6,
      286.0,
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
      10059.6,
      350.0,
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
      10059.6,
      414.0,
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
      10059.6,
      542.0,
      503.4,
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
      9514.0,
      158.0,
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
      9514.0,
      222.0,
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
      9514.0,
      286.0,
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
      9514.0,
      350.0,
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
      9514.0,
      414.0,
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
      9514.0,
      542.0,
      497.6,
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
      8980.0,
      158.0,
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
      8980.0,
      222.0,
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
      8980.0,
      286.0,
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
      8980.0,
      350.0,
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
      8980.0,
      414.0,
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
      8980.0,
      542.0,
      486.0,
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
      8428.6,
      158.0,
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
      8428.6,
      222.0,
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
      8428.6,
      286.0,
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
      8428.6,
      350.0,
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
      8428.6,
      414.0,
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
      8428.6,
      542.0,
      503.4,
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
      7888.8,
      158.0,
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
      7888.8,
      222.0,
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
      7888.8,
      286.0,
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
      7888.8,
      350.0,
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
      7888.8,
      414.0,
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
      7888.8,
      542.0,
      491.8,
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
      7343.2,
      158.0,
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
      7343.2,
      222.0,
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
      7343.2,
      286.0,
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
      7343.2,
      350.0,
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
      7343.2,
      414.0,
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
      7343.2,
      542.0,
      497.6,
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
      6809.2,
      158.0,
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
      6809.2,
      222.0,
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
      6809.2,
      286.0,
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
      6809.2,
      350.0,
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
      6809.2,
      414.0,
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
      6809.2,
      542.0,
      486.0,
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
      6263.6,
      158.0,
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
      6263.6,
      222.0,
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
      6263.6,
      286.0,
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
      6263.6,
      350.0,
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
      6263.6,
      414.0,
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
      6263.6,
      542.0,
      497.6,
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
      5729.6,
      158.0,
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
      5729.6,
      222.0,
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
      5729.6,
      286.0,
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
      5729.6,
      350.0,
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
      5729.6,
      414.0,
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
      5729.6,
      542.0,
      486.0,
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
      5184.0,
      158.0,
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
      5184.0,
      222.0,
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
      5184.0,
      286.0,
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
      5184.0,
      350.0,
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
      5184.0,
      414.0,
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
      5184.0,
      542.0,
      497.6,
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
      4650.0,
      158.0,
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
      4650.0,
      222.0,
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
      4650.0,
      286.0,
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
      4650.0,
      350.0,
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
      4650.0,
      414.0,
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
      4650.0,
      542.0,
      486.0,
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
      4029.0,
      158.0,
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
      4029.0,
      222.0,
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
      4029.0,
      286.0,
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
      4029.0,
      350.0,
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
      4029.0,
      414.0,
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
      4029.0,
      542.0,
      573.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/orientation_quaternion_default"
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
      3419.6,
      158.0,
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
      3419.6,
      222.0,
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
      3419.6,
      286.0,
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
      3419.6,
      350.0,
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
      3419.6,
      414.0,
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
      3419.6,
      542.0,
      561.4,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/orientation_quaternion_value"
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
      2827.6,
      158.0,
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
      2827.6,
      222.0,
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
      2827.6,
      286.0,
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
      2827.6,
      350.0,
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
      2827.6,
      414.0,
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
      2827.6,
      542.0,
      544.0,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/orientation_euler_default"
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
      2247.2,
      158.0,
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
      2247.2,
      222.0,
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
      2247.2,
      286.0,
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
      2247.2,
      350.0,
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
      2247.2,
      414.0,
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
      2247.2,
      542.0,
      532.4,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/orientation_euler_value"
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
      1661.0,
      158.0,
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
      1661.0,
      222.0,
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
      1661.0,
      286.0,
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
      1661.0,
      350.0,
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
      1661.0,
      414.0,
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
      1661.0,
      542.0,
      538.2,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/orientation_axis_default"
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
      1086.4,
      158.0,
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
      1086.4,
      222.0,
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
      1086.4,
      286.0,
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
      1086.4,
      350.0,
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
      1086.4,
      414.0,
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
      1086.4,
      542.0,
      526.6,
      22.0
     ],
     "text": "test.assert Jamoma/Modular/j.parameter/type_array/default_vector/orientation_axis_value"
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
      552.4,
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
      552.4,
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
      552.4,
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
      552.4,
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
      552.4,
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
      552.4,
      542.0,
      486.0,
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
      30.0,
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
      30.0,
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
      30.0,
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
      30.0,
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
      30.0,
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
      30.0,
      542.0,
      474.4,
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
      16194.6,
      478.0,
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
      15643.2,
      478.0,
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
      15086.0,
      478.0,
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
      14540.4,
      478.0,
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
      13977.4,
      478.0,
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
      13426.0,
      478.0,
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
      12868.8,
      478.0,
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
      12323.2,
      478.0,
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
      11742.8,
      478.0,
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
      11174.0,
      478.0,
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
      10611.0,
      478.0,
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
      10059.6,
      478.0,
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
      9514.0,
      478.0,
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
      8980.0,
      478.0,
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
      8428.6,
      478.0,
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
      7888.8,
      478.0,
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
      7343.2,
      478.0,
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
      6809.2,
      478.0,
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
      6263.6,
      478.0,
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
      5729.6,
      478.0,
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
      5184.0,
      478.0,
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
      4650.0,
      478.0,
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
      4029.0,
      478.0,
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
      3419.6,
      478.0,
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
      2827.6,
      478.0,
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
      2247.2,
      478.0,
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
      1661.0,
      478.0,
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
      1086.4,
      478.0,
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
      552.4,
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
      30.0,
      478.0,
      24.0,
      24.0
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
