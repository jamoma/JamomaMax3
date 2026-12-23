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
		"default_fontsize": 10.975348,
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
					"id": "obj-13",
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
					"text": "j.model @description \"cheesy embossing effect\" @amenities none",
					"varname": "j.model"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-8",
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
					"id": "obj-11",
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
					"fontsize": 10.975348,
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
					"fontsize": 10.975348,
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
									"code": "Param mred(-25.);\nParam mgreen(-25.);\nParam mblue(-25.);\nParam tred(0.5);\nParam tgreen(0.5);\nParam tblue(0.5);\n// jit.brass on 8-bit values: four differences across the pixel, per plane, then the mean of the planes around 128.\nt = 1. / dim;\nul = floor(sample(in1, norm + vec(-t.x, -t.y), boundmode=\"clamp\") * 255. + 0.5);\nup = floor(sample(in1, norm + vec(0., -t.y), boundmode=\"clamp\") * 255. + 0.5);\nur = floor(sample(in1, norm + vec(t.x, -t.y), boundmode=\"clamp\") * 255. + 0.5);\nleft = floor(sample(in1, norm + vec(-t.x, 0.), boundmode=\"clamp\") * 255. + 0.5);\nright = floor(sample(in1, norm + vec(t.x, 0.), boundmode=\"clamp\") * 255. + 0.5);\ndl = floor(sample(in1, norm + vec(-t.x, t.y), boundmode=\"clamp\") * 255. + 0.5);\ndown = floor(sample(in1, norm + vec(0., t.y), boundmode=\"clamp\") * 255. + 0.5);\ndr = floor(sample(in1, norm + vec(t.x, t.y), boundmode=\"clamp\") * 255. + 0.5);\nsums = floor((-2. * (ul - dr) + int(mred) * (up - down) + int(mgreen) * (ur - dl) + int(mblue) * (left - right)) / 16. + 0.0001);\nbase = clamp(floor((sums.x + sums.y + sums.z + sums.w) / 4. + 0.0001) + 128., 0., 255.);\nr = clamp(base + int(tred * 256.) - 128., 0., 255.);\ng = clamp(base + int(tgreen * 256.) - 128., 0., 255.);\nb = clamp(base + int(tblue * 256.) - 128., 0., 255.);\nout1 = vec(r / 255., g / 255., b / 255., 1.);",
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
					"id": "sub-mask",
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
									"fontsize": 10.975348,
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
										20.0,
										20.0,
										300.0,
										49.0
									],
									"text": "j.parameter mask/red @type decimal @ramp/drive max @range -100. 100. @clipmode none @description \"Sets the masking for the red component.\" @default -25.",
									"varname": "mask/red"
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
									"text": "prepend param mred"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 10.975348,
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
										336.0,
										20.0,
										300.0,
										49.0
									],
									"text": "j.parameter mask/green @type decimal @ramp/drive max @range -100. 100. @clipmode none @description \"Sets the masking for the green component.\" @default -25.",
									"varname": "mask/green"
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
										146.0,
										22.0
									],
									"text": "prepend param mgreen"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 10.975348,
									"id": "obj-1007",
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
									"text": "j.parameter mask/blue @type decimal @ramp/drive max @range -100. 100. @clipmode none @description \"Sets the masking for the blue component.\" @default -25.",
									"varname": "mask/blue"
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
										652.0,
										91.0,
										139.5,
										22.0
									],
									"text": "prepend param mblue"
								}
							},
							{
								"box": {
									"id": "out-mask",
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
										"obj-1015",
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
										"out-mask",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1016",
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
										"out-mask",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1007",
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
										"out-mask",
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
					"text": "p mask"
				}
			},
			{
				"box": {
					"id": "sub-tint",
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
									"fontsize": 10.975348,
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
									"text": "j.parameter tint/red @type decimal @ramp/drive max @range 0. 1. @clipmode low @description \"Sets the tinting of the red component.\" @default 0.5",
									"varname": "tint/red"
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
										133.0,
										22.0
									],
									"text": "prepend param tred"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 10.975348,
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
									"text": "j.parameter tint/green @type decimal @ramp/drive max @range 0. 1. @clipmode low @description \"Sets the tinting of the green component.\" @default 0.5",
									"varname": "tint/green"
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
										146.0,
										22.0
									],
									"text": "prepend param tgreen"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 10.975348,
									"id": "obj-1010",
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
									"text": "j.parameter tint/blue @type decimal @ramp/drive max @range 0. 1. @clipmode low @description \"Sets the tinting of the blue component.\" @default 0.5",
									"varname": "tint/blue"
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
									"text": "prepend param tblue"
								}
							},
							{
								"box": {
									"id": "out-tint",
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
										"out-tint",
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
										"out-tint",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1010",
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
										"out-tint",
										0
									]
								}
							}
						]
					},
					"patching_rect": [
						390.0,
						206.0,
						75.0,
						22.0
					],
					"text": "p tint"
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
						"obj-11",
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
						"obj-13",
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
						"obj-1004",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-8",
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
						"sub-mask",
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
						"sub-tint",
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
