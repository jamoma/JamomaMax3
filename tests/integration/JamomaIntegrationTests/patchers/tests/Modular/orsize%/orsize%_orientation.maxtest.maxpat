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
						30.0,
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
						20.0,
						94.0,
						564.6,
						22.0
					],
					"text": "p unchanged_by_default",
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
							931.2,
							800.0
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
										490.4,
										2190.0,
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
										425.4,
										2230.0,
										84.0,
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
										570.8,
										2150.0,
										300.4,
										22.0
									],
									"text": "r orsize%_orientation_unchanged_by_default_begin"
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
										570.8,
										2190.0,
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
										425.4,
										2270.0,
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
										2350.0,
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
										425.4,
										2350.0,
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
										118.0,
										110.0,
										300.4,
										22.0
									],
									"text": "s orsize%_orientation_unchanged_by_default_begin"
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
										106.4,
										270.0,
										109.0,
										22.0
									],
									"text": "s set_boundmode"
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
										106.4,
										230.0,
										45.2,
										22.0
									],
									"text": "fold"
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
										106.4,
										470.0,
										85.8,
										22.0
									],
									"text": "s set_angle"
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
										106.4,
										430.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										670.0,
										91.6,
										22.0
									],
									"text": "s set_mirror"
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
										106.4,
										630.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										870.0,
										97.4,
										22.0
									],
									"text": "s set_rotate1"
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
										106.4,
										830.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										1070.0,
										97.4,
										22.0
									],
									"text": "s set_rotate2"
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
										106.4,
										1030.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										1270.0,
										91.6,
										22.0
									],
									"text": "s set_offset"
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
										106.4,
										1230.0,
										40.0,
										22.0
									],
									"text": "0 0"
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
										95.4,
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
										106.4,
										1470.0,
										80.0,
										22.0
									],
									"text": "s set_zoom"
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
										106.4,
										1430.0,
										40.0,
										22.0
									],
									"text": "1 1"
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
										95.4,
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
										106.4,
										1670.0,
										45.2,
										22.0
									],
									"text": "s px"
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
										106.4,
										1630.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										95.4,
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
										106.4,
										1870.0,
										45.2,
										22.0
									],
									"text": "s px"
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
										106.4,
										1830.0,
										149.6,
										22.0
									],
									"text": "halves 255 0 0 0 0 255"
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
										95.4,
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
										106.4,
										2070.0,
										45.2,
										22.0
									],
									"text": "s px"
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
										106.4,
										2030.0,
										126.4,
										22.0
									],
									"text": "expect 2 8 255 0 0"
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
										57.0,
										22.0
									],
									"text": "t b b"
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
										2400.0,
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
										"h0_0",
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
						565.6,
						164.0,
						361.4,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/unchanged_by_default",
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
						20.0,
						214.0,
						605.2,
						22.0
					],
					"text": "p unchanged_on_the_right",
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
							924.4,
							650.0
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
										502.0,
										430.0,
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
										437.0,
										470.0,
										84.0,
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
										582.4,
										390.0,
										312.0,
										22.0
									],
									"text": "r orsize%_orientation_unchanged_on_the_right_begin"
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
										582.4,
										430.0,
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
										437.0,
										510.0,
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
										590.0,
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
										437.0,
										590.0,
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
										95.4,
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
										106.4,
										110.0,
										312.0,
										22.0
									],
									"text": "s orsize%_orientation_unchanged_on_the_right_begin"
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
										150.0,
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
										190.0,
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
										230.0,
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
										106.4,
										310.0,
										45.2,
										22.0
									],
									"text": "s px"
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
										106.4,
										270.0,
										132.2,
										22.0
									],
									"text": "expect 13 8 0 0 255"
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
									"id": "w3",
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
										430.0,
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
										"h0_0",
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
						606.2,
						284.0,
						374.2,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/unchanged_on_the_right",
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
						20.0,
						334.0,
						640.0,
						22.0
					],
					"text": "p mirror_gives_blue_left",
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
							1079.4,
							800.0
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
										627.0,
										2070.0,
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
										562.0,
										2110.0,
										84.0,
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
										707.4,
										2030.0,
										312.0,
										22.0
									],
									"text": "r orsize%_orientation_mirror_gives_blue_left_begin"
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
										707.4,
										2070.0,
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
										562.0,
										2150.0,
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
										2230.0,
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
										562.0,
										2230.0,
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
										275.0,
										110.0,
										312.0,
										22.0
									],
									"text": "s orsize%_orientation_mirror_gives_blue_left_begin"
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
										51.8,
										150.0,
										109.0,
										22.0
									],
									"text": "s set_boundmode"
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
										51.8,
										110.0,
										45.2,
										22.0
									],
									"text": "fold"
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
										106.4,
										350.0,
										85.8,
										22.0
									],
									"text": "s set_angle"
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
										106.4,
										310.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										550.0,
										91.6,
										22.0
									],
									"text": "s set_mirror"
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
										106.4,
										510.0,
										40.0,
										22.0
									],
									"text": "1"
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
										95.4,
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
										106.4,
										750.0,
										97.4,
										22.0
									],
									"text": "s set_rotate1"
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
										106.4,
										710.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										950.0,
										97.4,
										22.0
									],
									"text": "s set_rotate2"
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
										106.4,
										910.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										1150.0,
										91.6,
										22.0
									],
									"text": "s set_offset"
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
										106.4,
										1110.0,
										40.0,
										22.0
									],
									"text": "0 0"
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
									"id": "t12",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1270.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s12_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1350.0,
										80.0,
										22.0
									],
									"text": "s set_zoom"
								}
							},
							{
								"box": {
									"id": "m12_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1310.0,
										40.0,
										22.0
									],
									"text": "1 1"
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
										1390.0,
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
										1430.0,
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
										1470.0,
										95.4,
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
										106.4,
										1550.0,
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
										106.4,
										1510.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										1590.0,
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
										1630.0,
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
										1670.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s16_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1750.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m16_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1710.0,
										149.6,
										22.0
									],
									"text": "halves 255 0 0 0 0 255"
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
										1790.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										1830.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t18",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1870.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s18_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1950.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m18_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1910.0,
										126.4,
										22.0
									],
									"text": "expect 2 8 0 0 255"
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
										1990.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										2030.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t20",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										2070.0,
										57.0,
										22.0
									],
									"text": "t b b"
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
										2280.0,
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
										"t12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
										1
									],
									"destination": [
										"m12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m12_0",
										0
									],
									"destination": [
										"s12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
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
										"m16_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m16_0",
										0
									],
									"destination": [
										"s16_0",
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
										"t18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
										1
									],
									"destination": [
										"m18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m18_0",
										0
									],
									"destination": [
										"s18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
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
										"t20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t20",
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
										"t20",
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
						641.0,
						404.0,
						365.2,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/mirror_gives_blue_left",
					"linecount": 2
				}
			},
			{
				"box": {
					"id": "step3",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						454.0,
						613.0,
						22.0
					],
					"text": "p angle_180_gives_blue_left",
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
							1114.2,
							800.0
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
										644.4,
										2070.0,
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
										579.4,
										2110.0,
										84.0,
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
										724.8,
										2030.0,
										329.4,
										22.0
									],
									"text": "r orsize%_orientation_angle_180_gives_blue_left_begin"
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
										724.8,
										2070.0,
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
										579.4,
										2150.0,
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
										2230.0,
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
										579.4,
										2230.0,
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
										275.0,
										110.0,
										329.4,
										22.0
									],
									"text": "s orsize%_orientation_angle_180_gives_blue_left_begin"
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
										51.8,
										150.0,
										109.0,
										22.0
									],
									"text": "s set_boundmode"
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
										51.8,
										110.0,
										45.2,
										22.0
									],
									"text": "fold"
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
										106.4,
										350.0,
										85.8,
										22.0
									],
									"text": "s set_angle"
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
										106.4,
										310.0,
										40.0,
										22.0
									],
									"text": "180"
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
										95.4,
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
										106.4,
										550.0,
										91.6,
										22.0
									],
									"text": "s set_mirror"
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
										106.4,
										510.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										750.0,
										97.4,
										22.0
									],
									"text": "s set_rotate1"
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
										106.4,
										710.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										950.0,
										97.4,
										22.0
									],
									"text": "s set_rotate2"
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
										106.4,
										910.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										1150.0,
										91.6,
										22.0
									],
									"text": "s set_offset"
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
										106.4,
										1110.0,
										40.0,
										22.0
									],
									"text": "0 0"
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
									"id": "t12",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1270.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s12_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1350.0,
										80.0,
										22.0
									],
									"text": "s set_zoom"
								}
							},
							{
								"box": {
									"id": "m12_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1310.0,
										40.0,
										22.0
									],
									"text": "1 1"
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
										1390.0,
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
										1430.0,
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
										1470.0,
										95.4,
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
										106.4,
										1550.0,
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
										106.4,
										1510.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										1590.0,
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
										1630.0,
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
										1670.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s16_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1750.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m16_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1710.0,
										149.6,
										22.0
									],
									"text": "halves 255 0 0 0 0 255"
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
										1790.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										1830.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t18",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1870.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s18_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1950.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m18_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1910.0,
										126.4,
										22.0
									],
									"text": "expect 2 8 0 0 255"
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
										1990.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										2030.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t20",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										2070.0,
										57.0,
										22.0
									],
									"text": "t b b"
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
										2280.0,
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
										"t12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
										1
									],
									"destination": [
										"m12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m12_0",
										0
									],
									"destination": [
										"s12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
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
										"m16_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m16_0",
										0
									],
									"destination": [
										"s16_0",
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
										"t18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
										1
									],
									"destination": [
										"m18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m18_0",
										0
									],
									"destination": [
										"s18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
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
										"t20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t20",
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
										"t20",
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
					"id": "step3_a0",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						614.0,
						524.0,
						389.2,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/angle_180_gives_blue_left",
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
						20.0,
						574.0,
						634.2,
						22.0
					],
					"text": "p angle_90_turns_counter_clockwise",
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
							1195.4,
							800.0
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
										685.0,
										2070.0,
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
										620.0,
										2110.0,
										84.0,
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
										765.4,
										2030.0,
										370.0,
										22.0
									],
									"text": "r orsize%_orientation_angle_90_turns_counter_clockwise_begin"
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
										765.4,
										2070.0,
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
										620.0,
										2150.0,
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
										2230.0,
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
										620.0,
										2230.0,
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
										275.0,
										110.0,
										370.0,
										22.0
									],
									"text": "s orsize%_orientation_angle_90_turns_counter_clockwise_begin"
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
										51.8,
										150.0,
										109.0,
										22.0
									],
									"text": "s set_boundmode"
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
										51.8,
										110.0,
										45.2,
										22.0
									],
									"text": "fold"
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
										106.4,
										350.0,
										85.8,
										22.0
									],
									"text": "s set_angle"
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
										106.4,
										310.0,
										40.0,
										22.0
									],
									"text": "90"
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
										95.4,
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
										106.4,
										550.0,
										91.6,
										22.0
									],
									"text": "s set_mirror"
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
										106.4,
										510.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										750.0,
										97.4,
										22.0
									],
									"text": "s set_rotate1"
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
										106.4,
										710.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										950.0,
										97.4,
										22.0
									],
									"text": "s set_rotate2"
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
										106.4,
										910.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										1150.0,
										91.6,
										22.0
									],
									"text": "s set_offset"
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
										106.4,
										1110.0,
										40.0,
										22.0
									],
									"text": "0 0"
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
									"id": "t12",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1270.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s12_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1350.0,
										80.0,
										22.0
									],
									"text": "s set_zoom"
								}
							},
							{
								"box": {
									"id": "m12_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1310.0,
										40.0,
										22.0
									],
									"text": "1 1"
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
										1390.0,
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
										1430.0,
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
										1470.0,
										95.4,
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
										106.4,
										1550.0,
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
										106.4,
										1510.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										1590.0,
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
										1630.0,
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
										1670.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s16_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1750.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m16_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1710.0,
										155.4,
										22.0
									],
									"text": "stacked 255 0 0 0 0 255"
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
										1790.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										1830.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t18",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1870.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s18_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1950.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m18_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1910.0,
										126.4,
										22.0
									],
									"text": "expect 2 8 255 0 0"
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
										1990.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										2030.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t20",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										2070.0,
										57.0,
										22.0
									],
									"text": "t b b"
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
										2280.0,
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
										"t12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
										1
									],
									"destination": [
										"m12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m12_0",
										0
									],
									"destination": [
										"s12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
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
										"m16_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m16_0",
										0
									],
									"destination": [
										"s16_0",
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
										"t18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
										1
									],
									"destination": [
										"m18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m18_0",
										0
									],
									"destination": [
										"s18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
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
										"t20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t20",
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
										"t20",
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
						635.2,
						644.0,
						437.6,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/angle_90_turns_counter_clockwise",
					"linecount": 2
				}
			},
			{
				"box": {
					"id": "step5",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						694.0,
						607.2,
						22.0
					],
					"text": "p angle_90_turns_counter_clockwise_right",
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
							1110.0,
							650.0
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
										594.8,
										430.0,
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
										529.8,
										470.0,
										84.0,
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
										675.2,
										390.0,
										404.8,
										22.0
									],
									"text": "r orsize%_orientation_angle_90_turns_counter_clockwise_right_begin"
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
										675.2,
										430.0,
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
										529.8,
										510.0,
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
										590.0,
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
										529.8,
										590.0,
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
										95.4,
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
										106.4,
										110.0,
										404.8,
										22.0
									],
									"text": "s orsize%_orientation_angle_90_turns_counter_clockwise_right_begin"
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
										150.0,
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
										190.0,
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
										230.0,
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
										106.4,
										310.0,
										45.2,
										22.0
									],
									"text": "s px"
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
										106.4,
										270.0,
										132.2,
										22.0
									],
									"text": "expect 13 8 0 0 255"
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
									"id": "w3",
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
										430.0,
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
										"h0_0",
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
						608.2,
						764.0,
						472.0,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/angle_90_turns_counter_clockwise_right",
					"linecount": 2
				}
			},
			{
				"box": {
					"id": "step6",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						814.0,
						582.0,
						22.0
					],
					"text": "p flip_vertical",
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
							975.0,
							800.0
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
										574.8,
										2070.0,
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
										509.8,
										2110.0,
										84.0,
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
										655.2,
										2030.0,
										259.8,
										22.0
									],
									"text": "r orsize%_orientation_flip_vertical_begin"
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
										655.2,
										2070.0,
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
										509.8,
										2150.0,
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
										2230.0,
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
										509.8,
										2230.0,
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
										275.0,
										110.0,
										259.8,
										22.0
									],
									"text": "s orsize%_orientation_flip_vertical_begin"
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
										51.8,
										150.0,
										109.0,
										22.0
									],
									"text": "s set_boundmode"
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
										51.8,
										110.0,
										45.2,
										22.0
									],
									"text": "fold"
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
										106.4,
										350.0,
										85.8,
										22.0
									],
									"text": "s set_angle"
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
										106.4,
										310.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										550.0,
										91.6,
										22.0
									],
									"text": "s set_mirror"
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
										106.4,
										510.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										750.0,
										97.4,
										22.0
									],
									"text": "s set_rotate1"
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
										106.4,
										710.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										950.0,
										97.4,
										22.0
									],
									"text": "s set_rotate2"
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
										106.4,
										910.0,
										40.0,
										22.0
									],
									"text": "1"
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
										95.4,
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
										106.4,
										1150.0,
										91.6,
										22.0
									],
									"text": "s set_offset"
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
										106.4,
										1110.0,
										40.0,
										22.0
									],
									"text": "0 0"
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
									"id": "t12",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1270.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s12_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1350.0,
										80.0,
										22.0
									],
									"text": "s set_zoom"
								}
							},
							{
								"box": {
									"id": "m12_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1310.0,
										40.0,
										22.0
									],
									"text": "1 1"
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
										1390.0,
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
										1430.0,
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
										1470.0,
										95.4,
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
										106.4,
										1550.0,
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
										106.4,
										1510.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										1590.0,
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
										1630.0,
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
										1670.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s16_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1750.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m16_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1710.0,
										155.4,
										22.0
									],
									"text": "stacked 255 0 0 0 0 255"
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
										1790.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										1830.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t18",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1870.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s18_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1950.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m18_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1910.0,
										126.4,
										22.0
									],
									"text": "expect 8 2 0 0 255"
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
										1990.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										2030.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t20",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										2070.0,
										57.0,
										22.0
									],
									"text": "t b b"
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
										2280.0,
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
										"t12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
										1
									],
									"destination": [
										"m12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m12_0",
										0
									],
									"destination": [
										"s12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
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
										"m16_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m16_0",
										0
									],
									"destination": [
										"s16_0",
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
										"t18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
										1
									],
									"destination": [
										"m18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m18_0",
										0
									],
									"destination": [
										"s18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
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
										"t20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t20",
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
										"t20",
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
					"id": "step6_a0",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						583.0,
						884.0,
						303.2,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/flip_vertical",
					"linecount": 2
				}
			},
			{
				"box": {
					"id": "step7",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						934.0,
						599.4,
						22.0
					],
					"text": "p flip_horizontal_leaves_stacked_halves",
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
										714.0,
										2070.0,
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
										649.0,
										2110.0,
										84.0,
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
										794.4,
										2030.0,
										399.0,
										22.0
									],
									"text": "r orsize%_orientation_flip_horizontal_leaves_stacked_halves_begin"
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
										794.4,
										2070.0,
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
										649.0,
										2150.0,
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
										2230.0,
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
										649.0,
										2230.0,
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
										275.0,
										110.0,
										399.0,
										22.0
									],
									"text": "s orsize%_orientation_flip_horizontal_leaves_stacked_halves_begin"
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
										51.8,
										150.0,
										109.0,
										22.0
									],
									"text": "s set_boundmode"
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
										51.8,
										110.0,
										45.2,
										22.0
									],
									"text": "fold"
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
										106.4,
										350.0,
										85.8,
										22.0
									],
									"text": "s set_angle"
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
										106.4,
										310.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										550.0,
										91.6,
										22.0
									],
									"text": "s set_mirror"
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
										106.4,
										510.0,
										40.0,
										22.0
									],
									"text": "1"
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
										95.4,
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
										106.4,
										750.0,
										97.4,
										22.0
									],
									"text": "s set_rotate1"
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
										106.4,
										710.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										950.0,
										97.4,
										22.0
									],
									"text": "s set_rotate2"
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
										106.4,
										910.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										1150.0,
										91.6,
										22.0
									],
									"text": "s set_offset"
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
										106.4,
										1110.0,
										40.0,
										22.0
									],
									"text": "0 0"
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
									"id": "t12",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1270.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s12_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1350.0,
										80.0,
										22.0
									],
									"text": "s set_zoom"
								}
							},
							{
								"box": {
									"id": "m12_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1310.0,
										40.0,
										22.0
									],
									"text": "1 1"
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
										1390.0,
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
										1430.0,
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
										1470.0,
										95.4,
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
										106.4,
										1550.0,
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
										106.4,
										1510.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										1590.0,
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
										1630.0,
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
										1670.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s16_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1750.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m16_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1710.0,
										155.4,
										22.0
									],
									"text": "stacked 255 0 0 0 0 255"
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
										1790.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										1830.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t18",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1870.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s18_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1950.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m18_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1910.0,
										126.4,
										22.0
									],
									"text": "expect 8 2 255 0 0"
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
										1990.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										2030.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t20",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										2070.0,
										57.0,
										22.0
									],
									"text": "t b b"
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
										2280.0,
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
										"t12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
										1
									],
									"destination": [
										"m12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m12_0",
										0
									],
									"destination": [
										"s12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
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
										"m16_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m16_0",
										0
									],
									"destination": [
										"s16_0",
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
										"t18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
										1
									],
									"destination": [
										"m18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m18_0",
										0
									],
									"destination": [
										"s18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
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
										"t20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t20",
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
										"t20",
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
					"id": "step7_a0",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						600.4,
						1004.0,
						458.8,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/flip_horizontal_leaves_stacked_halves",
					"linecount": 2
				}
			},
			{
				"box": {
					"id": "step8",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						1054.0,
						572.4,
						22.0
					],
					"text": "p rotate1_swaps_the_axes",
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
							1079.4,
							800.0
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
										627.0,
										2070.0,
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
										562.0,
										2110.0,
										84.0,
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
										707.4,
										2030.0,
										312.0,
										22.0
									],
									"text": "r orsize%_orientation_rotate1_swaps_the_axes_begin"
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
										707.4,
										2070.0,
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
										562.0,
										2150.0,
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
										2230.0,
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
										562.0,
										2230.0,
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
										275.0,
										110.0,
										312.0,
										22.0
									],
									"text": "s orsize%_orientation_rotate1_swaps_the_axes_begin"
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
										51.8,
										150.0,
										109.0,
										22.0
									],
									"text": "s set_boundmode"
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
										51.8,
										110.0,
										45.2,
										22.0
									],
									"text": "fold"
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
										106.4,
										350.0,
										85.8,
										22.0
									],
									"text": "s set_angle"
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
										106.4,
										310.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										550.0,
										91.6,
										22.0
									],
									"text": "s set_mirror"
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
										106.4,
										510.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										750.0,
										97.4,
										22.0
									],
									"text": "s set_rotate1"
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
										106.4,
										710.0,
										40.0,
										22.0
									],
									"text": "1"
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
										95.4,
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
										106.4,
										950.0,
										97.4,
										22.0
									],
									"text": "s set_rotate2"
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
										106.4,
										910.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										1150.0,
										91.6,
										22.0
									],
									"text": "s set_offset"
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
										106.4,
										1110.0,
										40.0,
										22.0
									],
									"text": "0 0"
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
									"id": "t12",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1270.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s12_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1350.0,
										80.0,
										22.0
									],
									"text": "s set_zoom"
								}
							},
							{
								"box": {
									"id": "m12_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1310.0,
										40.0,
										22.0
									],
									"text": "1 1"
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
										1390.0,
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
										1430.0,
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
										1470.0,
										95.4,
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
										106.4,
										1550.0,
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
										106.4,
										1510.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										1590.0,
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
										1630.0,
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
										1670.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s16_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1750.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m16_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1710.0,
										149.6,
										22.0
									],
									"text": "halves 255 0 0 0 0 255"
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
										1790.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										1830.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t18",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1870.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s18_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1950.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m18_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1910.0,
										126.4,
										22.0
									],
									"text": "expect 8 2 255 0 0"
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
										1990.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										2030.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t20",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										2070.0,
										57.0,
										22.0
									],
									"text": "t b b"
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
										2280.0,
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
										"t12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
										1
									],
									"destination": [
										"m12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m12_0",
										0
									],
									"destination": [
										"s12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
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
										"m16_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m16_0",
										0
									],
									"destination": [
										"s16_0",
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
										"t18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
										1
									],
									"destination": [
										"m18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m18_0",
										0
									],
									"destination": [
										"s18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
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
										"t20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t20",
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
										"t20",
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
					"id": "step8_a0",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						573.4,
						1124.0,
						378.4,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/rotate1_swaps_the_axes",
					"linecount": 2
				}
			},
			{
				"box": {
					"id": "step9",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						1174.0,
						593.6,
						22.0
					],
					"text": "p rotate1_swaps_the_axes_below",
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
							994.0,
							650.0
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
										536.8,
										430.0,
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
										471.8,
										470.0,
										84.0,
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
										617.2,
										390.0,
										346.8,
										22.0
									],
									"text": "r orsize%_orientation_rotate1_swaps_the_axes_below_begin"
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
										617.2,
										430.0,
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
										471.8,
										510.0,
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
										590.0,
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
										471.8,
										590.0,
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
										95.4,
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
										106.4,
										110.0,
										346.8,
										22.0
									],
									"text": "s orsize%_orientation_rotate1_swaps_the_axes_below_begin"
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
										150.0,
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
										190.0,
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
										230.0,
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
										106.4,
										310.0,
										45.2,
										22.0
									],
									"text": "s px"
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
										106.4,
										270.0,
										132.2,
										22.0
									],
									"text": "expect 8 13 0 0 255"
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
									"id": "w3",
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
										430.0,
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
										"h0_0",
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
						594.6,
						1244.0,
						420.2,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/rotate1_swaps_the_axes_below",
					"linecount": 2
				}
			},
			{
				"box": {
					"id": "step10",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						1294.0,
						587.8,
						22.0
					],
					"text": "p zoom_out_shows_the_clear_border",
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
							1183.8,
							800.0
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
										679.2,
										2070.0,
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
										614.2,
										2110.0,
										84.0,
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
										759.6,
										2030.0,
										364.2,
										22.0
									],
									"text": "r orsize%_orientation_zoom_out_shows_the_clear_border_begin"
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
										759.6,
										2070.0,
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
										614.2,
										2150.0,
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
										2230.0,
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
										614.2,
										2230.0,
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
										275.0,
										110.0,
										364.2,
										22.0
									],
									"text": "s orsize%_orientation_zoom_out_shows_the_clear_border_begin"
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
										51.8,
										150.0,
										109.0,
										22.0
									],
									"text": "s set_boundmode"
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
										51.8,
										110.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										106.4,
										350.0,
										85.8,
										22.0
									],
									"text": "s set_angle"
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
										106.4,
										310.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										550.0,
										91.6,
										22.0
									],
									"text": "s set_mirror"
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
										106.4,
										510.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										750.0,
										97.4,
										22.0
									],
									"text": "s set_rotate1"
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
										106.4,
										710.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										950.0,
										97.4,
										22.0
									],
									"text": "s set_rotate2"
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
										106.4,
										910.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										1150.0,
										91.6,
										22.0
									],
									"text": "s set_offset"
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
										106.4,
										1110.0,
										40.0,
										22.0
									],
									"text": "0 0"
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
									"id": "t12",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1270.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s12_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1350.0,
										80.0,
										22.0
									],
									"text": "s set_zoom"
								}
							},
							{
								"box": {
									"id": "m12_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1310.0,
										62.6,
										22.0
									],
									"text": "0.5 0.5"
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
										1390.0,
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
										1430.0,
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
										1470.0,
										95.4,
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
										106.4,
										1550.0,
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
										106.4,
										1510.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										1590.0,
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
										1630.0,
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
										1670.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s16_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1750.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m16_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1710.0,
										149.6,
										22.0
									],
									"text": "halves 255 0 0 0 0 255"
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
										1790.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										1830.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t18",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1870.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s18_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1950.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m18_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1910.0,
										114.8,
										22.0
									],
									"text": "expect 2 8 0 0 0"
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
										1990.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										2030.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t20",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										2070.0,
										57.0,
										22.0
									],
									"text": "t b b"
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
										2280.0,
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
										"t12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
										1
									],
									"destination": [
										"m12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m12_0",
										0
									],
									"destination": [
										"s12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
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
										"m16_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m16_0",
										0
									],
									"destination": [
										"s16_0",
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
										"t18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
										1
									],
									"destination": [
										"m18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m18_0",
										0
									],
									"destination": [
										"s18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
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
										"t20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t20",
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
										"t20",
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
					"id": "step10_a0",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						588.8,
						1364.0,
						439.6,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/zoom_out_shows_the_clear_border",
					"linecount": 2
				}
			},
			{
				"box": {
					"id": "step11",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						1414.0,
						560.8,
						22.0
					],
					"text": "p zoom_out_keeps_the_middle",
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
							959.2,
							650.0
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
										519.4,
										430.0,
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
										454.4,
										470.0,
										84.0,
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
										599.8,
										390.0,
										329.4,
										22.0
									],
									"text": "r orsize%_orientation_zoom_out_keeps_the_middle_begin"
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
										599.8,
										430.0,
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
										454.4,
										510.0,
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
										590.0,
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
										454.4,
										590.0,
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
										95.4,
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
										106.4,
										110.0,
										329.4,
										22.0
									],
									"text": "s orsize%_orientation_zoom_out_keeps_the_middle_begin"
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
										150.0,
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
										190.0,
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
										230.0,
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
										106.4,
										310.0,
										45.2,
										22.0
									],
									"text": "s px"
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
										106.4,
										270.0,
										126.4,
										22.0
									],
									"text": "expect 6 8 255 0 0"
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
									"id": "w3",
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
										430.0,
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
										"h0_0",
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
						561.8,
						1484.0,
						401.6,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/zoom_out_keeps_the_middle",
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
						20.0,
						1534.0,
						533.8,
						22.0
					],
					"text": "p offset_x_moves_right_and_wraps",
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
							1172.2,
							800.0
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
										673.4,
										2070.0,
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
										608.4,
										2110.0,
										84.0,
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
										753.8,
										2030.0,
										358.4,
										22.0
									],
									"text": "r orsize%_orientation_offset_x_moves_right_and_wraps_begin"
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
										753.8,
										2070.0,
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
										608.4,
										2150.0,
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
										2230.0,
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
										608.4,
										2230.0,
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
										275.0,
										110.0,
										358.4,
										22.0
									],
									"text": "s orsize%_orientation_offset_x_moves_right_and_wraps_begin"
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
										51.8,
										150.0,
										109.0,
										22.0
									],
									"text": "s set_boundmode"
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
										51.8,
										110.0,
										45.2,
										22.0
									],
									"text": "wrap"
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
										106.4,
										350.0,
										85.8,
										22.0
									],
									"text": "s set_angle"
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
										106.4,
										310.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										550.0,
										91.6,
										22.0
									],
									"text": "s set_mirror"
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
										106.4,
										510.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										750.0,
										97.4,
										22.0
									],
									"text": "s set_rotate1"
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
										106.4,
										710.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										950.0,
										97.4,
										22.0
									],
									"text": "s set_rotate2"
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
										106.4,
										910.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										1150.0,
										91.6,
										22.0
									],
									"text": "s set_offset"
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
										106.4,
										1110.0,
										56.8,
										22.0
									],
									"text": "0.25 0"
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
									"id": "t12",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1270.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s12_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1350.0,
										80.0,
										22.0
									],
									"text": "s set_zoom"
								}
							},
							{
								"box": {
									"id": "m12_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1310.0,
										40.0,
										22.0
									],
									"text": "1 1"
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
										1390.0,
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
										1430.0,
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
										1470.0,
										95.4,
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
										106.4,
										1550.0,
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
										106.4,
										1510.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										1590.0,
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
										1630.0,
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
										1670.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s16_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1750.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m16_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1710.0,
										149.6,
										22.0
									],
									"text": "halves 255 0 0 0 0 255"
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
										1790.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										1830.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t18",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1870.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s18_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1950.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m18_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1910.0,
										126.4,
										22.0
									],
									"text": "expect 2 8 0 0 255"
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
										1990.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										2030.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t20",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										2070.0,
										57.0,
										22.0
									],
									"text": "t b b"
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
										2280.0,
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
										"t12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
										1
									],
									"destination": [
										"m12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m12_0",
										0
									],
									"destination": [
										"s12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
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
										"m16_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m16_0",
										0
									],
									"destination": [
										"s16_0",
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
										"t18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
										1
									],
									"destination": [
										"m18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m18_0",
										0
									],
									"destination": [
										"s18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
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
										"t20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t20",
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
										"t20",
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
						534.8,
						1604.0,
						431.0,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/offset_x_moves_right_and_wraps",
					"linecount": 2
				}
			},
			{
				"box": {
					"id": "step13",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						1654.0,
						506.8,
						22.0
					],
					"text": "p offset_y_moves_down_and_wraps",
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
							1160.6,
							800.0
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
										667.6,
										2070.0,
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
										602.6,
										2110.0,
										84.0,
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
										748.0,
										2030.0,
										352.6,
										22.0
									],
									"text": "r orsize%_orientation_offset_y_moves_down_and_wraps_begin"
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
										748.0,
										2070.0,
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
										602.6,
										2150.0,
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
										2230.0,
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
										602.6,
										2230.0,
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
										275.0,
										110.0,
										352.6,
										22.0
									],
									"text": "s orsize%_orientation_offset_y_moves_down_and_wraps_begin"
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
										51.8,
										150.0,
										109.0,
										22.0
									],
									"text": "s set_boundmode"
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
										51.8,
										110.0,
										45.2,
										22.0
									],
									"text": "wrap"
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
										106.4,
										350.0,
										85.8,
										22.0
									],
									"text": "s set_angle"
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
										106.4,
										310.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										550.0,
										91.6,
										22.0
									],
									"text": "s set_mirror"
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
										106.4,
										510.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										750.0,
										97.4,
										22.0
									],
									"text": "s set_rotate1"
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
										106.4,
										710.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										950.0,
										97.4,
										22.0
									],
									"text": "s set_rotate2"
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
										106.4,
										910.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										1150.0,
										91.6,
										22.0
									],
									"text": "s set_offset"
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
										106.4,
										1110.0,
										56.8,
										22.0
									],
									"text": "0 0.25"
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
									"id": "t12",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1270.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s12_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1350.0,
										80.0,
										22.0
									],
									"text": "s set_zoom"
								}
							},
							{
								"box": {
									"id": "m12_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1310.0,
										40.0,
										22.0
									],
									"text": "1 1"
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
										1390.0,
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
										1430.0,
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
										1470.0,
										95.4,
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
										106.4,
										1550.0,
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
										106.4,
										1510.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										1590.0,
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
										1630.0,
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
										1670.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s16_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1750.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m16_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1710.0,
										155.4,
										22.0
									],
									"text": "stacked 255 0 0 0 0 255"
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
										1790.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										1830.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t18",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1870.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s18_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1950.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m18_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1910.0,
										126.4,
										22.0
									],
									"text": "expect 8 2 0 0 255"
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
										1990.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										2030.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t20",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										2070.0,
										57.0,
										22.0
									],
									"text": "t b b"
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
										2280.0,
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
										"t12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
										1
									],
									"destination": [
										"m12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m12_0",
										0
									],
									"destination": [
										"s12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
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
										"m16_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m16_0",
										0
									],
									"destination": [
										"s16_0",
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
										"t18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
										1
									],
									"destination": [
										"m18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m18_0",
										0
									],
									"destination": [
										"s18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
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
										"t20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t20",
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
										"t20",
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
					"id": "step13_a0",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						507.8,
						1724.0,
						434.6,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/offset_y_moves_down_and_wraps",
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
						1774.0,
						500.8,
						22.0
					],
					"text": "p boundmode_clear",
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
							998.2,
							800.0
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
										586.4,
										2070.0,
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
										521.4,
										2110.0,
										84.0,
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
										666.8,
										2030.0,
										271.4,
										22.0
									],
									"text": "r orsize%_orientation_boundmode_clear_begin"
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
										666.8,
										2070.0,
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
										521.4,
										2150.0,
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
										2230.0,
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
										521.4,
										2230.0,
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
										275.0,
										110.0,
										271.4,
										22.0
									],
									"text": "s orsize%_orientation_boundmode_clear_begin"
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
										51.8,
										150.0,
										109.0,
										22.0
									],
									"text": "s set_boundmode"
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
										51.8,
										110.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										106.4,
										350.0,
										85.8,
										22.0
									],
									"text": "s set_angle"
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
										106.4,
										310.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										550.0,
										91.6,
										22.0
									],
									"text": "s set_mirror"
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
										106.4,
										510.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										750.0,
										97.4,
										22.0
									],
									"text": "s set_rotate1"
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
										106.4,
										710.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										950.0,
										97.4,
										22.0
									],
									"text": "s set_rotate2"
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
										106.4,
										910.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										1150.0,
										91.6,
										22.0
									],
									"text": "s set_offset"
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
										106.4,
										1110.0,
										62.6,
										22.0
									],
									"text": "-0.75 0"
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
									"id": "t12",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1270.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s12_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1350.0,
										80.0,
										22.0
									],
									"text": "s set_zoom"
								}
							},
							{
								"box": {
									"id": "m12_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1310.0,
										40.0,
										22.0
									],
									"text": "1 1"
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
										1390.0,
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
										1430.0,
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
										1470.0,
										95.4,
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
										106.4,
										1550.0,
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
										106.4,
										1510.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										1590.0,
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
										1630.0,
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
										1670.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s16_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1750.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m16_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1710.0,
										149.6,
										22.0
									],
									"text": "halves 255 0 0 0 0 255"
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
										1790.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										1830.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t18",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1870.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s18_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1950.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m18_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1910.0,
										120.6,
										22.0
									],
									"text": "expect 14 8 0 0 0"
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
										1990.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										2030.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t20",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										2070.0,
										57.0,
										22.0
									],
									"text": "t b b"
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
										2280.0,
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
										"t12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
										1
									],
									"destination": [
										"m12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m12_0",
										0
									],
									"destination": [
										"s12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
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
										"m16_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m16_0",
										0
									],
									"destination": [
										"s16_0",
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
										"t18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
										1
									],
									"destination": [
										"m18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m18_0",
										0
									],
									"destination": [
										"s18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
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
										"t20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t20",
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
										"t20",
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
					"id": "step14_a0",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						501.8,
						1844.0,
						332.2,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/boundmode_clear",
					"linecount": 2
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
						1894.0,
						645.8,
						22.0
					],
					"text": "p boundmode_wrap",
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
							986.6,
							800.0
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
										580.6,
										2070.0,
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
										515.6,
										2110.0,
										84.0,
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
										661.0,
										2030.0,
										265.6,
										22.0
									],
									"text": "r orsize%_orientation_boundmode_wrap_begin"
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
										661.0,
										2070.0,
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
										515.6,
										2150.0,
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
										2230.0,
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
										515.6,
										2230.0,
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
										275.0,
										110.0,
										265.6,
										22.0
									],
									"text": "s orsize%_orientation_boundmode_wrap_begin"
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
										51.8,
										150.0,
										109.0,
										22.0
									],
									"text": "s set_boundmode"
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
										51.8,
										110.0,
										45.2,
										22.0
									],
									"text": "wrap"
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
										106.4,
										350.0,
										85.8,
										22.0
									],
									"text": "s set_angle"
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
										106.4,
										310.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										550.0,
										91.6,
										22.0
									],
									"text": "s set_mirror"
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
										106.4,
										510.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										750.0,
										97.4,
										22.0
									],
									"text": "s set_rotate1"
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
										106.4,
										710.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										950.0,
										97.4,
										22.0
									],
									"text": "s set_rotate2"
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
										106.4,
										910.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										1150.0,
										91.6,
										22.0
									],
									"text": "s set_offset"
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
										106.4,
										1110.0,
										62.6,
										22.0
									],
									"text": "-0.75 0"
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
									"id": "t12",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1270.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s12_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1350.0,
										80.0,
										22.0
									],
									"text": "s set_zoom"
								}
							},
							{
								"box": {
									"id": "m12_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1310.0,
										40.0,
										22.0
									],
									"text": "1 1"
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
										1390.0,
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
										1430.0,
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
										1470.0,
										95.4,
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
										106.4,
										1550.0,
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
										106.4,
										1510.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										1590.0,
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
										1630.0,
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
										1670.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s16_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1750.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m16_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1710.0,
										149.6,
										22.0
									],
									"text": "halves 255 0 0 0 0 255"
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
										1790.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										1830.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t18",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1870.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s18_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1950.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m18_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1910.0,
										132.2,
										22.0
									],
									"text": "expect 14 8 0 0 255"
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
										1990.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										2030.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t20",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										2070.0,
										57.0,
										22.0
									],
									"text": "t b b"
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
										2280.0,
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
										"t12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
										1
									],
									"destination": [
										"m12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m12_0",
										0
									],
									"destination": [
										"s12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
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
										"m16_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m16_0",
										0
									],
									"destination": [
										"s16_0",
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
										"t18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
										1
									],
									"destination": [
										"m18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m18_0",
										0
									],
									"destination": [
										"s18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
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
										"t20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t20",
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
										"t20",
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
					"id": "step15_a0",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						646.8,
						1964.0,
						331.8,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/boundmode_wrap",
					"linecount": 2
				}
			},
			{
				"box": {
					"id": "step16",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						2014.0,
						618.8,
						22.0
					],
					"text": "p boundmode_clip",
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
							986.6,
							800.0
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
										580.6,
										2070.0,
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
										515.6,
										2110.0,
										84.0,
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
										661.0,
										2030.0,
										265.6,
										22.0
									],
									"text": "r orsize%_orientation_boundmode_clip_begin"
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
										661.0,
										2070.0,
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
										515.6,
										2150.0,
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
										2230.0,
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
										515.6,
										2230.0,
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
										275.0,
										110.0,
										265.6,
										22.0
									],
									"text": "s orsize%_orientation_boundmode_clip_begin"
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
										51.8,
										150.0,
										109.0,
										22.0
									],
									"text": "s set_boundmode"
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
										51.8,
										110.0,
										45.2,
										22.0
									],
									"text": "clip"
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
										106.4,
										350.0,
										85.8,
										22.0
									],
									"text": "s set_angle"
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
										106.4,
										310.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										550.0,
										91.6,
										22.0
									],
									"text": "s set_mirror"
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
										106.4,
										510.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										750.0,
										97.4,
										22.0
									],
									"text": "s set_rotate1"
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
										106.4,
										710.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										950.0,
										97.4,
										22.0
									],
									"text": "s set_rotate2"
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
										106.4,
										910.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										1150.0,
										91.6,
										22.0
									],
									"text": "s set_offset"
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
										106.4,
										1110.0,
										62.6,
										22.0
									],
									"text": "-0.75 0"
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
									"id": "t12",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1270.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s12_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1350.0,
										80.0,
										22.0
									],
									"text": "s set_zoom"
								}
							},
							{
								"box": {
									"id": "m12_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1310.0,
										40.0,
										22.0
									],
									"text": "1 1"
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
										1390.0,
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
										1430.0,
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
										1470.0,
										95.4,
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
										106.4,
										1550.0,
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
										106.4,
										1510.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										1590.0,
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
										1630.0,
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
										1670.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s16_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1750.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m16_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1710.0,
										149.6,
										22.0
									],
									"text": "halves 255 0 0 0 0 255"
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
										1790.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										1830.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t18",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1870.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s18_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1950.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m18_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1910.0,
										132.2,
										22.0
									],
									"text": "expect 14 8 0 0 255"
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
										1990.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										2030.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t20",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										2070.0,
										57.0,
										22.0
									],
									"text": "t b b"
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
										2280.0,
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
										"t12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
										1
									],
									"destination": [
										"m12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m12_0",
										0
									],
									"destination": [
										"s12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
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
										"m16_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m16_0",
										0
									],
									"destination": [
										"s16_0",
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
										"t18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
										1
									],
									"destination": [
										"m18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m18_0",
										0
									],
									"destination": [
										"s18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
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
										"t20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t20",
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
										"t20",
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
					"id": "step16_a0",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						619.8,
						2084.0,
						324.8,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/boundmode_clip",
					"linecount": 2
				}
			},
			{
				"box": {
					"id": "step17",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						2134.0,
						591.8,
						22.0
					],
					"text": "p boundmode_fold",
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
							986.6,
							800.0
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
										580.6,
										2070.0,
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
										515.6,
										2110.0,
										84.0,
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
										661.0,
										2030.0,
										265.6,
										22.0
									],
									"text": "r orsize%_orientation_boundmode_fold_begin"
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
										661.0,
										2070.0,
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
										515.6,
										2150.0,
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
										2230.0,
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
										515.6,
										2230.0,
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
										275.0,
										110.0,
										265.6,
										22.0
									],
									"text": "s orsize%_orientation_boundmode_fold_begin"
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
										51.8,
										150.0,
										109.0,
										22.0
									],
									"text": "s set_boundmode"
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
										51.8,
										110.0,
										45.2,
										22.0
									],
									"text": "fold"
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
										106.4,
										350.0,
										85.8,
										22.0
									],
									"text": "s set_angle"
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
										106.4,
										310.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										550.0,
										91.6,
										22.0
									],
									"text": "s set_mirror"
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
										106.4,
										510.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										750.0,
										97.4,
										22.0
									],
									"text": "s set_rotate1"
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
										106.4,
										710.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										950.0,
										97.4,
										22.0
									],
									"text": "s set_rotate2"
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
										106.4,
										910.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										1150.0,
										91.6,
										22.0
									],
									"text": "s set_offset"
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
										106.4,
										1110.0,
										62.6,
										22.0
									],
									"text": "-0.75 0"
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
									"id": "t12",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1270.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s12_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1350.0,
										80.0,
										22.0
									],
									"text": "s set_zoom"
								}
							},
							{
								"box": {
									"id": "m12_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1310.0,
										40.0,
										22.0
									],
									"text": "1 1"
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
										1390.0,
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
										1430.0,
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
										1470.0,
										95.4,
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
										106.4,
										1550.0,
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
										106.4,
										1510.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										1590.0,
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
										1630.0,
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
										1670.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s16_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1750.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m16_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1710.0,
										149.6,
										22.0
									],
									"text": "halves 255 0 0 0 0 255"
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
										1790.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										1830.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t18",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1870.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s18_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1950.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m18_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1910.0,
										132.2,
										22.0
									],
									"text": "expect 14 8 255 0 0"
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
										1990.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										2030.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t20",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										2070.0,
										57.0,
										22.0
									],
									"text": "t b b"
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
										2280.0,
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
										"t12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
										1
									],
									"destination": [
										"m12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m12_0",
										0
									],
									"destination": [
										"s12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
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
										"m16_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m16_0",
										0
									],
									"destination": [
										"s16_0",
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
										"t18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
										1
									],
									"destination": [
										"m18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m18_0",
										0
									],
									"destination": [
										"s18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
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
										"t20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t20",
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
										"t20",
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
					"id": "step17_a0",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						592.8,
						2204.0,
						325.6,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/boundmode_fold",
					"linecount": 2
				}
			},
			{
				"box": {
					"id": "step18",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						2254.0,
						564.8,
						22.0
					],
					"text": "p boundmode_ignore_keeps_the_last_picture",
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
										725.6,
										2670.0,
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
										660.6,
										2710.0,
										84.0,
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
										700.0,
										2630.0,
										410.6,
										22.0
									],
									"text": "r orsize%_orientation_boundmode_ignore_keeps_the_last_picture_begin"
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
										806.0,
										2670.0,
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
										660.6,
										2750.0,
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
										2830.0,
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
										660.6,
										2830.0,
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
										275.0,
										110.0,
										410.6,
										22.0
									],
									"text": "s orsize%_orientation_boundmode_ignore_keeps_the_last_picture_begin"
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
										51.8,
										150.0,
										109.0,
										22.0
									],
									"text": "s set_boundmode"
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
										51.8,
										110.0,
										56.8,
										22.0
									],
									"text": "ignore"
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
										106.4,
										350.0,
										85.8,
										22.0
									],
									"text": "s set_angle"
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
										106.4,
										310.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										550.0,
										91.6,
										22.0
									],
									"text": "s set_mirror"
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
										106.4,
										510.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										750.0,
										97.4,
										22.0
									],
									"text": "s set_rotate1"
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
										106.4,
										710.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										950.0,
										97.4,
										22.0
									],
									"text": "s set_rotate2"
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
										106.4,
										910.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										1150.0,
										91.6,
										22.0
									],
									"text": "s set_offset"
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
										106.4,
										1110.0,
										40.0,
										22.0
									],
									"text": "0 0"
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
									"id": "t12",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1270.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s12_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1350.0,
										80.0,
										22.0
									],
									"text": "s set_zoom"
								}
							},
							{
								"box": {
									"id": "m12_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1310.0,
										40.0,
										22.0
									],
									"text": "1 1"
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
										1390.0,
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
										1430.0,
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
										1470.0,
										95.4,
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
										106.4,
										1550.0,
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
										106.4,
										1510.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										1590.0,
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
										1630.0,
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
										1670.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s16_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1750.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m16_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1710.0,
										109.0,
										22.0
									],
									"text": "solid 30 210 60"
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
										1790.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										1830.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t18",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1870.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s18_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1950.0,
										91.6,
										22.0
									],
									"text": "s set_offset"
								}
							},
							{
								"box": {
									"id": "m18_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1910.0,
										62.6,
										22.0
									],
									"text": "-0.75 0"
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
										1990.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										2030.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t20",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										2070.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s20_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										2150.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m20_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										2110.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										2190.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										2230.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t22",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										2270.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s22_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										2350.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m22_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										2310.0,
										149.6,
										22.0
									],
									"text": "halves 255 0 0 0 0 255"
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
										2390.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										2430.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t24",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										2470.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s24_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										2550.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m24_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										2510.0,
										143.8,
										22.0
									],
									"text": "expect 14 8 30 210 60"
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
										2590.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										2630.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t26",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										2670.0,
										57.0,
										22.0
									],
									"text": "t b b"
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
										2880.0,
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
										"t12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
										1
									],
									"destination": [
										"m12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m12_0",
										0
									],
									"destination": [
										"s12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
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
										"m16_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m16_0",
										0
									],
									"destination": [
										"s16_0",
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
										"t18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
										1
									],
									"destination": [
										"m18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m18_0",
										0
									],
									"destination": [
										"s18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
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
										"t20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t20",
										1
									],
									"destination": [
										"m20_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m20_0",
										0
									],
									"destination": [
										"s20_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t20",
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
										"t22",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t22",
										1
									],
									"destination": [
										"m22_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m22_0",
										0
									],
									"destination": [
										"s22_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t22",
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
										"t24",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t24",
										1
									],
									"destination": [
										"m24_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m24_0",
										0
									],
									"destination": [
										"s24_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t24",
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
										"t26",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t26",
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
										"t26",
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
					"id": "step18_a0",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						565.8,
						2324.0,
						483.4,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/boundmode_ignore_keeps_the_last_picture",
					"linecount": 2
				}
			},
			{
				"box": {
					"id": "step19",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						2374.0,
						419.8,
						22.0
					],
					"text": "p gives_the_size",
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
							986.6,
							800.0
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
										580.6,
										2070.0,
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
										515.6,
										2110.0,
										84.0,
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
										661.0,
										2030.0,
										265.6,
										22.0
									],
									"text": "r orsize%_orientation_gives_the_size_begin"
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
										661.0,
										2070.0,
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
										515.6,
										2150.0,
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
										2230.0,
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
										515.6,
										2230.0,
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
										275.0,
										110.0,
										265.6,
										22.0
									],
									"text": "s orsize%_orientation_gives_the_size_begin"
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
										51.8,
										150.0,
										109.0,
										22.0
									],
									"text": "s set_boundmode"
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
										51.8,
										110.0,
										45.2,
										22.0
									],
									"text": "fold"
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
										106.4,
										350.0,
										85.8,
										22.0
									],
									"text": "s set_angle"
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
										106.4,
										310.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										550.0,
										91.6,
										22.0
									],
									"text": "s set_mirror"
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
										106.4,
										510.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										750.0,
										97.4,
										22.0
									],
									"text": "s set_rotate1"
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
										106.4,
										710.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										950.0,
										97.4,
										22.0
									],
									"text": "s set_rotate2"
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
										106.4,
										910.0,
										40.0,
										22.0
									],
									"text": "0"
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
										95.4,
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
										106.4,
										1150.0,
										91.6,
										22.0
									],
									"text": "s set_offset"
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
										106.4,
										1110.0,
										40.0,
										22.0
									],
									"text": "0 0"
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
									"id": "t12",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1270.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s12_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1350.0,
										80.0,
										22.0
									],
									"text": "s set_zoom"
								}
							},
							{
								"box": {
									"id": "m12_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1310.0,
										40.0,
										22.0
									],
									"text": "1 1"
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
										1390.0,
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
										1430.0,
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
										1470.0,
										95.4,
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
										106.4,
										1550.0,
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
										106.4,
										1510.0,
										51.0,
										22.0
									],
									"text": "clear"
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
										1590.0,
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
										1630.0,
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
										1670.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s16_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1750.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m16_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1710.0,
										149.6,
										22.0
									],
									"text": "halves 255 0 0 0 0 255"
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
										1790.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										1830.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t18",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										1870.0,
										95.4,
										22.0
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "s18_0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										106.4,
										1950.0,
										45.2,
										22.0
									],
									"text": "s px"
								}
							},
							{
								"box": {
									"id": "m18_0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										106.4,
										1910.0,
										80.0,
										22.0
									],
									"text": "size 16 16"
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
										1990.0,
										68.4,
										22.0
									],
									"text": "deferlow"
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
										2030.0,
										68.4,
										22.0
									],
									"text": "deferlow"
								}
							},
							{
								"box": {
									"id": "t20",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										30.0,
										2070.0,
										57.0,
										22.0
									],
									"text": "t b b"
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
										2280.0,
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
										"t12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
										1
									],
									"destination": [
										"m12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m12_0",
										0
									],
									"destination": [
										"s12_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t12",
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
										"m16_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m16_0",
										0
									],
									"destination": [
										"s16_0",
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
										"t18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
										1
									],
									"destination": [
										"m18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m18_0",
										0
									],
									"destination": [
										"s18_0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t18",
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
										"t20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t20",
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
										"t20",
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
					"id": "step19_a0",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						420.8,
						2444.0,
						321.0,
						35.5
					],
					"text": "test.assert Jamoma/Modular/orsize%/orientation/gives_the_size",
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
						20.0,
						2494.0,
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
						565.6,
						130.0,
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
						606.2,
						250.0,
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
						641.0,
						370.0,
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
						614.0,
						490.0,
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
						635.2,
						610.0,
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
						608.2,
						730.0,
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
						583.0,
						850.0,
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
						600.4,
						970.0,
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
						573.4,
						1090.0,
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
						594.6,
						1210.0,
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
						588.8,
						1330.0,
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
						561.8,
						1450.0,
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
						534.8,
						1570.0,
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
						507.8,
						1690.0,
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
						501.8,
						1810.0,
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
						646.8,
						1930.0,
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
						619.8,
						2050.0,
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
						592.8,
						2170.0,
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
						565.8,
						2290.0,
						24.0,
						24.0
					]
				}
			},
			{
				"box": {
					"id": "tg_step19_a0",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						420.8,
						2410.0,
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
						2560.0,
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
							1060.8,
							494.0
						],
						"boxes": [
							{
								"box": {
									"id": "send_boundmode",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										177.0,
										452.0,
										138.0,
										22.0
									],
									"text": "j.send /fx/boundmode"
								}
							},
							{
								"box": {
									"id": "up",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										182.0,
										64.0,
										80.0,
										22.0
									],
									"text": "jit.gl.pix"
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
										20.0,
										196.0,
										126.4,
										22.0
									],
									"text": "js video_pixels.js"
								}
							},
							{
								"box": {
									"id": "r_angle",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										272.0,
										302.0,
										85.8,
										22.0
									],
									"text": "r set_angle"
								}
							},
							{
								"box": {
									"id": "send_angle",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										272.0,
										346.0,
										114.8,
										22.0
									],
									"text": "j.send /fx/angle"
								}
							},
							{
								"box": {
									"id": "r_rotate1",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										573.4000000000001,
										302.0,
										97.4,
										22.0
									],
									"text": "r set_rotate1"
								}
							},
							{
								"box": {
									"id": "r_zoom",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20.0,
										408.0,
										80.0,
										22.0
									],
									"text": "r set_zoom"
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
										20.0,
										152.0,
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
										20.0,
										240.0,
										62.6,
										22.0
									],
									"text": "s pxsrc"
								}
							},
							{
								"box": {
									"id": "r_boundmode",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										177.0,
										408.0,
										109.0,
										22.0
									],
									"text": "r set_boundmode"
								}
							},
							{
								"box": {
									"id": "r_offset",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										914.2,
										302.0,
										91.6,
										22.0
									],
									"text": "r set_offset"
								}
							},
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
										20.0,
										302.0,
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
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										182.0,
										108.0,
										114.8,
										22.0
									],
									"text": "orsize%.model fx"
								}
							},
							{
								"box": {
									"id": "up_r0",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										182.0,
										20.0,
										62.6,
										22.0
									],
									"text": "r pxsrc"
								}
							},
							{
								"box": {
									"id": "send_rotate2",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										743.8,
										346.0,
										126.4,
										22.0
									],
									"text": "j.send /fx/rotate2"
								}
							},
							{
								"box": {
									"id": "rb",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										182.0,
										152.0,
										132.2,
										22.0
									],
									"text": "jit.matrix @adapt 1"
								}
							},
							{
								"box": {
									"id": "send_mirror",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										410.8,
										346.0,
										120.6,
										22.0
									],
									"text": "j.send /fx/mirror"
								}
							},
							{
								"box": {
									"id": "r_rotate2",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										743.8000000000001,
										302.0,
										97.4,
										22.0
									],
									"text": "r set_rotate2"
								}
							},
							{
								"box": {
									"id": "send_rotate1",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										573.4,
										346.0,
										126.4,
										22.0
									],
									"text": "j.send /fx/rotate1"
								}
							},
							{
								"box": {
									"id": "send_offset",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										914.2,
										346.0,
										120.6,
										22.0
									],
									"text": "j.send /fx/offset"
								}
							},
							{
								"box": {
									"id": "r_mirror",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										410.8,
										302.0,
										91.6,
										22.0
									],
									"text": "r set_mirror"
								}
							},
							{
								"box": {
									"id": "send_zoom",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20.0,
										452.0,
										109.0,
										22.0
									],
									"text": "j.send /fx/zoom"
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
										127.4,
										240.0,
										56.8,
										22.0
									],
									"text": "s pxok"
								}
							}
						],
						"lines": [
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
										"up_r0",
										0
									],
									"destination": [
										"up",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"up",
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
										"mod",
										0
									],
									"destination": [
										"rb",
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
										"px",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"r_angle",
										0
									],
									"destination": [
										"send_angle",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"r_mirror",
										0
									],
									"destination": [
										"send_mirror",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"r_rotate1",
										0
									],
									"destination": [
										"send_rotate1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"r_rotate2",
										0
									],
									"destination": [
										"send_rotate2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"r_offset",
										0
									],
									"destination": [
										"send_offset",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"r_zoom",
										0
									],
									"destination": [
										"send_zoom",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"r_boundmode",
										0
									],
									"destination": [
										"send_boundmode",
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
						2602.0,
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
						1
					],
					"destination": [
						"tg_step19_a0",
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
						"tg_step19_a0",
						0
					],
					"destination": [
						"step19_a0",
						0
					]
				}
			}
		]
	}
}