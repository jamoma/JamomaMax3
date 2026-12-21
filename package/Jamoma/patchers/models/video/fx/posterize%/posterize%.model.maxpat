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
			41.0,
			44.0,
			740.0,
			455.0
		],
		"bglocked": 0,
		"openinpresentation": 0,
		"default_fontsize": 12.0,
		"default_fontface": 0,
		"default_fontname": "Arial",
		"gridonopen": 0,
		"gridsize": [
			15.0,
			15.0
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
					"id": "obj-4",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						104.0,
						50.0,
						25.0,
						25.0
					]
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
						104.0,
						98.0,
						104.0,
						22.0
					],
					"text": "j.in 1 @tags video"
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
						104.0,
						336.0,
						111.0,
						22.0
					],
					"text": "j.out 1 @tags video"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-15",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						400.0,
						336.0,
						365.0,
						22.0
					],
					"text": "j.model @description \"Video posterize effect.\" @amenities none"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-36",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						400.0,
						390.0,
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
						104.0,
						390.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-27",
					"linecount": 4,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						400.0,
						98.0,
						300.0,
						62.0
					],
					"text": "j.parameter levels @type decimal @range 1.001 15 @clipmode low @ramp/drive max @ramp/function linear @description \"Amount of levels to flatten color information  towards.\""
				}
			},
			{
				"box": {
					"id": "obj-m13-1",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						104.0,
						142.0,
						270.0,
						22.0
					],
					"outlettype": [
						"",
						""
					],
					"text": "t l l"
				}
			},
			{
				"box": {
					"id": "obj-m13-2",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						104.0,
						292.0,
						270.0,
						22.0
					],
					"outlettype": [
						"jit_gl_texture"
					],
					"text": "j.video_controls"
				}
			},
			{
				"box": {
					"id": "obj-m13-3",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						104.0,
						248.0,
						49.0,
						22.0
					],
					"outlettype": [
						"jit_gl_texture",
						""
					],
					"text": "jit.gl.pix",
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 2,
							"revision": 2,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "jit.gen",
						"rect": [
							0.0,
							0.0,
							514.0,
							278.0
						],
						"boxes": [
							{
								"box": {
									"id": "obj-1",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20.0,
										20.0,
										42.0,
										22.0
									],
									"text": "in 1"
								}
							},
							{
								"box": {
									"code": "Param levels(3.);\nc = sample(in1, norm);\nk = levels - 0.00001;\nsteps = levels - 1.;\nout1 = vec(floor(c.x * k) / steps, floor(c.y * k) / steps, floor(c.z * k) / steps, 1.);",
									"fontface": 0,
									"fontname": "<Monospaced>",
									"fontsize": 12.0,
									"id": "obj-3",
									"maxclass": "codebox",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20.0,
										64.0,
										440.0,
										150.0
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
										20.0,
										236.0,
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
									"destination": [
										"obj-3",
										0
									],
									"source": [
										"obj-1",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-4",
										0
									],
									"source": [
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
					"id": "obj-m13-4",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						104.0,
						20.0,
						41.0,
						22.0
					],
					"text": "Inputs"
				}
			},
			{
				"box": {
					"id": "obj-m13-5",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						400.0,
						68.0,
						65.0,
						22.0
					],
					"text": "Parameter"
				}
			},
			{
				"box": {
					"id": "obj-m13-6",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						400.0,
						182.0,
						124.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "prepend param levels"
				}
			},
			{
				"box": {
					"id": "obj-m13-7",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						142.0,
						68.0,
						22.0
					],
					"text": "Processing"
				}
			},
			{
				"box": {
					"id": "obj-m13-8",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						336.0,
						45.0,
						22.0
					],
					"text": "Output"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"obj-15",
						0
					],
					"destination": [
						"obj-36",
						0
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
						"obj-1004",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1001",
						0
					],
					"destination": [
						"obj-7",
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
						"obj-m13-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-1",
						1
					],
					"destination": [
						"obj-m13-2",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-2",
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
						"obj-m13-1",
						0
					],
					"destination": [
						"obj-m13-3",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-3",
						0
					],
					"destination": [
						"obj-m13-2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-27",
						0
					],
					"destination": [
						"obj-m13-6",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-6",
						0
					],
					"destination": [
						"obj-m13-3",
						0
					]
				}
			}
		],
		"dependency_cache": [
			{
				"name": "j.pass.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.receive.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.parameter.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.model.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.in.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.out.mxo",
				"type": "iLaX"
			}
		]
	}
}
