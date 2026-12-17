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
			78.0,
			300.0,
			502.0,
			314.0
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
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-1",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						149.0,
						128.0,
						37.0,
						19.0
					],
					"text": "j.in 1 @tags video"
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
					"id": "obj-37",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						286.0,
						217.0,
						196.0,
						31.0
					],
					"text": "j.model @tags video @description \"Blends two video sources, weighted by the alpha channel of the first. alpha/mode inverse swaps the weights.\"",
					"varname": "j.model"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-10",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						11.0,
						76.0,
						105.0,
						19.0
					],
					"text": "zl compare inverse"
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
						209.0,
						93.0,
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
						149.0,
						259.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-6",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						286.0,
						259.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-5",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						149.0,
						93.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-1005",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						40.0,
						520.0,
						131.0,
						19.0
					],
					"text": "j.out 1 @tags video"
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
					"id": "obj-1086",
					"linecount": 3,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						11.0,
						24.0,
						269.0,
						43.0
					],
					"text": "j.parameter alpha/mode @repetitions/filter 0 @type string @description \"crossfade mode: 0 = crossfade right to left, 1 = crossfade left to right.\"",
					"varname": "module_in[1]"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-1024",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						209.0,
						128.0,
						37.0,
						19.0
					],
					"text": "j.in 2 @tags video"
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
						400.0,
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
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						40.0,
						440.0,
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
									"code": "Param inverse(0.);\nfirst = sample(in1, norm);\nsecond = sample(in2, norm);\namount = mix(1. - first.w, first.w, inverse);\nblended = mix(first, second, amount);\nout1 = vec(blended.x, blended.y, blended.z, 1.);",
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
						480.0,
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
						260.0,
						400.0,
						152.5,
						22.0
					],
					"text": "prepend param inverse"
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
						"obj-1005",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-6",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-1",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-5",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-1024",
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
						"obj-1",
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
						"obj-1024",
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
						"obj-1005",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1086",
						0
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-10",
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
			}
		],
		"dependency_cache": [
			{
				"name": "j.in.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.parameter.mxo",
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