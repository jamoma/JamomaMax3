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
			25.0,
			69.0,
			740.0,
			530.0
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
					"id": "obj-9",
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
					"id": "obj-11",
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
					"id": "obj-7",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						104.0,
						411.0,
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
					"id": "obj-6",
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
						411.0,
						300.0,
						35.5
					],
					"text": "j.model @description \"Change rgb to grayscale image.\" @amenities none"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-5",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						400.0,
						465.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-15",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						104.0,
						465.0,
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
					"text": "j.parameter trackChannel @type string @description \"What color channel to use when converting to gray image.\""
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
						367.0,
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
						323.0,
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
									"code": "Param channel(1.);\nc = sample(in1, norm);\nmx = max(c.x, max(c.y, c.z));\nmn = min(c.x, min(c.y, c.z));\nd = mx - mn;\nl = (mx + mn) * 0.5;\ns = d / max(1. - abs(2. * l - 1.), 0.00001);\nh = 0.;\nif (d > 0.00001) {\n    if (mx == c.x) {\n        h = (c.y - c.z) / d;\n        if (h < 0.) h += 6.;\n    } else if (mx == c.y) {\n        h = (c.z - c.x) / d + 2.;\n    } else {\n        h = (c.x - c.y) / d + 4.;\n    }\n    h = h / 6.;\n}\nv = c.x;\nif (channel == 2.) v = c.y;\nif (channel == 3.) v = c.z;\nif (channel == 4.) v = h;\nif (channel == 5.) v = s;\nif (channel == 6.) v = l;\nif (channel == 7.) v = c.w;\ng = vec(v, v, v, 1.);\nif (channel < 0.5) g = vec(c.x, c.y, c.z, 1.);\nout1 = g;",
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
						257.0,
						135.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "prepend param channel"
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
						169.0,
						94.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "prepend symbol"
				}
			},
			{
				"box": {
					"id": "obj-m13-8",
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"patching_rect": [
						400.0,
						213.0,
						100.0,
						22.0
					],
					"outlettype": [
						"int",
						"",
						""
					],
					"items": [
						"none",
						",",
						"red",
						",",
						"green",
						",",
						"blue",
						",",
						"hue",
						",",
						"saturation",
						",",
						"luminosity",
						",",
						"alpha"
					],
					"parameter_enable": 0,
					"fontname": "Arial",
					"fontsize": 12.0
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
						411.0,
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
						"obj-6",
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
						"obj-9",
						0
					],
					"destination": [
						"obj-11",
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
						"obj-15",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-11",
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
						"obj-7",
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
						"obj-1",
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
			},
			{
				"name": "j.parameter.mxo",
				"type": "iLaX"
			}
		]
	}
}
