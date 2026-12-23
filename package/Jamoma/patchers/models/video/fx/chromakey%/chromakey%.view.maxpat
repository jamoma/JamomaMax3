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
			555.0,
			53.0,
			964.0,
			646.0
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
					"id": "obj-63",
					"background": 1,
					"maxclass": "j.ui",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						0.0,
						0.0,
						300.0,
						140.0
					],
					"presentation": 1,
					"presentation_rect": [
						0.0,
						0.0,
						300.0,
						140.0
					],
					"text": "/chromakey%"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-17",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						346.0,
						50.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						26.0,
						114.0,
						50.0,
						19.0
					],
					"text": "preview"
				}
			},
			{
				"box": {
					"id": "obj-15",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						20.0,
						374.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						4.0,
						113.0,
						20.0,
						20.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-3",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						54.0,
						374.0,
						103.0,
						22.0
					],
					"text": "j.receive video/in.1"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-5",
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
						780.0,
						608.0,
						104.0,
						22.0
					],
					"text": "j.remote key/color",
					"varname": "key/blue[1]"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-2",
					"maxclass": "newobj",
					"numinlets": 11,
					"numoutlets": 11,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						200.0,
						574.0,
						599.0,
						22.0
					],
					"text": "j.list2parameter 3"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-1",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20.0,
						418.0,
						53.0,
						22.0
					],
					"text": "gate"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-23",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"float",
						"float",
						"float"
					],
					"patching_rect": [
						200.0,
						474.0,
						135.0,
						22.0
					],
					"text": "unpack 0. 0. 0."
				}
			},
			{
				"box": {
					"id": "obj-25",
					"patching_rect": [
						406.0,
						248.0,
						35.0,
						22.0
					],
					"varname": "minkey",
					"annotation": "minkey of the chromakey",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"presentation": 1,
					"presentation_rect": [
						4.0,
						53.0,
						144.0,
						15.0
					],
					"text": "minimum",
					"range": [
						0.0,
						10.0
					],
					"defaultvalue": 0.0
				}
			},
			{
				"box": {
					"annotation": "alpha of the chromakey",
					"id": "obj-26",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						677.0,
						248.0,
						15.0,
						15.0
					],
					"presentation": 1,
					"presentation_rect": [
						52.0,
						92.0,
						15.0,
						15.0
					],
					"varname": "alphaignore"
				}
			},
			{
				"box": {
					"id": "obj-27",
					"patching_rect": [
						316.0,
						540.0,
						28.0,
						22.0
					],
					"varname": "B",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"presentation": 1,
					"presentation_rect": [
						152.0,
						53.0,
						144.0,
						15.0
					],
					"text": "blue",
					"range": [
						0.0,
						1.0
					],
					"defaultvalue": 0.0,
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
					"id": "obj-28",
					"patching_rect": [
						258.0,
						540.0,
						29.0,
						22.0
					],
					"varname": "G",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"presentation": 1,
					"presentation_rect": [
						152.0,
						36.0,
						144.0,
						15.0
					],
					"text": "green",
					"range": [
						0.0,
						1.0
					],
					"defaultvalue": 0.0,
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
					"id": "obj-29",
					"patching_rect": [
						200.0,
						540.0,
						29.0,
						22.0
					],
					"varname": "R",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"presentation": 1,
					"presentation_rect": [
						152.0,
						19.0,
						144.0,
						15.0
					],
					"text": "red",
					"range": [
						0.0,
						1.0
					],
					"defaultvalue": 0.0,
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
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-33",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						677.0,
						204.0,
						46.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						4.0,
						90.0,
						46.0,
						19.0
					],
					"text": "Alpha :"
				}
			},
			{
				"box": {
					"id": "obj-35",
					"patching_rect": [
						540.0,
						248.0,
						35.0,
						22.0
					],
					"varname": "maxkey",
					"annotation": "maxkey of the chromakey",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"presentation": 1,
					"presentation_rect": [
						4.0,
						70.0,
						144.0,
						15.0
					],
					"text": "maximum",
					"range": [
						0.0,
						10.0
					],
					"defaultvalue": 1.0
				}
			},
			{
				"box": {
					"id": "obj-38",
					"patching_rect": [
						291.0,
						248.0,
						35.0,
						22.0
					],
					"varname": "fade",
					"annotation": "fade of the chromakey",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"presentation": 1,
					"presentation_rect": [
						4.0,
						36.0,
						144.0,
						15.0
					],
					"text": "fade",
					"range": [
						0.0,
						10.0
					],
					"defaultvalue": 0.1
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-40",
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
						677.0,
						282.0,
						118.0,
						22.0
					],
					"text": "j.remote alphaignore",
					"varname": "alpha"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-42",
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
						282.0,
						101.0,
						22.0
					],
					"text": "j.remote key/max",
					"varname": "maxkey[1]"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-44",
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
						406.0,
						282.0,
						98.0,
						22.0
					],
					"text": "j.remote key/min",
					"varname": "minkey[1]"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-46",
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
						291.0,
						282.0,
						79.0,
						22.0
					],
					"text": "j.remote fade",
					"varname": "fade[1]"
				}
			},
			{
				"box": {
					"annotation": "Chroma keying color (RGB in the range 0-1).",
					"id": "obj-47",
					"maxclass": "swatch",
					"numinlets": 3,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 0,
					"patching_rect": [
						200.0,
						388.0,
						32.0,
						24.0
					],
					"presentation": 1,
					"presentation_rect": [
						152.0,
						72.0,
						144.0,
						62.0
					],
					"varname": "color"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-52",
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
						150.0,
						282.0,
						105.0,
						22.0
					],
					"text": "j.remote tolerance",
					"varname": "tolerance"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-54",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						248.0,
						40.0,
						22.0
					],
					"text": "j.view",
					"varname": "j.model"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-60",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						292.0,
						21.0,
						21.0
					]
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-61",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20.0,
						204.0,
						21.0,
						21.0
					]
				}
			},
			{
				"box": {
					"id": "obj-62",
					"patching_rect": [
						150.0,
						248.0,
						35.0,
						22.0
					],
					"varname": "tol",
					"annotation": "Tolerance of the chromakey",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"presentation": 1,
					"presentation_rect": [
						4.0,
						19.0,
						144.0,
						15.0
					],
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
					"id": "obj-48",
					"maxclass": "suckah",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						200.0,
						346.0,
						28.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						84.0,
						90.0,
						60.0,
						45.0
					]
				}
			},
			{
				"box": {
					"id": "obj-4",
					"idlemouse": 1,
					"maxclass": "jit.pwindow",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						546.0,
						56.0,
						48.0
					],
					"presentation": 1,
					"presentation_rect": [
						84.0,
						90.0,
						60.0,
						45.0
					],
					"varname": "pik"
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
						20.0,
						502.0,
						139.5,
						22.0
					],
					"text": "jit.matrix @adapt 1"
				}
			},
			{
				"box": {
					"id": "sub-to_swatch",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"patching_rect": [
						244.0,
						356.0,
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
					"id": "obj-gate",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						200.0,
						420.0,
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
						"obj-1",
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
						"obj-27",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-2",
						2
					],
					"midpoints": [
						325.5,
						646.0,
						908.0,
						646.0,
						908.0,
						534.0,
						325.5,
						534.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-28",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-2",
						1
					],
					"midpoints": [
						267.5,
						656.0,
						920.0,
						656.0,
						920.0,
						526.0,
						267.5,
						526.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-29",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-2",
						0
					],
					"midpoints": [
						209.5,
						666.0,
						932.0,
						666.0,
						932.0,
						518.0,
						209.5,
						518.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-5",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-2",
						10
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-27",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-23",
						2
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-28",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-23",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-29",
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
						"obj-44",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-25",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-40",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-26",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-2",
						2
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-27",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-2",
						1
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-28",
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
						"obj-29",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-1",
						1
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-3",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-42",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-35",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-46",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-26",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-40",
						0
					],
					"midpoints": [
						686.5,
						314.0,
						807.0,
						314.0,
						807.0,
						238.0,
						686.5,
						238.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-35",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-42",
						0
					],
					"midpoints": [
						549.5,
						314.0,
						653.0,
						314.0,
						653.0,
						238.0,
						549.5,
						238.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-25",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-44",
						0
					],
					"midpoints": [
						415.5,
						314.0,
						516.0,
						314.0,
						516.0,
						238.0,
						415.5,
						238.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-38",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-46",
						0
					],
					"midpoints": [
						300.5,
						314.0,
						382.0,
						314.0,
						382.0,
						238.0,
						300.5,
						238.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-47",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-48",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-2",
						10
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-5",
						0
					],
					"midpoints": [
						789.5,
						638.0,
						896.0,
						638.0,
						896.0,
						564.0,
						789.5,
						564.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-62",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-52",
						0
					],
					"midpoints": [
						159.5,
						314.0,
						267.0,
						314.0,
						267.0,
						238.0,
						159.5,
						238.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-60",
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
						"obj-54",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-61",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-52",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-62",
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
						"obj-5",
						1
					],
					"destination": [
						"sub-to_swatch",
						1
					],
					"midpoints": [
						817.8333333333334,
						646.0,
						915.0,
						646.0,
						915.0,
						348.0,
						328.5,
						348.0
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
					],
					"midpoints": [
						253.5,
						382.0,
						240.0,
						382.0,
						240.0,
						414.0,
						209.5,
						414.0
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
						"obj-47",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-47",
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
						"obj-23",
						0
					]
				}
			}
		]
	}
}