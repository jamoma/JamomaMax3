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
			142.0,
			176.0,
			1010.0,
			697.0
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
					"id": "obj-67",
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
					"text": "/noModelAddress"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-42",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						348.0,
						621.0,
						50.0,
						17.0
					],
					"text": "0"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-18",
					"linecount": 5,
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						833.0,
						300.0,
						157.0,
						67.0
					],
					"text": "ideally, this should be done dynamically by changing the j.receive address (eg with sprintf video/in.%i), but that crashes"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-15",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						722.0,
						300.0,
						103.0,
						19.0
					],
					"text": "j.receive video/in.3"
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
						"",
						"",
						""
					],
					"patching_rect": [
						605.0,
						300.0,
						103.0,
						19.0
					],
					"text": "j.receive video/in.2"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-9",
					"maxclass": "newobj",
					"numinlets": 4,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						371.0,
						344.0,
						370.0,
						19.0
					],
					"text": "switch 3"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-1",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						488.0,
						300.0,
						103.0,
						19.0
					],
					"text": "j.receive video/in.1"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-3",
					"linecount": 2,
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						375.0,
						432.0,
						70.0,
						31.0
					],
					"text": "to pick key color"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-4",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						308.0,
						388.0,
						82.0,
						19.0
					],
					"text": "gate 1 0"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-6",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						348.0,
						580.0,
						50.0,
						19.0
					],
					"text": "zl nth 4"
				}
			},
			{
				"box": {
					"id": "obj-7",
					"maxclass": "jit.pwindow",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						308.0,
						432.0,
						59.0,
						43.0
					],
					"presentation": 1,
					"presentation_rect": [
						150.0,
						72.0,
						54.0,
						42.0
					],
					"varname": "pik"
				}
			},
			{
				"box": {
					"annotation": "input used as mask",
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-12",
					"maxclass": "number",
					"mouseup": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						550.0,
						204.0,
						35.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						69.0,
						81.5,
						35.0,
						19.0
					],
					"triangle": 0,
					"triscale": 0.9,
					"varname": "mask"
				}
			},
			{
				"box": {
					"annotation": "input used as target",
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-13",
					"maxclass": "number",
					"mouseup": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						410.0,
						204.0,
						35.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						69.0,
						61.5,
						35.0,
						19.0
					],
					"triangle": 0,
					"triscale": 0.9,
					"varname": "target"
				}
			},
			{
				"box": {
					"annotation": "input used as key",
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-14",
					"maxclass": "number",
					"mouseup": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						290.0,
						204.0,
						35.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						69.0,
						41.5,
						35.0,
						19.0
					],
					"triangle": 0,
					"triscale": 0.9,
					"varname": "key"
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
						870.0,
						731.0,
						101.0,
						19.0
					],
					"text": "j.remote key/blue",
					"varname": "key/blue"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-19",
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
						725.0,
						731.0,
						108.0,
						19.0
					],
					"text": "j.remote key/green",
					"varname": "key/green"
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
						580.0,
						731.0,
						96.0,
						19.0
					],
					"text": "j.remote key/red",
					"varname": "key/red"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-27",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"float",
						"float",
						"float"
					],
					"patching_rect": [
						580.0,
						634.0,
						289.0,
						19.0
					],
					"text": "unpack 0. 0. 0."
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-28",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						580.0,
						590.0,
						84.0,
						19.0
					],
					"text": "vexpr $i1/255."
				}
			},
			{
				"box": {
					"annotation": "keying mode",
					"id": "obj-29",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						670.0,
						204.0,
						15.0,
						15.0
					],
					"presentation": 1,
					"presentation_rect": [
						70.0,
						102.5,
						15.0,
						15.0
					],
					"varname": "alphaignore"
				}
			},
			{
				"box": {
					"id": "obj-30",
					"patching_rect": [
						870.0,
						700.0,
						27.0,
						19.0
					],
					"varname": "B",
					"annotation": "blue level of the chromakey",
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
					"id": "obj-31",
					"patching_rect": [
						725.0,
						700.0,
						29.0,
						19.0
					],
					"varname": "G",
					"annotation": "green level of the chromakey",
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
					"id": "obj-32",
					"patching_rect": [
						580.0,
						700.0,
						31.0,
						19.0
					],
					"varname": "R",
					"annotation": "red level of the chromakey",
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
					"id": "obj-36",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1.0,
						101.0,
						45.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						1.0,
						101.0,
						45.0,
						19.0
					],
					"text": "Mode :"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-37",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1.0,
						82.0,
						44.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						1.0,
						82.0,
						44.0,
						19.0
					],
					"text": "Mask :"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-38",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1.0,
						62.0,
						50.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						1.0,
						62.0,
						50.0,
						19.0
					],
					"text": "Target :"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-39",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1.0,
						41.0,
						36.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						1.0,
						41.0,
						36.0,
						19.0
					],
					"text": "Key :"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-41",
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
						670.0,
						231.0,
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
					"id": "obj-43",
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
						550.0,
						235.0,
						84.0,
						19.0
					],
					"text": "j.remote mask",
					"varname": "mask[1]"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-45",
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
						410.0,
						235.0,
						87.0,
						19.0
					],
					"text": "j.remote target",
					"varname": "target[1]"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-47",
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
						290.0,
						235.0,
						75.0,
						19.0
					],
					"text": "j.remote key",
					"varname": "key[1]"
				}
			},
			{
				"box": {
					"compatibility": 1,
					"id": "obj-49",
					"maxclass": "swatch",
					"numinlets": 3,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 0,
					"patching_rect": [
						580.0,
						494.0,
						123.0,
						34.0
					],
					"presentation": 1,
					"presentation_rect": [
						210.0,
						72.0,
						86.0,
						60.0
					],
					"varname": "color"
				}
			},
			{
				"box": {
					"compatibility": 1,
					"id": "obj-50",
					"maxclass": "suckah",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						580.0,
						390.0,
						62.0,
						41.0
					],
					"presentation": 1,
					"presentation_rect": [
						150.0,
						72.0,
						54.0,
						42.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-54",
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
						235.0,
						105.0,
						19.0
					],
					"text": "j.remote tolerance",
					"varname": "tolerance"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-56",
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
						19.0
					],
					"text": "j.view",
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
						20.0,
						292.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-65",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20.0,
						204.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"id": "obj-66",
					"patching_rect": [
						150.0,
						204.0,
						35.0,
						19.0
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
					"defaultvalue": 0.55
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "sub-to_swatch",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 2,
							"revision": 3,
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
									"comment": "colour picked from the preview",
									"id": "in",
									"index": 1,
									"maxclass": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20.0,
										20.0,
										30.0,
										30.0
									]
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "trig",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 4,
									"outlettype": [
										"bang",
										"bang",
										"",
										"bang"
									],
									"patching_rect": [
										20.0,
										110.0,
										300.0,
										19.0
									],
									"text": "t b b b l"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "open",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20.0,
										160.0,
										30.0,
										19.0
									],
									"text": "1"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "sat",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										207.3,
										160.0,
										80.0,
										19.0
									],
									"text": "saturation 1."
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "close",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										113.7,
										160.0,
										30.0,
										19.0
									],
									"text": "0"
								}
							},
							{
								"box": {
									"comment": "gate on the output of the swatch",
									"id": "outg",
									"index": 1,
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20.0,
										230.0,
										30.0,
										30.0
									]
								}
							},
							{
								"box": {
									"comment": "to the swatch",
									"id": "outs",
									"index": 2,
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										281.0,
										230.0,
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
										"outs",
										0
									],
									"midpoints": [
										310.5,
										140.0,
										300.0,
										140.0,
										300.0,
										210.0,
										290.5,
										210.0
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
										"close",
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
									],
									"midpoints": [
										123.16666666666667,
										140.0,
										216.8,
										140.0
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
										123.2,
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
										216.8,
										215.0,
										290.5,
										215.0
									]
								}
							}
						]
					},
					"patching_rect": [
						580.0,
						440.0,
						108.0,
						19.0
					],
					"text": "p keep_saturated"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-gate",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						535.0,
						544.0,
						64.0,
						19.0
					],
					"text": "gate 1 1"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"destination": [
						"obj-9",
						1
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-9",
						2
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-43",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-12",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-45",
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
						"obj-47",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-14",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-9",
						3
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
						"obj-30",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-17",
						0
					],
					"midpoints": [
						879.5,
						757.0,
						983.0,
						757.0,
						983.0,
						690,
						879.5,
						690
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
						"obj-19",
						0
					],
					"midpoints": [
						734.5,
						757.0,
						845.0,
						757.0,
						845.0,
						690,
						734.5,
						690
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-32",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-21",
						0
					],
					"midpoints": [
						589.5,
						757.0,
						688.0,
						757.0,
						688.0,
						690,
						589.5,
						690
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
						"obj-28",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-41",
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
						"obj-17",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-30",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-19",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-31",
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
						"obj-32",
						0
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
						"obj-41",
						0
					],
					"midpoints": [
						679.5,
						257.0,
						767.0,
						257.0,
						767.0,
						194,
						679.5,
						194
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-12",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-43",
						0
					],
					"midpoints": [
						559.5,
						261.0,
						646.0,
						261.0,
						646.0,
						194,
						559.5,
						194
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
						"obj-45",
						0
					],
					"midpoints": [
						419.5,
						261.0,
						509.0,
						261.0,
						509.0,
						194,
						419.5,
						194
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-14",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-47",
						0
					],
					"midpoints": [
						299.5,
						261.0,
						278,
						261.0,
						278,
						194,
						299.5,
						194
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-66",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-54",
						0
					],
					"midpoints": [
						159.5,
						261.0,
						267.0,
						261.0,
						267.0,
						194,
						159.5,
						194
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
					"destination": [
						"obj-4",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-6",
						0
					],
					"midpoints": [
						357.5,
						610,
						296,
						610,
						296,
						378,
						317.5,
						378
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-42",
						1
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-6",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-56",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-65",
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
						"obj-66",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-4",
						1
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-9",
						0
					],
					"source": [
						"obj-14",
						0
					],
					"midpoints": [
						299.5,
						229.0,
						380.5,
						229.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-7",
						0
					],
					"source": [
						"obj-4",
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
					"source": [
						"obj-7",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-32",
						0
					],
					"source": [
						"obj-27",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-31",
						0
					],
					"source": [
						"obj-27",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-30",
						0
					],
					"source": [
						"obj-27",
						2
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-50",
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
						1
					],
					"destination": [
						"obj-49",
						0
					],
					"midpoints": [
						678.5,
						488.0,
						589.5,
						488.0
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
						589.5,
						465.0,
						544.5,
						465.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-49",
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
						"obj-28",
						0
					],
					"midpoints": [
						544.5,
						573.0,
						589.5,
						573.0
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
				"name": "j.receive.mxo",
				"type": "iLaX"
			}
		]
	}
}
