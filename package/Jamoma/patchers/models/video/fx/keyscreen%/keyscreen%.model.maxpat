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
			399.0,
			182.0,
			811.0,
			599.0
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
						0.572549,
						0.572549,
						0.0,
						1.0
					],
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-56",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						216.25,
						441.0,
						187.0,
						31.0
					],
					"text": "j.model @tags video @description \"Choke chromakey 3 sources\"",
					"varname": "j.model"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-64",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						216.25,
						503.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-21",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						41.0,
						441.0,
						37.0,
						19.0
					],
					"text": "j.in 1 @tags video"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-20",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						81.0,
						441.0,
						37.0,
						19.0
					],
					"text": "j.in 2 @tags video"
				}
			},
			{
				"box": {
					"comment": "video input 2 (background)",
					"id": "obj-11",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						123.0,
						404.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "video input 2 (background)",
					"id": "obj-13",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						81.0,
						404.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "video input 1 (key)",
					"id": "obj-14",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						41.0,
						405.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"frgb": 0.0,
					"id": "obj-16",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						56.0,
						542.0,
						87.0,
						19.0
					],
					"text": "VIDEO OUTPUT"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-17",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						27.0,
						542.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-1009",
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
						130.0,
						19.0
					],
					"text": "j.out 1 @tags video"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-1010",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						123.0,
						441.0,
						37.0,
						19.0
					],
					"text": "j.in 3 @tags video"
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
					"id": "obj-1017",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						146.0,
						89.0,
						336.0,
						31.0
					],
					"text": "j.parameter key/blue @repetitions/filter 1 @type decimal @range 0. 1. @description \"blue level of the chromakey\"",
					"varname": "key/blue"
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
					"id": "obj-1019",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						85.0,
						55.0,
						343.0,
						31.0
					],
					"text": "j.parameter key/green @repetitions/filter 1 @type decimal @range 0. 1. @description \"green level of the chromakey\"",
					"varname": "key/green"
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
					"id": "obj-1021",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						23.0,
						18.0,
						331.0,
						31.0
					],
					"text": "j.parameter key/red @repetitions/filter 1 @type decimal @range 0. 1. @description \"red level of the chromakey\"",
					"varname": "key/red"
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
					"id": "obj-1041",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						456.0,
						305.0,
						312.0,
						31.0
					],
					"text": "j.parameter mode @repetitions/filter 1 @type boolean @range 0 1 @description \"keying mode\"",
					"varname": "mode"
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
					"id": "obj-1043",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						394.0,
						266.0,
						388.0,
						31.0
					],
					"text": "j.parameter mask @repetitions/filter 1 @type integer @range 1 3 @clipmode both @description \"input used as mask\"",
					"varname": "mask[1]"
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
					"id": "obj-1045",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						333.0,
						225.0,
						391.0,
						31.0
					],
					"text": "j.parameter target @repetitions/filter 1 @type integer @range 1 3 @clipmode both @description \"input used as target\"",
					"varname": "target[1]"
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
					"id": "obj-1047",
					"linecount": 3,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						271.0,
						172.0,
						253.0,
						43.0
					],
					"text": "j.parameter key @repetitions/filter 1 @type integer @range 1 3 @clipmode both @description \"input used as key\"",
					"varname": "key[1]"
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
					"id": "obj-1054",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						195.0,
						128.0,
						416.0,
						31.0
					],
					"text": "j.parameter tolerance @repetitions/filter 1 @type decimal @range 0. 1. @clipmode both @description \"Tolerance of the chromakey\"",
					"varname": "tolerance"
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
						420.0,
						48.5,
						22.0
					],
					"text": "t l l"
				}
			},
			{
				"box": {
					"id": "obj-m11-2",
					"maxclass": "newobj",
					"numinlets": 3,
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
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										430.0,
										30.0,
										42.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "in 3"
								}
							},
							{
								"box": {
									"id": "obj-4",
									"maxclass": "codebox",
									"numinlets": 3,
									"numoutlets": 1,
									"patching_rect": [
										30.0,
										90.0,
										440.0,
										150.0
									],
									"code": "Param red(0.);\nParam green(0.);\nParam blue(0.);\nParam tol(0.);\nParam mode(0.);\nParam keyin(1.);\nParam maskin(3.);\nParam targetin(2.);\na = sample(in1, norm);\nb = sample(in2, norm);\nc = sample(in3, norm);\ntarget = switch(targetin < 1.5, a, switch(targetin < 2.5, b, c));\nmask = switch(maskin < 1.5, a, switch(maskin < 2.5, b, c));\nbackground = switch(keyin < 1.5, a, switch(keyin < 2.5, b, c));\nhr = abs(target.x - red) <= tol;\nhg = abs(target.y - green) <= tol;\nhb = abs(target.z - blue) <= tol;\nha = abs(target.w) <= tol;\nall = hr * hg * hb * ha;\nr = mix(background.x, mask.x, mix(all, hr, mode));\ng = mix(background.y, mask.y, mix(all, hg, mode));\nbl = mix(background.z, mask.z, mix(all, hb, mode));\nout1 = vec(r, g, bl, 1.);",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "obj-5",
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
										"obj-4",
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
										"obj-4",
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
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-5",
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
					"text": "prepend param red"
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
						440.0,
						460.0,
						139.5,
						22.0
					],
					"text": "prepend param green"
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
						580.0,
						460.0,
						133.0,
						22.0
					],
					"text": "prepend param blue"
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
						720.0,
						460.0,
						126.5,
						22.0
					],
					"text": "prepend param tol"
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
						860.0,
						460.0,
						133.0,
						22.0
					],
					"text": "prepend param mode"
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
						1000.0,
						460.0,
						139.5,
						22.0
					],
					"text": "prepend param keyin"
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
						1140.0,
						490.0,
						146.0,
						22.0
					],
					"text": "prepend param maskin"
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
						1280.0,
						490.0,
						159.0,
						22.0
					],
					"text": "prepend param targetin"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"destination": [
						"obj-17",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-1009",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-1010",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"midpoints": [
						132.5,
						422.5,
						132.5,
						422.5
					],
					"source": [
						"obj-11",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-20",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"midpoints": [
						90.5,
						422.5,
						90.5,
						422.5
					],
					"source": [
						"obj-13",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-21",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"midpoints": [
						50.5,
						423.0,
						50.5,
						423.0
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
						"obj-64",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-21",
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
						"obj-m11-3",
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
						"obj-20",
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
						"obj-1010",
						0
					],
					"destination": [
						"obj-m11-2",
						2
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
						"obj-1009",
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
						"obj-1019",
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
						"obj-1017",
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
						"obj-1054",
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
						"obj-1041",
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
						"obj-1047",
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
						"obj-m11-2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1043",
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
						"obj-1045",
						0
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