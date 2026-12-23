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
			680.0,
			489.0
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
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-23",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						360.0,
						380.0,
						300.0,
						36.0
					],
					"text": "j.model @description \"neon glow effect\" @amenities none",
					"varname": "j.model"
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
						360.0,
						444.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-4",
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
					"id": "obj-7",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						40.0,
						444.0,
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
						392.0,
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
					"id": "obj-1002",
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
						296.0,
						120.0,
						22.0
					],
					"text": "jit.gl.pix",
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
									"code": "Param mode(0.);\nParam glow(0.003922, 1., 0.660161);\nParam lum(0.63);\nParam tol(0.4);\n// jit.fluoride on 8-bit values.\ns = floor(sample(in1, norm) * 255. + 0.5);\nl = floor(0.299 * s.x + 0.587 * s.y + 0.114 * s.z + 0.001);\nsrc = switch(mode > 0.5, vec(s.x, s.y, s.z), vec(l, l, l));\nlm = floor(clamp(lum, 0., 1.) * 255. + 0.001);\ntl = floor(clamp(tol, 0., 1.) * 255. + 0.001);\ngc = floor(clamp(glow, 0., 1.) * 255. + 0.001);\nr = src;\nif (l > 0.5) {\n    if (l <= lm) {\n        w = 0.;\n        if (tl > 0.5) { w = max(0., 1. - (lm - l) / tl); }\n        r = floor(src * (1. - w) + 0.001) + floor(gc * w + 0.001);\n    } else {\n        m = min(tl, 255. - lm);\n        w = 1.;\n        if (m > 0.5) { w = min(1., (255. - l) / m); }\n        r = floor(gc * w + 0.001);\n    }\n}\nout1 = vec(r.x / 255., r.y / 255., r.z / 255., 1.);",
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
					"id": "obj-m11-2",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						40.0,
						344.0,
						220.0,
						22.0
					],
					"text": "j.video_controls"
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
						148.0,
						220.0,
						22.0
					],
					"text": "t l l"
				}
			},
			{
				"box": {
					"id": "sub-glow_settings",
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
							886.0,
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
									"linecount": 3,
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
									"text": "j.parameter mode @type boolean @description \"Toggles between grayscale (0) and color (1) modes\" @default 0",
									"varname": "mode"
								}
							},
							{
								"box": {
									"id": "obj-m11-4",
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
									"text": "prepend param mode"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-1017",
									"linecount": 3,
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
										530.0,
										49.0
									],
									"text": "j.parameter glow @type array @repetitions/filter 1 @dataspace color @unit rgb @range 0. 1. @clipmode both @description \"Specify the red green and blue components for the glowing color (RGB). The range for each component should be between 0.0 and 1.0.\" @default 0.003922 1. 0.660161",
									"varname": "glow"
								}
							},
							{
								"box": {
									"id": "obj-m11-5",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										336.0,
										91.0,
										133.0,
										22.0
									],
									"text": "prepend param glow"
								}
							},
							{
								"box": {
									"id": "out-glow_settings",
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
										"obj-m11-4",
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
										"out-glow_settings",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1017",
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
										"out-glow_settings",
										0
									]
								}
							}
						]
					},
					"patching_rect": [
						300.0,
						206.0,
						75.0,
						22.0
					],
					"text": "p glow_settings"
				}
			},
			{
				"box": {
					"id": "sub-luminance_window",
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
									"id": "obj-1021",
									"linecount": 3,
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
									"text": "j.parameter luminance @type decimal @ramp/drive max @range 0. 1. @clipmode both @description \"Sets the luminance.\" @default 0.63",
									"varname": "lum"
								}
							},
							{
								"box": {
									"id": "obj-m11-6",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20.0,
										91.0,
										126.5,
										22.0
									],
									"text": "prepend param lum"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-1022",
									"linecount": 3,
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
									"text": "j.parameter tolerance @type decimal @ramp/drive max @range 0. 1. @clipmode both @description \"Sets the tolerance.\" @default 0.4",
									"varname": "tol"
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
										336.0,
										91.0,
										126.5,
										22.0
									],
									"text": "prepend param tol"
								}
							},
							{
								"box": {
									"id": "out-luminance_window",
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
										"obj-1021",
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
										"out-luminance_window",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1022",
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
										"out-luminance_window",
										0
									]
								}
							}
						]
					},
					"patching_rect": [
						420.0,
						206.0,
						75.0,
						22.0
					],
					"text": "p luminance_window"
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
						300.0,
						176.0,
						81.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "head-2",
					"maxclass": "comment",
					"text": "Output",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						86.0,
						444.0,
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
						"obj-7",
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
						"obj-9",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-23",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-1002",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-4",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1002",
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
						"obj-m11-3",
						1
					],
					"destination": [
						"obj-m11-2",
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
						"obj-m11-2",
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
						"sub-glow_settings",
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
						"sub-luminance_window",
						0
					],
					"destination": [
						"obj-m11-1",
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
