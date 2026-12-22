{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 6,
			"minor": 1,
			"revision": 7,
			"architecture": "x86"
		},
		"rect": [
			60.0,
			100.0,
			810.0,
			757.0
		],
		"bglocked": 0,
		"openinpresentation": 0,
		"default_fontsize": 12.0,
		"default_fontface": 0,
		"default_fontname": "Arial",
		"gridonopen": 0,
		"gridsize": [
			5.0,
			5.0
		],
		"gridsnaponopen": 0,
		"statusbarvisible": 2,
		"toolbarvisible": 1,
		"boxanimatetime": 200,
		"imprint": 0,
		"enablehscroll": 1,
		"enablevscroll": 1,
		"devicewidth": 0.0,
		"description": "",
		"digest": "",
		"tags": "",
		"boxes": [
			{
				"box": {
					"comment": "",
					"id": "obj-14",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						490.0,
						712.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-1",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						490.0,
						620.0,
						300.0,
						36.0
					],
					"text": "j.model @description \"Video feedback with convolution for trippy effects\" @amenities none"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-6",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						40.0,
						50.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-9",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						40.0,
						712.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-1001",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						40.0,
						660.0,
						130.0,
						22.0
					],
					"text": "j.out 1 @tags video"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-1004",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						40.0,
						98.0,
						104.0,
						22.0
					],
					"text": "j.in 1 @tags video"
				}
			},
			{
				"box": {
					"id": "obj-m11-1",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						40.0,
						148.0,
						420.0,
						22.0
					],
					"text": "t l l"
				}
			},
			{
				"box": {
					"id": "obj-m11-2",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						40.0,
						290.0,
						150.0,
						22.0
					],
					"text": "jit.gl.pix @type float32",
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 0,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "jit.gen",
						"rect": [
							100.0,
							100.0,
							760.0,
							720.0
						],
						"boxes": [
							{
								"box": {
									"id": "obj-1",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										30.0,
										30.0,
										42.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "in 1"
								}
							},
							{
								"box": {
									"id": "obj-2",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										230.0,
										30.0,
										42.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "in 2"
								}
							},
							{
								"box": {
									"id": "obj-3",
									"maxclass": "codebox",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										30.0,
										90.0,
										700.0,
										540.0
									],
									"code": "Param ff(0.1);\nParam fb(0.6);\nParam bleed(0.15);\n// in1: the picture; in2: what this effect held after the frame before. A state of another size is stretched over the picture.\n// The held values run on past white, to 4095, as in jit.wake.\na = floor(sample(in1, norm) * 255. + 0.5);\nd = dim;\nt = 1. / d;\nc = floor(sample(in2, norm, boundmode=\"clamp\") * 255. + 0.5);\nup = floor(sample(in2, norm + vec(0., -t.y), boundmode=\"clamp\") * 255. + 0.5);\ndown = floor(sample(in2, norm + vec(0., t.y), boundmode=\"clamp\") * 255. + 0.5);\nleft = floor(sample(in2, norm + vec(-t.x, 0.), boundmode=\"clamp\") * 255. + 0.5);\nright = floor(sample(in2, norm + vec(t.x, 0.), boundmode=\"clamp\") * 255. + 0.5);\nheld = (c + bleed * (up + down + left + right));\nr = clamp(floor(ff * a + fb * held + 0.001), 0., 4095.);\nout1 = vec(r.x / 255., r.y / 255., r.z / 255., 1.);",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "obj-4",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										30.0,
										660.0,
										48.5,
										22.0
									],
									"text": "out 1"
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
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-3",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										0
									],
									"destination": [
										"obj-4",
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
					"id": "obj-m11-3",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						40.0,
						340.0,
						140.0,
						22.0
					],
					"text": "t l l"
				}
			},
			{
				"box": {
					"id": "obj-m11-4",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						161.0,
						388.0,
						150.0,
						22.0
					],
					"text": "jit.gl.pix @type float32",
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 0,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "jit.gen",
						"rect": [
							100.0,
							100.0,
							760.0,
							720.0
						],
						"boxes": [
							{
								"box": {
									"id": "obj-1",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										30.0,
										30.0,
										42.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "in 1"
								}
							},
							{
								"box": {
									"id": "obj-2",
									"maxclass": "codebox",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										30.0,
										90.0,
										700.0,
										540.0
									],
									"code": "out1 = sample(in1, norm);",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "obj-3",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										30.0,
										660.0,
										48.5,
										22.0
									],
									"text": "out 1"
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
										"obj-2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-3",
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
					"id": "obj-m11-5",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						40.0,
						552.0,
						140.0,
						22.0
					],
					"text": "jit.gl.pix @type char",
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 0,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "jit.gen",
						"rect": [
							100.0,
							100.0,
							760.0,
							720.0
						],
						"boxes": [
							{
								"box": {
									"id": "obj-1",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										30.0,
										30.0,
										42.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "in 1"
								}
							},
							{
								"box": {
									"id": "obj-2",
									"maxclass": "codebox",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										30.0,
										90.0,
										700.0,
										540.0
									],
									"code": "Param gain(1.);\nParam normalize(0.);\n// in1: the held picture; in2: its largest value. normalize scales what is shown, not what is held, so that the largest value is white.\na = floor(sample(in1, norm) * 255. + 0.5);\npeak = floor(sample(in2, vec(0.5, 0.5)).x * 255. + 0.5);\nk = switch(normalize > 0.5, 255. / max(peak, 255.), 1.);\nr = clamp(floor(gain * a * k + 0.001), 0., 255.);\nout1 = vec(r.x / 255., r.y / 255., r.z / 255., 1.);",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "obj-3",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										30.0,
										660.0,
										48.5,
										22.0
									],
									"text": "out 1"
								}
							},
							{
								"box": {
									"id": "obj-9",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										230.0,
										30.0,
										42.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "in 2"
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
										"obj-2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-2",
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
					"id": "obj-m11-6",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						40.0,
						612.0,
						420.0,
						22.0
					],
					"text": "j.video_controls"
				}
			},
			{
				"box": {
					"id": "obj-m11-13",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						161.0,
						436.0,
						270.0,
						22.0
					],
					"text": "jit.gl.pix @adapt 0 @dim 64 64 @type float32",
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 0,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "jit.gen",
						"rect": [
							100.0,
							100.0,
							760.0,
							720.0
						],
						"boxes": [
							{
								"box": {
									"id": "obj-1",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										30.0,
										30.0,
										42.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "in 1"
								}
							},
							{
								"box": {
									"id": "obj-2",
									"maxclass": "codebox",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										30.0,
										90.0,
										700.0,
										540.0
									],
									"code": "// The largest held value, first pass: each of 64 x 64 cells reads 32 x 32 points of its part of the picture.\nbase = floor(norm * 64.) / 64.;\nm = 0.;\nfor (j = 0; j < 32; j += 1) {\n\tfor (i = 0; i < 32; i += 1) {\n\t\ts = nearest(in1, base + (vec(i, j) + 0.5) / 2048.);\n\t\tm = max(m, max(s.x, max(s.y, s.z)));\n\t}\n}\nout1 = vec(m, m, m, 1.);",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "obj-3",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										30.0,
										660.0,
										48.5,
										22.0
									],
									"text": "out 1"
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
										"obj-2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-3",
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
					"id": "obj-m11-14",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						161.0,
						484.0,
						270.0,
						22.0
					],
					"text": "jit.gl.pix @adapt 0 @dim 1 1 @type float32",
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 0,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "jit.gen",
						"rect": [
							100.0,
							100.0,
							760.0,
							720.0
						],
						"boxes": [
							{
								"box": {
									"id": "obj-1",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										30.0,
										30.0,
										42.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "in 1"
								}
							},
							{
								"box": {
									"id": "obj-2",
									"maxclass": "codebox",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										30.0,
										90.0,
										700.0,
										540.0
									],
									"code": "// The largest held value, second pass: the largest of the 64 x 64 cells.\nm = 0.;\nfor (j = 0; j < 64; j += 1) {\n\tfor (i = 0; i < 64; i += 1) {\n\t\ts = nearest(in1, (vec(i, j) + 0.5) / 64.);\n\t\tm = max(m, max(s.x, max(s.y, s.z)));\n\t}\n}\nout1 = vec(m, m, m, 1.);",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "obj-3",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										30.0,
										660.0,
										48.5,
										22.0
									],
									"text": "out 1"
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
										"obj-2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-3",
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
					"id": "sub-held_settings",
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
							"revision": 2,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							100.0,
							100.0,
							972.0,
							209.0
						],
						"gridsize": [
							5.0,
							5.0
						],
						"boxes": [
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-1029",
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
										300.0,
										49.0
									],
									"text": "j.parameter feedforward @type decimal @ramp/drive max @range 0. 1. @clipmode low @description \"The feedforward value for all colors\" @default 0.1",
									"varname": "feedforward",
									"linecount": 3
								}
							},
							{
								"box": {
									"id": "obj-m11-7",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20.0,
										91.0,
										120.0,
										22.0
									],
									"text": "prepend param ff"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-1021",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										336.0,
										20.0,
										300.0,
										49.0
									],
									"text": "j.parameter feedback @type decimal @ramp/drive max @range 0. 1. @clipmode low @description \"The feedback value for all colors\" @default 0.6",
									"varname": "feedback",
									"linecount": 3
								}
							},
							{
								"box": {
									"id": "obj-m11-8",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										336.0,
										91.0,
										120.0,
										22.0
									],
									"text": "prepend param fb"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-1015",
									"linecount": 3,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										652.0,
										20.0,
										300.0,
										49.0
									],
									"text": "j.parameter bleed @type decimal @ramp/drive max @range 0. 1. @clipmode low @description \"Sets convolution kernel value for all colors\" @default 0.15",
									"varname": "bleed"
								}
							},
							{
								"box": {
									"id": "obj-m11-9",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										652.0,
										91.0,
										139.5,
										22.0
									],
									"text": "prepend param bleed"
								}
							},
							{
								"box": {
									"id": "out-held_settings",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"index": 1,
									"comment": "param messages for jit.gl.pix",
									"patching_rect": [
										20.0,
										157.0,
										30.0,
										30.0
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-1029",
										0
									],
									"destination": [
										"obj-m11-7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-m11-7",
										0
									],
									"destination": [
										"out-held_settings",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1021",
										0
									],
									"destination": [
										"obj-m11-8",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-m11-8",
										0
									],
									"destination": [
										"out-held_settings",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1015",
										0
									],
									"destination": [
										"obj-m11-9",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-m11-9",
										0
									],
									"destination": [
										"out-held_settings",
										0
									]
								}
							}
						]
					},
					"patching_rect": [
						290.0,
						196.0,
						75.0,
						22.0
					],
					"text": "p held_settings"
				}
			},
			{
				"box": {
					"id": "sub-output_settings",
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
							"revision": 2,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							100.0,
							100.0,
							656.0,
							209.0
						],
						"gridsize": [
							5.0,
							5.0
						],
						"boxes": [
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-1016",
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
										300.0,
										49.0
									],
									"text": "j.parameter gain @type decimal @ramp/drive max @range 0. 4. @clipmode low @description \"The gain level for all colors\" @default 1.",
									"varname": "gain",
									"linecount": 3
								}
							},
							{
								"box": {
									"id": "obj-m11-10",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20.0,
										91.0,
										133.0,
										22.0
									],
									"text": "prepend param gain"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-1012",
									"linecount": 2,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										336.0,
										20.0,
										300.0,
										36.0
									],
									"text": "j.parameter normalize @type boolean @description \"Switches normalization on and off\" @default 0",
									"varname": "normalize"
								}
							},
							{
								"box": {
									"id": "obj-m11-15",
									"maxclass": "newobj",
									"text": "prepend param normalize",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										336.0,
										91.0,
										148.0,
										22.0
									]
								}
							},
							{
								"box": {
									"id": "out-output_settings",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"index": 1,
									"comment": "param messages for jit.gl.pix",
									"patching_rect": [
										20.0,
										157.0,
										30.0,
										30.0
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-1016",
										0
									],
									"destination": [
										"obj-m11-10",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-m11-10",
										0
									],
									"destination": [
										"out-output_settings",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1012",
										0
									],
									"destination": [
										"obj-m11-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-m11-15",
										0
									],
									"destination": [
										"out-output_settings",
										0
									]
								}
							}
						]
					},
					"patching_rect": [
						490.0,
						500.0,
						75.0,
						22.0
					],
					"text": "p output_settings"
				}
			},
			{
				"box": {
					"id": "head-0",
					"maxclass": "comment",
					"text": "Inputs",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						40.0,
						20.0,
						55.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "head-1",
					"maxclass": "comment",
					"text": "Parameters",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						290.0,
						172.0,
						81.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "head-2",
					"maxclass": "comment",
					"text": "Held picture and its peak",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						196.0,
						340.0,
						178.5,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "head-3",
					"maxclass": "comment",
					"text": "Output",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						86.0,
						712.0,
						55.0,
						20.0
					]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"destination": [
						"obj-14",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-9",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-1001",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-1004",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-6",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1004",
						0
					],
					"destination": [
						"obj-m11-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-1",
						1
					],
					"destination": [
						"obj-m11-6",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-1",
						0
					],
					"destination": [
						"obj-m11-2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-4",
						0
					],
					"destination": [
						"obj-m11-2",
						1
					],
					"midpoints": [
						170.5,
						424.0,
						446.0,
						424.0,
						446.0,
						270.0,
						180.5,
						270.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-2",
						0
					],
					"destination": [
						"obj-m11-3",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-3",
						1
					],
					"destination": [
						"obj-m11-4",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-3",
						0
					],
					"destination": [
						"obj-m11-5",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-5",
						0
					],
					"destination": [
						"obj-m11-6",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-6",
						0
					],
					"destination": [
						"obj-1001",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-4",
						0
					],
					"destination": [
						"obj-m11-13",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-13",
						0
					],
					"destination": [
						"obj-m11-14",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-14",
						0
					],
					"destination": [
						"obj-m11-5",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"sub-held_settings",
						0
					],
					"destination": [
						"obj-m11-2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"sub-output_settings",
						0
					],
					"destination": [
						"obj-m11-5",
						0
					]
				}
			}
		],
		"dependency_cache": [
			{
				"name": "j.parameter.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.in.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.out.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.model.mxo",
				"type": "iLaX"
			}
		]
	}
}