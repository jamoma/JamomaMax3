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
			852.0,
			296.0,
			728.0,
			555.0
		],
		"bglocked": 0,
		"openinpresentation": 0,
		"default_fontsize": 10.0,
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
					"color": [
						0.0,
						0.572549,
						0.811765,
						1.0
					],
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-17",
					"linecount": 4,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						14.5,
						424.0,
						147.0,
						55.0
					],
					"text": "j.return key/image @type generic @repetitions/filter 1 @description \"jitter matrix for the key image\""
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-3",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						14.5,
						377.0,
						37.0,
						19.0
					],
					"text": "j.in 1 @tags video"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-2",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						399.0,
						481.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"color": [
						0.572549,
						0.572549,
						0.0,
						1.0
					],
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-54",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						399.0,
						431.0,
						271.0,
						31.0
					],
					"text": "j.model @tags video @description \"Simple 2-source chromakey : Keying based on chromatic distance\"",
					"varname": "j.model"
				}
			},
			{
				"box": {
					"comment": "video input 2 (background)",
					"id": "obj-7",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						269.0,
						343.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "video input 1 (key)",
					"id": "obj-8",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						14.5,
						343.0,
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
						175.0,
						481.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"color": [
						0.0,
						0.572549,
						0.811765,
						1.0
					],
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-1005",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						60.0,
						17.0,
						561.0,
						31.0
					],
					"text": "j.parameter key/color @repetitions/filter 1 @type array @dataspace color @unit rgb @range 0. 1. @clipmode both @description \"Chroma keying color (RGB in the range 0-1).\"",
					"varname": "key/blue[1]"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-1007",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						40.0,
						550.0,
						131.0,
						19.0
					],
					"text": "j.out 1 @tags video"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-1011",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						269.0,
						377.0,
						37.0,
						19.0
					],
					"text": "j.in 2 @tags video"
				}
			},
			{
				"box": {
					"color": [
						0.0,
						0.572549,
						0.811765,
						1.0
					],
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-1040",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						283.5,
						276.0,
						400.0,
						31.0
					],
					"text": "j.parameter alphaignore @repetitions/filter 1 @type boolean @range 0. 1. @description \"alpha of the chromakey\"",
					"varname": "alpha"
				}
			},
			{
				"box": {
					"color": [
						0.0,
						0.572549,
						0.811765,
						1.0
					],
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-1042",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						210.0,
						214.0,
						420.0,
						31.0
					],
					"text": "j.parameter key/max @repetitions/filter 1 @type decimal @range 0. 10. @description \"maxkey of the chromakey\"",
					"varname": "maxkey[1]"
				}
			},
			{
				"box": {
					"color": [
						0.0,
						0.572549,
						0.811765,
						1.0
					],
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-1044",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						176.0,
						147.0,
						420.0,
						31.0
					],
					"text": "j.parameter key/min @repetitions/filter 1 @type decimal @range 0. 10. @description \"minkey of the chromakey\"",
					"varname": "minkey[1]"
				}
			},
			{
				"box": {
					"color": [
						0.0,
						0.572549,
						0.811765,
						1.0
					],
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-1046",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						126.0,
						113.0,
						398.0,
						31.0
					],
					"text": "j.parameter fade @repetitions/filter 1 @type decimal @range 0. 10. @description \"fade of the chromakey\"",
					"varname": "fade[1]"
				}
			},
			{
				"box": {
					"color": [
						0.0,
						0.572549,
						0.811765,
						1.0
					],
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-1052",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						81.0,
						77.0,
						394.0,
						31.0
					],
					"text": "j.parameter tolerance @repetitions/filter 1 @type decimal @range 0. 1. @description \"Tolerance of the chromakey\"",
					"varname": "tolerance"
				}
			},
			{
				"box": {
					"id": "obj-m11-1",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						40.0,
						420.0,
						61.5,
						22.0
					],
					"text": "t l l l"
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
						460.0,
						81.0,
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
							0.0,
							0.0,
							520.0,
							340.0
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
										440.0,
										150.0
									],
									"code": "Param cr(0.);\nParam cg(0.);\nParam cb(0.);\nParam tol(0.);\nParam fade(0.);\nParam minkey(0.);\nParam maxkey(1.);\nParam alphaignore(1.);\nfirst = sample(in1, norm);\nsecond = sample(in2, norm);\ndistance = abs(first.x - cr) + abs(first.y - cg) + abs(first.z - cb) + (1. - alphaignore) * first.w;\nramp = clamp(1. - (distance - tol) / max(fade, 0.000001), 0., 1.);\nkeyed = mix(first, second, clamp(mix(minkey, maxkey, ramp), 0., 1.));\nout1 = vec(keyed.x, keyed.y, keyed.z, 1.);",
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
										280.0,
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
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						40.0,
						500.0,
						120.0,
						22.0
					],
					"text": "j.video_controls"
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
						300.0,
						460.0,
						126.5,
						22.0
					],
					"text": "prepend param tol"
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
						430.0,
						460.0,
						133.0,
						22.0
					],
					"text": "prepend param fade"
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
						560.0,
						460.0,
						146.0,
						22.0
					],
					"text": "prepend param minkey"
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
						690.0,
						460.0,
						146.0,
						22.0
					],
					"text": "prepend param maxkey"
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
						820.0,
						460.0,
						178.5,
						22.0
					],
					"text": "prepend param alphaignore"
				}
			},
			{
				"box": {
					"id": "obj-m11-9",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						300.0,
						500.0,
						113.5,
						22.0
					],
					"text": "unpack 0. 0. 0."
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
						300.0,
						540.0,
						120.0,
						22.0
					],
					"text": "prepend param cr"
				}
			},
			{
				"box": {
					"id": "obj-m11-11",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						430.0,
						540.0,
						120.0,
						22.0
					],
					"text": "prepend param cg"
				}
			},
			{
				"box": {
					"id": "obj-m11-12",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						560.0,
						540.0,
						120.0,
						22.0
					],
					"text": "prepend param cb"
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
						"obj-1007",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-2",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-54",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-1011",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-7",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-3",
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
						"obj-3",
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
						2
					],
					"destination": [
						"obj-m11-3",
						1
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
						"obj-17",
						0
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
						"obj-1011",
						0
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
						0
					],
					"destination": [
						"obj-1007",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1052",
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
						"obj-m11-2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1046",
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
						"obj-m11-2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1044",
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
						"obj-m11-2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1042",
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
						"obj-m11-2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1040",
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
						"obj-m11-2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1005",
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
						"obj-m11-2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-9",
						1
					],
					"destination": [
						"obj-m11-11",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-11",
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
						"obj-m11-9",
						2
					],
					"destination": [
						"obj-m11-12",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-12",
						0
					],
					"destination": [
						"obj-m11-2",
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
			},
			{
				"name": "j.return.mxo",
				"type": "iLaX"
			}
		]
	}
}