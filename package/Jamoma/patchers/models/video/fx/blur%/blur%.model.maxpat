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
			126.0,
			107.0,
			740.0,
			672.0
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
					"id": "obj-1010",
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
					"id": "obj-1007",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						104.0,
						553.0,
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
					"id": "obj-25",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						400.0,
						553.0,
						300.0,
						35.5
					],
					"text": "j.model @description \"Blur the image using the jit.fastblur algorithm.\" @amenities none",
					"varname": "j.model"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-8",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						400.0,
						607.0,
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
						607.0,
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
						98.0,
						300.0,
						49.0
					],
					"text": "j.parameter center @type decimal @ramp/drive max @clipmode none @range 0. 1. @description \"Weight of center cell\"",
					"varname": "center"
				}
			},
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
						400.0,
						328.0,
						300.0,
						49.0
					],
					"text": "j.parameter ripple @type decimal @ramp/drive max @clipmode none @range -1. 1. @description \"Scaling applied to outer ringing cells\"",
					"varname": "ripple"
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
						400.0,
						213.0,
						300.0,
						49.0
					],
					"text": "j.parameter ring @type decimal @ramp/drive max @clipmode none @range 0. 1. @description \"Weight of cells adjoining the center\"",
					"varname": "ring"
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
						509.0,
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
						465.0,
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
									"code": "Param center(0.);\nParam ring(22.);\nParam ripple(11.);\nw1 = ring;\nw2 = w1 * ripple;\nw3 = w2 * ripple;\ntotal = center + 2. * (w1 + w2 + w3);\ntx = 1. / dim.x;\na = center * sample(in1, norm);\na += w1 * (sample(in1, norm + vec(tx, 0.)) + sample(in1, norm - vec(tx, 0.)));\na += w2 * (sample(in1, norm + vec(2. * tx, 0.)) + sample(in1, norm - vec(2. * tx, 0.)));\na += w3 * (sample(in1, norm + vec(3. * tx, 0.)) + sample(in1, norm - vec(3. * tx, 0.)));\nc = sample(in1, norm);\nif (abs(total) > 0.000001) c = a / total;\nout1 = vec(c.x, c.y, c.z, 1.);",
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
						169.0,
						127.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "prepend param center"
				}
			},
			{
				"box": {
					"id": "obj-m13-7",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						400.0,
						284.0,
						113.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "prepend param ring"
				}
			},
			{
				"box": {
					"id": "obj-m13-8",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						400.0,
						399.0,
						123.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "prepend param ripple"
				}
			},
			{
				"box": {
					"id": "obj-m13-9",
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
					"id": "obj-m13-10",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						553.0,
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
						"obj-25",
						0
					],
					"destination": [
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
						"obj-1010",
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
						"obj-6",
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
						"obj-1007",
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
						"obj-1004",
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
			},
			{
				"patchline": {
					"source": [
						"obj-1022",
						0
					],
					"destination": [
						"obj-m13-7",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-7",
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
						"obj-1021",
						0
					],
					"destination": [
						"obj-m13-8",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-8",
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
