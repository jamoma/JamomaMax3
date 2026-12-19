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
   1137.4,
   1436.0
  ],
  "boxes": [
   {
    "box": {
     "id": "world",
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
      432.0,
      196.0,
      22.0
     ],
     "text": "jit.world @visible 0 @enable 1"
    }
   },
   {
    "box": {
     "id": "mod",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      492.0,
      624.0,
      132.2,
      22.0
     ],
     "text": "keyscreen%.model fx"
    }
   },
   {
    "box": {
     "id": "mod_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      256.0,
      432.0,
      51.0,
      22.0
     ],
     "text": "r mod"
    }
   },
   {
    "box": {
     "id": "px",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      466.6,
      816.0,
      126.4,
      22.0
     ],
     "text": "js video_pixels.js"
    }
   },
   {
    "box": {
     "id": "px_r0",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      331.0,
      432.0,
      45.2,
      22.0
     ],
     "text": "r px"
    }
   },
   {
    "box": {
     "id": "px_s0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      466.6,
      880.0,
      62.6,
      22.0
     ],
     "text": "s pxsrc"
    }
   },
   {
    "box": {
     "id": "px_s1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      553.2,
      880.0,
      56.8,
      22.0
     ],
     "text": "s pxok"
    }
   },
   {
    "box": {
     "id": "rsrc",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400.2,
      432.0,
      62.6,
      22.0
     ],
     "text": "r pxsrc"
    }
   },
   {
    "box": {
     "id": "which",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      443.5,
      496.0,
      68.4,
      22.0
     ],
     "text": "gate 3 1"
    }
   },
   {
    "box": {
     "id": "rin",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      486.8,
      432.0,
      80.0,
      22.0
     ],
     "text": "r to_input"
    }
   },
   {
    "box": {
     "id": "up0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      443.5,
      560.0,
      103.2,
      22.0
     ],
     "text": "jit.gl.texture"
    }
   },
   {
    "box": {
     "id": "up1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      570.7,
      560.0,
      103.2,
      22.0
     ],
     "text": "jit.gl.texture"
    }
   },
   {
    "box": {
     "id": "up2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      697.9,
      560.0,
      103.2,
      22.0
     ],
     "text": "jit.gl.texture"
    }
   },
   {
    "box": {
     "id": "rout",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      831.1,
      432.0,
      97.4,
      22.0
     ],
     "text": "r from_output"
    }
   },
   {
    "box": {
     "id": "rb0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      492.0,
      688.0,
      132.2,
      22.0
     ],
     "text": "jit.matrix @adapt 1"
    }
   },
   {
    "box": {
     "id": "g0",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      602.1,
      752.0,
      45.2,
      22.0
     ],
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "open",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      712.2,
      432.0,
      80.0,
      22.0
     ],
     "text": "loadmess 1"
    }
   },
   {
    "box": {
     "id": "r_mode",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      958.5,
      432.0,
      80.0,
      22.0
     ],
     "text": "r set_mode"
    }
   },
   {
    "box": {
     "id": "send_mode",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      958.5,
      496.0,
      109.0,
      22.0
     ],
     "text": "j.send /fx/mode"
    }
   },
   {
    "box": {
     "id": "rc_mode",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      932.0,
      126.4,
      22.0
     ],
     "text": "j.receive /fx/mode"
    }
   },
   {
    "box": {
     "id": "s_mode",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      59.0,
      996.0,
      74.2,
      22.0
     ],
     "text": "s is_mode"
    }
   },
   {
    "box": {
     "id": "r_key",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      186.4,
      932.0,
      74.2,
      22.0
     ],
     "text": "r set_key"
    }
   },
   {
    "box": {
     "id": "send_key",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      186.4,
      996.0,
      103.2,
      22.0
     ],
     "text": "j.send /fx/key"
    }
   },
   {
    "box": {
     "id": "rc_key",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      319.6,
      932.0,
      120.6,
      22.0
     ],
     "text": "j.receive /fx/key"
    }
   },
   {
    "box": {
     "id": "s_key",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      348.6,
      996.0,
      68.4,
      22.0
     ],
     "text": "s is_key"
    }
   },
   {
    "box": {
     "id": "r_mask",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      470.2,
      932.0,
      80.0,
      22.0
     ],
     "text": "r set_mask"
    }
   },
   {
    "box": {
     "id": "send_mask",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      470.2,
      996.0,
      109.0,
      22.0
     ],
     "text": "j.send /fx/mask"
    }
   },
   {
    "box": {
     "id": "rc_mask",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      609.2,
      932.0,
      126.4,
      22.0
     ],
     "text": "j.receive /fx/mask"
    }
   },
   {
    "box": {
     "id": "s_mask",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      638.2,
      996.0,
      74.2,
      22.0
     ],
     "text": "s is_mask"
    }
   },
   {
    "box": {
     "id": "r_target",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      765.6,
      932.0,
      91.6,
      22.0
     ],
     "text": "r set_target"
    }
   },
   {
    "box": {
     "id": "send_target",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      765.6,
      996.0,
      120.6,
      22.0
     ],
     "text": "j.send /fx/target"
    }
   },
   {
    "box": {
     "id": "rc_target",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      916.2,
      932.0,
      138.0,
      22.0
     ],
     "text": "j.receive /fx/target"
    }
   },
   {
    "box": {
     "id": "s_target",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      945.2,
      996.0,
      85.8,
      22.0
     ],
     "text": "s is_target"
    }
   },
   {
    "box": {
     "id": "r_key_red",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      1048.0,
      97.4,
      22.0
     ],
     "text": "r set_key_red"
    }
   },
   {
    "box": {
     "id": "send_key_red",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      1112.0,
      126.4,
      22.0
     ],
     "text": "j.send /fx/key/red"
    }
   },
   {
    "box": {
     "id": "rc_key_red",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      186.4,
      1048.0,
      143.8,
      22.0
     ],
     "text": "j.receive /fx/key/red"
    }
   },
   {
    "box": {
     "id": "s_key_red",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      215.4,
      1112.0,
      91.6,
      22.0
     ],
     "text": "s is_key_red"
    }
   },
   {
    "box": {
     "id": "r_key_green",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360.2,
      1048.0,
      109.0,
      22.0
     ],
     "text": "r set_key_green"
    }
   },
   {
    "box": {
     "id": "send_key_green",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360.2,
      1112.0,
      138.0,
      22.0
     ],
     "text": "j.send /fx/key/green"
    }
   },
   {
    "box": {
     "id": "rc_key_green",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      528.2,
      1048.0,
      155.4,
      22.0
     ],
     "text": "j.receive /fx/key/green"
    }
   },
   {
    "box": {
     "id": "s_key_green",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      557.2,
      1112.0,
      103.2,
      22.0
     ],
     "text": "s is_key_green"
    }
   },
   {
    "box": {
     "id": "r_key_blue",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      713.6,
      1048.0,
      103.2,
      22.0
     ],
     "text": "r set_key_blue"
    }
   },
   {
    "box": {
     "id": "send_key_blue",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      713.6,
      1112.0,
      132.2,
      22.0
     ],
     "text": "j.send /fx/key/blue"
    }
   },
   {
    "box": {
     "id": "rc_key_blue",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      875.8,
      1048.0,
      149.6,
      22.0
     ],
     "text": "j.receive /fx/key/blue"
    }
   },
   {
    "box": {
     "id": "s_key_blue",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      904.8,
      1112.0,
      97.4,
      22.0
     ],
     "text": "s is_key_blue"
    }
   },
   {
    "box": {
     "id": "r_tolerance",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      1164.0,
      109.0,
      22.0
     ],
     "text": "r set_tolerance"
    }
   },
   {
    "box": {
     "id": "send_tolerance",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      30.0,
      1228.0,
      138.0,
      22.0
     ],
     "text": "j.send /fx/tolerance"
    }
   },
   {
    "box": {
     "id": "rc_tolerance",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      198.0,
      1164.0,
      155.4,
      22.0
     ],
     "text": "j.receive /fx/tolerance"
    }
   },
   {
    "box": {
     "id": "s_tolerance",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      227.0,
      1228.0,
      103.2,
      22.0
     ],
     "text": "s is_tolerance"
    }
   },
   {
    "box": {
     "id": "r_video_mute",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      383.4,
      1164.0,
      114.8,
      22.0
     ],
     "text": "r set_video_mute"
    }
   },
   {
    "box": {
     "id": "send_video_mute",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      383.4,
      1228.0,
      143.8,
      22.0
     ],
     "text": "j.send /fx/video/mute"
    }
   },
   {
    "box": {
     "id": "rc_video_mute",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      557.2,
      1164.0,
      161.2,
      22.0
     ],
     "text": "j.receive /fx/video/mute"
    }
   },
   {
    "box": {
     "id": "s_video_mute",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      586.2,
      1228.0,
      109.0,
      22.0
     ],
     "text": "s is_video_mute"
    }
   },
   {
    "box": {
     "id": "r_video_bypass",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      748.4,
      1164.0,
      126.4,
      22.0
     ],
     "text": "r set_video_bypass"
    }
   },
   {
    "box": {
     "id": "send_video_bypass",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      748.4,
      1228.0,
      155.4,
      22.0
     ],
     "text": "j.send /fx/video/bypass"
    }
   },
   {
    "box": {
     "id": "rc_video_bypass",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      933.8,
      1164.0,
      172.8,
      22.0
     ],
     "text": "j.receive /fx/video/bypass"
    }
   },
   {
    "box": {
     "id": "s_video_bypass",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      962.8,
      1228.0,
      120.6,
      22.0
     ],
     "text": "s is_video_bypass"
    }
   },
   {
    "box": {
     "id": "ds_mode",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      30.0,
      1280.0,
      80.0,
      22.0
     ],
     "text": "s set_mode"
    }
   },
   {
    "box": {
     "id": "dr_mode",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      140.0,
      1280.0,
      74.2,
      22.0
     ],
     "text": "r is_mode"
    }
   },
   {
    "box": {
     "id": "ds_key",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      244.2,
      1280.0,
      74.2,
      22.0
     ],
     "text": "s set_key"
    }
   },
   {
    "box": {
     "id": "dr_key",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      348.4,
      1280.0,
      68.4,
      22.0
     ],
     "text": "r is_key"
    }
   },
   {
    "box": {
     "id": "ds_mask",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      446.8,
      1280.0,
      80.0,
      22.0
     ],
     "text": "s set_mask"
    }
   },
   {
    "box": {
     "id": "dr_mask",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      556.8,
      1280.0,
      74.2,
      22.0
     ],
     "text": "r is_mask"
    }
   },
   {
    "box": {
     "id": "ds_target",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      661.0,
      1280.0,
      91.6,
      22.0
     ],
     "text": "s set_target"
    }
   },
   {
    "box": {
     "id": "dr_target",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      782.6,
      1280.0,
      85.8,
      22.0
     ],
     "text": "r is_target"
    }
   },
   {
    "box": {
     "id": "ds_key_red",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      898.4,
      1280.0,
      97.4,
      22.0
     ],
     "text": "s set_key_red"
    }
   },
   {
    "box": {
     "id": "dr_key_red",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1025.8,
      1280.0,
      91.6,
      22.0
     ],
     "text": "r is_key_red"
    }
   },
   {
    "box": {
     "id": "ds_key_green",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      30.0,
      1332.0,
      109.0,
      22.0
     ],
     "text": "s set_key_green"
    }
   },
   {
    "box": {
     "id": "dr_key_green",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      169.0,
      1332.0,
      103.2,
      22.0
     ],
     "text": "r is_key_green"
    }
   },
   {
    "box": {
     "id": "ds_key_blue",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      302.2,
      1332.0,
      103.2,
      22.0
     ],
     "text": "s set_key_blue"
    }
   },
   {
    "box": {
     "id": "dr_key_blue",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      435.4,
      1332.0,
      97.4,
      22.0
     ],
     "text": "r is_key_blue"
    }
   },
   {
    "box": {
     "id": "ds_tolerance",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      562.8,
      1332.0,
      109.0,
      22.0
     ],
     "text": "s set_tolerance"
    }
   },
   {
    "box": {
     "id": "dr_tolerance",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      701.8,
      1332.0,
      103.2,
      22.0
     ],
     "text": "r is_tolerance"
    }
   },
   {
    "box": {
     "id": "ds_video_mute",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      835.0,
      1332.0,
      114.8,
      22.0
     ],
     "text": "s set_video_mute"
    }
   },
   {
    "box": {
     "id": "dr_video_mute",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      979.8,
      1332.0,
      109.0,
      22.0
     ],
     "text": "r is_video_mute"
    }
   },
   {
    "box": {
     "id": "ds_video_bypass",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      30.0,
      1384.0,
      126.4,
      22.0
     ],
     "text": "s set_video_bypass"
    }
   },
   {
    "box": {
     "id": "dr_video_bypass",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      186.4,
      1384.0,
      120.6,
      22.0
     ],
     "text": "r is_video_bypass"
    }
   },
   {
    "box": {
     "id": "ds_mod",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      337.0,
      1384.0,
      51.0,
      22.0
     ],
     "text": "s mod"
    }
   },
   {
    "box": {
     "id": "ds_out",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      418.0,
      1384.0,
      97.4,
      22.0
     ],
     "text": "s from_output"
    }
   },
   {
    "box": {
     "id": "ds_in",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      545.4,
      1384.0,
      80.0,
      22.0
     ],
     "text": "s to_input"
    }
   },
   {
    "box": {
     "id": "ds_px",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      655.4,
      1384.0,
      45.2,
      22.0
     ],
     "text": "s px"
    }
   },
   {
    "box": {
     "id": "dr_ok",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      730.6,
      1384.0,
      56.8,
      22.0
     ],
     "text": "r pxok"
    }
   },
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
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      64.0,
      57.8,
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
       779.4,
       4290.0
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
          449.8,
          4070.0,
          56.8,
          22.0
         ],
         "text": "r pxok"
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
          449.8,
          4110.0,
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
          530.2,
          4030.0,
          219.2,
          22.0
         ],
         "text": "r keyscreen%_controls_bypass_begin"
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
          530.2,
          4070.0,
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
          449.8,
          4150.0,
          45.2,
          22.0
         ],
         "text": "== 1"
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
          4230.0,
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
          449.8,
          4230.0,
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
          150.0,
          110.0,
          219.2,
          22.0
         ],
         "text": "s keyscreen%_controls_bypass_begin"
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
          150.0,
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
          150.0,
          150.0,
          259.8,
          20.0
         ],
         "text": "the OpenGL context and the model are made"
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
          51.0,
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
          150.0,
          270.0,
          97.4,
          22.0
         ],
         "text": "s set_key_red"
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
          150.0,
          230.0,
          40.0,
          22.0
         ],
         "text": "0."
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
          30.0,
          350.0,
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
          30.0,
          390.0,
          51.0,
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
          150.0,
          470.0,
          109.0,
          22.0
         ],
         "text": "s set_key_green"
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
          150.0,
          430.0,
          68.4,
          22.0
         ],
         "text": "0.701961"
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
          30.0,
          510.0,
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
          30.0,
          550.0,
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
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          590.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s5_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          670.0,
          103.2,
          22.0
         ],
         "text": "s set_key_blue"
        }
       },
       {
        "box": {
         "id": "m5_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          630.0,
          68.4,
          22.0
         ],
         "text": "0.168627"
        }
       },
       {
        "box": {
         "id": "w5",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          710.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w6",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          750.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t7",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          790.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s7_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          870.0,
          109.0,
          22.0
         ],
         "text": "s set_tolerance"
        }
       },
       {
        "box": {
         "id": "m7_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          830.0,
          45.2,
          22.0
         ],
         "text": "0.55"
        }
       },
       {
        "box": {
         "id": "w7",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          910.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          950.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t9",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          990.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s9_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          1070.0,
          74.2,
          22.0
         ],
         "text": "s set_key"
        }
       },
       {
        "box": {
         "id": "m9_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          1030.0,
          40.0,
          22.0
         ],
         "text": "3"
        }
       },
       {
        "box": {
         "id": "w9",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1110.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w10",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1150.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t11",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          1190.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s11_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          1270.0,
          80.0,
          22.0
         ],
         "text": "s set_mask"
        }
       },
       {
        "box": {
         "id": "m11_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          1230.0,
          40.0,
          22.0
         ],
         "text": "1"
        }
       },
       {
        "box": {
         "id": "w11",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1310.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w12",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1350.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t13",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          1390.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s13_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          1470.0,
          91.6,
          22.0
         ],
         "text": "s set_target"
        }
       },
       {
        "box": {
         "id": "m13_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          1430.0,
          40.0,
          22.0
         ],
         "text": "2"
        }
       },
       {
        "box": {
         "id": "w13",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1510.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w14",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1550.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t15",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          1590.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s15_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          1670.0,
          126.4,
          22.0
         ],
         "text": "s set_video_bypass"
        }
       },
       {
        "box": {
         "id": "m15_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          1630.0,
          40.0,
          22.0
         ],
         "text": "1"
        }
       },
       {
        "box": {
         "id": "w15",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1710.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w16",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1750.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t17",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          1790.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s17_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          1870.0,
          80.0,
          22.0
         ],
         "text": "s set_mode"
        }
       },
       {
        "box": {
         "id": "m17_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          1830.0,
          40.0,
          22.0
         ],
         "text": "0"
        }
       },
       {
        "box": {
         "id": "w17",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1910.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w18",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1950.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t19",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          1990.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s19_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          2070.0,
          80.0,
          22.0
         ],
         "text": "s to_input"
        }
       },
       {
        "box": {
         "id": "m19_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          2030.0,
          40.0,
          22.0
         ],
         "text": "3"
        }
       },
       {
        "box": {
         "id": "w19",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2110.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w20",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2150.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t21",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          2190.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s21_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          2270.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m21_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          2230.0,
          51.0,
          22.0
         ],
         "text": "clear"
        }
       },
       {
        "box": {
         "id": "w21",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2310.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w22",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2350.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t23",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          2390.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s23_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          2470.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m23_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          2430.0,
          103.2,
          22.0
         ],
         "text": "solid 20 30 40"
        }
       },
       {
        "box": {
         "id": "w23",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2510.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w24",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2550.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t25",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          2590.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s25_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          2670.0,
          80.0,
          22.0
         ],
         "text": "s to_input"
        }
       },
       {
        "box": {
         "id": "m25_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          2630.0,
          40.0,
          22.0
         ],
         "text": "2"
        }
       },
       {
        "box": {
         "id": "w25",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2710.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w26",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2750.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t27",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          2790.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s27_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          2870.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m27_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          2830.0,
          51.0,
          22.0
         ],
         "text": "clear"
        }
       },
       {
        "box": {
         "id": "w27",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2910.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w28",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          2950.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t29",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          2990.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s29_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          3070.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m29_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          3030.0,
          126.4,
          22.0
         ],
         "text": "alpha 0 250 179 43"
        }
       },
       {
        "box": {
         "id": "w29",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3110.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w30",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3150.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t31",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          3190.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s31_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          3270.0,
          80.0,
          22.0
         ],
         "text": "s to_input"
        }
       },
       {
        "box": {
         "id": "m31_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          3230.0,
          40.0,
          22.0
         ],
         "text": "1"
        }
       },
       {
        "box": {
         "id": "w31",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3310.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w32",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3350.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t33",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          3390.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s33_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          3470.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m33_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          3430.0,
          51.0,
          22.0
         ],
         "text": "clear"
        }
       },
       {
        "box": {
         "id": "w33",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3510.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w34",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3550.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t35",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          3590.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s35_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          3670.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m35_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          3630.0,
          114.8,
          22.0
         ],
         "text": "solid 200 110 90"
        }
       },
       {
        "box": {
         "id": "w35",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3710.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w36",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3750.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w37",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3790.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w38",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3830.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t39",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          3870.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s39_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          3950.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m39_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          3910.0,
          143.8,
          22.0
         ],
         "text": "expect 8 8 200 110 90"
        }
       },
       {
        "box": {
         "id": "w39",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          3990.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w40",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          4030.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t41",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          4070.0,
          51.0,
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
          1
         ],
         "destination": [
          "m5_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m5_0",
          0
         ],
         "destination": [
          "s5_0",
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
          "w5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w5",
          0
         ],
         "destination": [
          "w6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w6",
          0
         ],
         "destination": [
          "t7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t7",
          1
         ],
         "destination": [
          "m7_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m7_0",
          0
         ],
         "destination": [
          "s7_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t7",
          0
         ],
         "destination": [
          "w7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w7",
          0
         ],
         "destination": [
          "w8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w8",
          0
         ],
         "destination": [
          "t9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t9",
          1
         ],
         "destination": [
          "m9_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m9_0",
          0
         ],
         "destination": [
          "s9_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t9",
          0
         ],
         "destination": [
          "w9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w9",
          0
         ],
         "destination": [
          "w10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w10",
          0
         ],
         "destination": [
          "t11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t11",
          1
         ],
         "destination": [
          "m11_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m11_0",
          0
         ],
         "destination": [
          "s11_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t11",
          0
         ],
         "destination": [
          "w11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w11",
          0
         ],
         "destination": [
          "w12",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w12",
          0
         ],
         "destination": [
          "t13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t13",
          1
         ],
         "destination": [
          "m13_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m13_0",
          0
         ],
         "destination": [
          "s13_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t13",
          0
         ],
         "destination": [
          "w13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w13",
          0
         ],
         "destination": [
          "w14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w14",
          0
         ],
         "destination": [
          "t15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t15",
          1
         ],
         "destination": [
          "m15_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m15_0",
          0
         ],
         "destination": [
          "s15_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t15",
          0
         ],
         "destination": [
          "w15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w15",
          0
         ],
         "destination": [
          "w16",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w16",
          0
         ],
         "destination": [
          "t17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t17",
          1
         ],
         "destination": [
          "m17_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m17_0",
          0
         ],
         "destination": [
          "s17_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t17",
          0
         ],
         "destination": [
          "w17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w17",
          0
         ],
         "destination": [
          "w18",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w18",
          0
         ],
         "destination": [
          "t19",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t19",
          1
         ],
         "destination": [
          "m19_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m19_0",
          0
         ],
         "destination": [
          "s19_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t19",
          0
         ],
         "destination": [
          "w19",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w19",
          0
         ],
         "destination": [
          "w20",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w20",
          0
         ],
         "destination": [
          "t21",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t21",
          1
         ],
         "destination": [
          "m21_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m21_0",
          0
         ],
         "destination": [
          "s21_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t21",
          0
         ],
         "destination": [
          "w21",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w21",
          0
         ],
         "destination": [
          "w22",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w22",
          0
         ],
         "destination": [
          "t23",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t23",
          1
         ],
         "destination": [
          "m23_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m23_0",
          0
         ],
         "destination": [
          "s23_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t23",
          0
         ],
         "destination": [
          "w23",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w23",
          0
         ],
         "destination": [
          "w24",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w24",
          0
         ],
         "destination": [
          "t25",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t25",
          1
         ],
         "destination": [
          "m25_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m25_0",
          0
         ],
         "destination": [
          "s25_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t25",
          0
         ],
         "destination": [
          "w25",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w25",
          0
         ],
         "destination": [
          "w26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w26",
          0
         ],
         "destination": [
          "t27",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t27",
          1
         ],
         "destination": [
          "m27_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m27_0",
          0
         ],
         "destination": [
          "s27_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t27",
          0
         ],
         "destination": [
          "w27",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w27",
          0
         ],
         "destination": [
          "w28",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w28",
          0
         ],
         "destination": [
          "t29",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t29",
          1
         ],
         "destination": [
          "m29_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m29_0",
          0
         ],
         "destination": [
          "s29_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t29",
          0
         ],
         "destination": [
          "w29",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w29",
          0
         ],
         "destination": [
          "w30",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w30",
          0
         ],
         "destination": [
          "t31",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t31",
          1
         ],
         "destination": [
          "m31_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m31_0",
          0
         ],
         "destination": [
          "s31_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t31",
          0
         ],
         "destination": [
          "w31",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w31",
          0
         ],
         "destination": [
          "w32",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w32",
          0
         ],
         "destination": [
          "t33",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t33",
          1
         ],
         "destination": [
          "m33_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m33_0",
          0
         ],
         "destination": [
          "s33_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t33",
          0
         ],
         "destination": [
          "w33",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w33",
          0
         ],
         "destination": [
          "w34",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w34",
          0
         ],
         "destination": [
          "t35",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t35",
          1
         ],
         "destination": [
          "m35_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m35_0",
          0
         ],
         "destination": [
          "s35_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t35",
          0
         ],
         "destination": [
          "w35",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w35",
          0
         ],
         "destination": [
          "w36",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w36",
          0
         ],
         "destination": [
          "w37",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w37",
          0
         ],
         "destination": [
          "w38",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w38",
          0
         ],
         "destination": [
          "t39",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t39",
          1
         ],
         "destination": [
          "m39_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m39_0",
          0
         ],
         "destination": [
          "s39_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t39",
          0
         ],
         "destination": [
          "w39",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w39",
          0
         ],
         "destination": [
          "w40",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w40",
          0
         ],
         "destination": [
          "t41",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t41",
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
          "t41",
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
     "id": "step0_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      193.2,
      152.0,
      230.0,
      35
     ],
     "text": "test.assert Jamoma/Modular/keyscreen%/controls/bypass",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "step1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      30.0,
      211.0,
      48.0,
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
       858.0,
       1770.0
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
          540.0,
          1550.0,
          56.8,
          22.0
         ],
         "text": "r pxok"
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
          540.0,
          1590.0,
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
          620.4,
          1510.0,
          207.6,
          22.0
         ],
         "text": "r keyscreen%_controls_mute_begin"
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
          620.4,
          1550.0,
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
          540.0,
          1630.0,
          45.2,
          22.0
         ],
         "text": "== 1"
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
          1710.0,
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
          540.0,
          1710.0,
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
          30.0,
          70.0,
          62.6,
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
          292.4,
          110.0,
          207.6,
          22.0
         ],
         "text": "s keyscreen%_controls_mute_begin"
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
          150.0,
          150.0,
          126.4,
          22.0
         ],
         "text": "s set_video_bypass"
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
          150.0,
          110.0,
          40.0,
          22.0
         ],
         "text": "0"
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
          30.0,
          230.0,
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
          30.0,
          270.0,
          51.0,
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
          150.0,
          350.0,
          80.0,
          22.0
         ],
         "text": "s to_input"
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
          150.0,
          310.0,
          40.0,
          22.0
         ],
         "text": "1"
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
          30.0,
          390.0,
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
          30.0,
          430.0,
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
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          470.0,
          51.0,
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
          150.0,
          550.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m4_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          510.0,
          51.0,
          22.0
         ],
         "text": "clear"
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
          30.0,
          590.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w5",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          630.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t6",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          670.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s6_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          750.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m6_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          710.0,
          114.8,
          22.0
         ],
         "text": "solid 200 110 90"
        }
       },
       {
        "box": {
         "id": "w6",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          790.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w7",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          830.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          870.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s8_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          950.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m8_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          910.0,
          51.0,
          22.0
         ],
         "text": "clear"
        }
       },
       {
        "box": {
         "id": "w8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          990.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w9",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1030.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t10",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          1070.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s10_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          1150.0,
          114.8,
          22.0
         ],
         "text": "s set_video_mute"
        }
       },
       {
        "box": {
         "id": "m10_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          1110.0,
          40.0,
          22.0
         ],
         "text": "1"
        }
       },
       {
        "box": {
         "id": "w10",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1190.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w11",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1230.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w12",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1270.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w13",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1310.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t14",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          1350.0,
          51.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "id": "s14_0",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          150.0,
          1430.0,
          45.2,
          22.0
         ],
         "text": "s px"
        }
       },
       {
        "box": {
         "id": "m14_0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          150.0,
          1390.0,
          114.8,
          22.0
         ],
         "text": "expect 8 8 0 0 0"
        }
       },
       {
        "box": {
         "id": "w14",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1470.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "w15",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          1510.0,
          68.4,
          22.0
         ],
         "text": "deferlow"
        }
       },
       {
        "box": {
         "id": "t16",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          1550.0,
          51.0,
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
          1
         ],
         "destination": [
          "m4_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m4_0",
          0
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
          "w5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w5",
          0
         ],
         "destination": [
          "t6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t6",
          1
         ],
         "destination": [
          "m6_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m6_0",
          0
         ],
         "destination": [
          "s6_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t6",
          0
         ],
         "destination": [
          "w6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w6",
          0
         ],
         "destination": [
          "w7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w7",
          0
         ],
         "destination": [
          "t8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t8",
          1
         ],
         "destination": [
          "m8_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m8_0",
          0
         ],
         "destination": [
          "s8_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t8",
          0
         ],
         "destination": [
          "w8",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w8",
          0
         ],
         "destination": [
          "w9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w9",
          0
         ],
         "destination": [
          "t10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t10",
          1
         ],
         "destination": [
          "m10_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m10_0",
          0
         ],
         "destination": [
          "s10_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t10",
          0
         ],
         "destination": [
          "w10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w10",
          0
         ],
         "destination": [
          "w11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w11",
          0
         ],
         "destination": [
          "w12",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w12",
          0
         ],
         "destination": [
          "w13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w13",
          0
         ],
         "destination": [
          "t14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t14",
          1
         ],
         "destination": [
          "m14_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m14_0",
          0
         ],
         "destination": [
          "s14_0",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t14",
          0
         ],
         "destination": [
          "w14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w14",
          0
         ],
         "destination": [
          "w15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "w15",
          0
         ],
         "destination": [
          "t16",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "t16",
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
          "t16",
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
     "id": "step1_a0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      193.2,
      299.0,
      230.0,
      35
     ],
     "text": "test.assert Jamoma/Modular/keyscreen%/controls/mute",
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
      358.0,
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
      193.2,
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
      193.2,
      255.0,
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
      "mod_r0",
      0
     ],
     "destination": [
      "mod",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "px_r0",
      0
     ],
     "destination": [
      "px",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "px",
      0
     ],
     "destination": [
      "px_s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "px",
      1
     ],
     "destination": [
      "px_s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rin",
      0
     ],
     "destination": [
      "which",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rsrc",
      0
     ],
     "destination": [
      "which",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "which",
      0
     ],
     "destination": [
      "up0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "up0",
      0
     ],
     "destination": [
      "mod",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "which",
      1
     ],
     "destination": [
      "up1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "up1",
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
      "which",
      2
     ],
     "destination": [
      "up2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "up2",
      0
     ],
     "destination": [
      "mod",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "mod",
      0
     ],
     "destination": [
      "rb0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rb0",
      0
     ],
     "destination": [
      "g0",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "g0",
      0
     ],
     "destination": [
      "px",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "open",
      0
     ],
     "destination": [
      "g0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r_mode",
      0
     ],
     "destination": [
      "send_mode",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc_mode",
      0
     ],
     "destination": [
      "s_mode",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r_key",
      0
     ],
     "destination": [
      "send_key",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc_key",
      0
     ],
     "destination": [
      "s_key",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r_mask",
      0
     ],
     "destination": [
      "send_mask",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc_mask",
      0
     ],
     "destination": [
      "s_mask",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r_target",
      0
     ],
     "destination": [
      "send_target",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc_target",
      0
     ],
     "destination": [
      "s_target",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r_key_red",
      0
     ],
     "destination": [
      "send_key_red",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc_key_red",
      0
     ],
     "destination": [
      "s_key_red",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r_key_green",
      0
     ],
     "destination": [
      "send_key_green",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc_key_green",
      0
     ],
     "destination": [
      "s_key_green",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r_key_blue",
      0
     ],
     "destination": [
      "send_key_blue",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc_key_blue",
      0
     ],
     "destination": [
      "s_key_blue",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r_tolerance",
      0
     ],
     "destination": [
      "send_tolerance",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc_tolerance",
      0
     ],
     "destination": [
      "s_tolerance",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r_video_mute",
      0
     ],
     "destination": [
      "send_video_mute",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc_video_mute",
      0
     ],
     "destination": [
      "s_video_mute",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r_video_bypass",
      0
     ],
     "destination": [
      "send_video_bypass",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc_video_bypass",
      0
     ],
     "destination": [
      "s_video_bypass",
      0
     ]
    }
   },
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
      "tg_step1_a0",
      0
     ],
     "destination": [
      "step1_a0",
      0
     ]
    }
   }
  ]
 }
}