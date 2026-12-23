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
			90.0,
			237.0,
			740.0,
			481.0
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
					"id": "obj-3",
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
						362.0,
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
					"id": "obj-19",
					"linecount": 3,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						400.0,
						362.0,
						312.0,
						49.0
					],
					"text": "j.model @tags video @description \"Create a Motion-Blur type of effect by using a brightness-based envelope follower\" @amenities none",
					"varname": "j.model"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-20",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						400.0,
						416.0,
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
						104.0,
						416.0,
						25.0,
						25.0
					]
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
						318.0,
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
						186.0,
						61.0,
						22.0
					],
					"outlettype": [
						"",
						""
					],
					"text": "j.fx_ready"
				}
			},
			{
				"box": {
					"id": "obj-m13-4",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						104.0,
						274.0,
						58.0,
						22.0
					],
					"outlettype": [
						"jit_gl_texture",
						""
					],
					"text": "jit.fx.slide"
				}
			},
			{
				"box": {
					"id": "obj-m13-5",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						228.0,
						230.0,
						73.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "p parameter",
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 6,
							"minor": 1,
							"revision": 7,
							"architecture": "x86"
						},
						"classnamespace": "box",
						"rect": [
							100.0,
							100.0,
							756.0,
							301.0
						],
						"default_fontsize": 12.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 0,
						"gridsize": [
							5.0,
							5.0
						],
						"gridsnaponopen": 0,
						"boxes": [
							{
								"box": {
									"id": "obj-1",
									"maxclass": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										20.0,
										25.0,
										25.0
									],
									"outlettype": [
										""
									],
									"comment": "bang: send every value"
								}
							},
							{
								"box": {
									"id": "obj-2",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20.0,
										236.0,
										25.0,
										25.0
									],
									"comment": "messages for the effect"
								}
							},
							{
								"box": {
									"id": "obj-3",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [
										20.0,
										64.0,
										394.0,
										22.0
									],
									"outlettype": [
										"",
										""
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-4",
									"linecount": 4,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20.0,
										108.0,
										330.0,
										62.0
									],
									"text": "j.parameter slide/down @type decimal @ramp/drive max @clipmode low @range 1 100 @description \"The slide down factor - meaning how quickly (in frames) colors move from bright to dark\"",
									"varname": "slide_down"
								}
							},
							{
								"box": {
									"id": "obj-5",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										192.0,
										116.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "prepend slide_down"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-6",
									"linecount": 4,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										386.0,
										108.0,
										330.0,
										62.0
									],
									"text": "j.parameter slide/up @type decimal @ramp/drive max @clipmode low @range 1 100 @description \"The slide up factor - meaning how quickly (in frames) colors move from dark up to bright\"",
									"varname": "slide_up"
								}
							},
							{
								"box": {
									"id": "obj-7",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										386.0,
										192.0,
										101.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "prepend slide_up"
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
										"obj-3",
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
										"obj-4",
										0
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-6",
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
										"obj-5",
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
										"obj-7",
										0
									],
									"destination": [
										"obj-2",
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
					"id": "obj-m13-6",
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
						362.0,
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
						"obj-19",
						0
					],
					"destination": [
						"obj-20",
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
						"obj-m13-4",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-3",
						1
					],
					"destination": [
						"obj-m13-5",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-5",
						0
					],
					"destination": [
						"obj-m13-4",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-4",
						0
					],
					"destination": [
						"obj-m13-2",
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
