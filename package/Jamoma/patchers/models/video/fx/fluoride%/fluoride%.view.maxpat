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
			95.0,
			77.0,
			683.0,
			540.0
		],
		"bglocked": 0,
		"openinpresentation": 1,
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
					"id": "obj-34",
					"maxclass": "j.ui",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"presentation": 1,
					"presentation_rect": [
						0.0,
						0.0,
						300.0,
						70.0
					],
					"text": "/noModelAddress",
					"background": 1,
					"patching_rect": [
						0.0,
						0.0,
						300.0,
						70.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-65",
					"linecount": 3,
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						560.0,
						392.0,
						150.0,
						34.0
					],
					"text": "@dataspace color @unit rgb"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-58",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						193.0,
						535.0,
						54.0,
						19.0
					],
					"text": "zl slice 3"
				}
			},
			{
				"box": {
					"id": "obj-7",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						448.0,
						324.0,
						55.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						152.0,
						53.0,
						144.0,
						15.0
					],
					"fontsize": 10.0,
					"text": "glow blue",
					"range": [
						0.0,
						1.0
					],
					"defaultvalue": 0.660161,
					"fgcolor": [
						0.29,
						0.5,
						0.88,
						0.45
					],
					"knobcolor": [
						0.3,
						0.54,
						0.96,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-8",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						368.0,
						324.0,
						55.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						152.0,
						36.0,
						144.0,
						15.0
					],
					"fontsize": 10.0,
					"text": "glow green",
					"range": [
						0.0,
						1.0
					],
					"defaultvalue": 1.0,
					"fgcolor": [
						0.29,
						0.68,
						0.33,
						0.45
					],
					"knobcolor": [
						0.24,
						0.66,
						0.3,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-9",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						288.0,
						324.0,
						55.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						152.0,
						19.0,
						144.0,
						15.0
					],
					"fontsize": 10.0,
					"text": "glow red",
					"range": [
						0.0,
						1.0
					],
					"defaultvalue": 0.003922,
					"fgcolor": [
						0.85,
						0.29,
						0.29,
						0.45
					],
					"knobcolor": [
						0.93,
						0.33,
						0.33,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-12",
					"maxclass": "swatch",
					"numinlets": 3,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 0,
					"patching_rect": [
						268.0,
						452.0,
						60.0,
						24.0
					],
					"presentation": 1,
					"presentation_rect": [
						114.0,
						44.0,
						34.0,
						24.0
					]
				}
			},
			{
				"box": {
					"disabled": [
						0
					],
					"id": "obj-13",
					"itemtype": 1,
					"maxclass": "radiogroup",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						180.0,
						100.0,
						19.0,
						18.0
					],
					"presentation": 1,
					"presentation_rect": [
						4.0,
						51.0,
						18.0,
						18.0
					],
					"size": 1,
					"values": [
						0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-14",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						207.0,
						100.0,
						66.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						23.0,
						50.0,
						66.0,
						19.0
					],
					"text": "per colour"
				}
			},
			{
				"box": {
					"id": "obj-15",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						360.0,
						100.0,
						100.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						4.0,
						19.0,
						144.0,
						15.0
					],
					"fontsize": 10.0,
					"text": "luminance",
					"range": [
						0.0,
						1.0
					],
					"defaultvalue": 0.63
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-16",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						180.0,
						140.0,
						85.0,
						19.0
					],
					"text": "j.remote mode",
					"varname": "mode"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-17",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						420.0,
						555.0,
						80.0,
						19.0
					],
					"text": "j.remote glow",
					"varname": "glow"
				}
			},
			{
				"box": {
					"id": "obj-20",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						540.0,
						100.0,
						100.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						4.0,
						36.0,
						108.0,
						15.0
					],
					"fontsize": 10.0,
					"text": "tolerance",
					"range": [
						0.0,
						1.0
					],
					"defaultvalue": 0.4
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-21",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						360.0,
						140.0,
						108.0,
						19.0
					],
					"text": "j.remote luminance",
					"varname": "lum"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-22",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						540.0,
						140.0,
						103.0,
						19.0
					],
					"text": "j.remote tolerance",
					"varname": "tol"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-23",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						25.0,
						144.0,
						40.0,
						19.0
					],
					"text": "j.view",
					"varname": "j.model"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-31",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						25.0,
						188.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-32",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						25.0,
						100.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"id": "sub-show_color",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						193.0,
						280.0,
						254.0,
						22.0
					],
					"text": "p show_color",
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
							440.0,
							270.0
						],
						"gridsize": [
							5.0,
							5.0
						],
						"boxes": [
							{
								"box": {
									"id": "in",
									"maxclass": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"index": 1,
									"comment": "colour of the model, for the fields and the swatch",
									"patching_rect": [
										20.0,
										20.0,
										30.0,
										30.0
									],
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "in2",
									"maxclass": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"index": 2,
									"comment": "colour picked in the swatch, for the fields",
									"patching_rect": [
										340.0,
										20.0,
										30.0,
										30.0
									],
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-10",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"float",
										"float",
										"float"
									],
									"patching_rect": [
										100.0,
										116.0,
										259.0,
										19.0
									],
									"text": "unpack 0. 0. 0."
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-66",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20.0,
										116.0,
										70.0,
										19.0
									],
									"text": "prepend set"
								}
							},
							{
								"box": {
									"id": "outs",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"index": 1,
									"comment": "set swatch",
									"patching_rect": [
										20.0,
										210.0,
										30.0,
										30.0
									]
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-38",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										100.0,
										160.0,
										70.0,
										19.0
									],
									"text": "prepend set"
								}
							},
							{
								"box": {
									"id": "out0",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"index": 2,
									"comment": "set red field",
									"patching_rect": [
										100.0,
										210.0,
										30.0,
										30.0
									]
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-39",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										220.0,
										160.0,
										70.0,
										19.0
									],
									"text": "prepend set"
								}
							},
							{
								"box": {
									"id": "out1",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"index": 3,
									"comment": "set green field",
									"patching_rect": [
										220.0,
										210.0,
										30.0,
										30.0
									]
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-40",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										340.0,
										160.0,
										70.0,
										19.0
									],
									"text": "prepend set"
								}
							},
							{
								"box": {
									"id": "out2",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"index": 4,
									"comment": "set blue field",
									"patching_rect": [
										340.0,
										210.0,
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
										"in",
										0
									],
									"destination": [
										"obj-66",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"in",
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
										"in2",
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
										"obj-66",
										0
									],
									"destination": [
										"outs",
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
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-38",
										0
									],
									"destination": [
										"out0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										1
									],
									"destination": [
										"obj-39",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-39",
										0
									],
									"destination": [
										"out1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										2
									],
									"destination": [
										"obj-40",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"out2",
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
					"id": "sub-to_swatch",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"patching_rect": [
						193.0,
						420.0,
						94.0,
						19.0
					],
					"text": "p to_swatch",
					"fontname": "Arial",
					"fontsize": 12.0,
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
							200.0,
							200.0,
							360.0,
							310.0
						],
						"gridsize": [
							5.0,
							5.0
						],
						"boxes": [
							{
								"box": {
									"id": "in",
									"maxclass": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										20.0,
										30.0,
										30.0
									],
									"comment": "set <red> <green> <blue>",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "in2",
									"maxclass": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										170.0,
										20.0,
										30.0,
										30.0
									],
									"comment": "colour from the sliders",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "pre",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										170.0,
										70.0,
										70.0,
										19.0
									],
									"text": "prepend set",
									"fontname": "Arial",
									"fontsize": 12.0,
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "trig",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 4,
									"patching_rect": [
										20.0,
										110.0,
										300.0,
										19.0
									],
									"text": "t b b l b",
									"fontname": "Arial",
									"fontsize": 12.0,
									"outlettype": [
										"",
										"",
										"",
										""
									]
								}
							},
							{
								"box": {
									"id": "open",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										160.0,
										30.0,
										19.0
									],
									"text": "1",
									"fontname": "Arial",
									"fontsize": 12.0,
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "sat",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										113.7,
										160.0,
										80.0,
										19.0
									],
									"text": "saturation 1.",
									"fontname": "Arial",
									"fontsize": 12.0,
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "close",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										301.0,
										160.0,
										30.0,
										19.0
									],
									"text": "0",
									"fontname": "Arial",
									"fontsize": 12.0,
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "outg",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20.0,
										230.0,
										30.0,
										30.0
									],
									"comment": "gate on the output of the swatch"
								}
							},
							{
								"box": {
									"id": "outs",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										207.3,
										230.0,
										30.0,
										30.0
									],
									"comment": "to the swatch"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"in",
										0
									],
									"destination": [
										"trig",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"in2",
										0
									],
									"destination": [
										"pre",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pre",
										0
									],
									"destination": [
										"trig",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"trig",
										3
									],
									"destination": [
										"close",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"trig",
										2
									],
									"destination": [
										"outs",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"trig",
										1
									],
									"destination": [
										"sat",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"trig",
										0
									],
									"destination": [
										"open",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"open",
										0
									],
									"destination": [
										"outg",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"close",
										0
									],
									"destination": [
										"outg",
										0
									],
									"midpoints": [
										310.5,
										200.0,
										29.5,
										200.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"sat",
										0
									],
									"destination": [
										"outs",
										0
									],
									"midpoints": [
										123.2,
										215.0,
										216.8,
										215.0
									]
								}
							}
						]
					},
					"outlettype": [
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-pak",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 1,
					"patching_rect": [
						273.0,
						390.0,
						174.0,
						19.0
					],
					"text": "pak 0. 0. 0.",
					"fontname": "Arial",
					"fontsize": 12.0,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-gate",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						193.0,
						500.0,
						64.0,
						19.0
					],
					"text": "gate 1 1",
					"fontname": "Arial",
					"fontsize": 12.0,
					"outlettype": [
						""
					]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"destination": [
						"obj-16",
						0
					],
					"disabled": 0,
					"hidden": 0,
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
					"source": [
						"obj-15",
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
						"obj-16",
						0
					],
					"midpoints": [
						189.5,
						165.0,
						164.0,
						165.0,
						164.0,
						92.0,
						189.5,
						92.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-22",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-20",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-15",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-21",
						0
					],
					"midpoints": [
						369.5,
						165.0,
						344.0,
						165.0,
						344.0,
						92.0,
						369.5,
						92.0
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
					"source": [
						"obj-22",
						0
					],
					"midpoints": [
						549.5,
						165.0,
						524.0,
						165.0,
						524.0,
						92.0,
						549.5,
						92.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-31",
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
						"obj-23",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-32",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-17",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-58",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						1
					],
					"destination": [
						"sub-show_color",
						0
					],
					"midpoints": [
						449.833,
						586.0,
						180.0,
						586.0,
						180.0,
						268.0,
						202.5,
						268.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"sub-show_color",
						1
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"sub-show_color",
						2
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
						"sub-show_color",
						3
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
						"obj-9",
						0
					],
					"destination": [
						"obj-pak",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-8",
						0
					],
					"destination": [
						"obj-pak",
						1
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
						"obj-pak",
						2
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-pak",
						0
					],
					"destination": [
						"obj-17",
						0
					],
					"midpoints": [
						282.5,
						415.0,
						429.5,
						415.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-pak",
						0
					],
					"destination": [
						"sub-to_swatch",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"sub-show_color",
						0
					],
					"destination": [
						"sub-to_swatch",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"sub-to_swatch",
						0
					],
					"destination": [
						"obj-gate",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"sub-to_swatch",
						1
					],
					"destination": [
						"obj-12",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-12",
						0
					],
					"destination": [
						"obj-gate",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-gate",
						0
					],
					"destination": [
						"obj-58",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-gate",
						0
					],
					"destination": [
						"sub-show_color",
						1
					],
					"midpoints": [
						202.5,
						527.0,
						530.0,
						527.0,
						530.0,
						268.0,
						437.5,
						268.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"sub-show_color",
						1
					],
					"destination": [
						"obj-pak",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"sub-show_color",
						2
					],
					"destination": [
						"obj-pak",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"sub-show_color",
						3
					],
					"destination": [
						"obj-pak",
						2
					]
				}
			}
		],
		"dependency_cache": [
			{
				"name": "j.ui.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.view.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.remote.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.textslider.mxo",
				"type": "iLaX"
			}
		]
	}
}
