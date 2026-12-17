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
			611.0,
			506.0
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
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-17",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						96.0,
						274.0,
						50.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						224.5,
						28.0,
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
						62.0,
						274.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						204.5,
						28.0,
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
						62.0,
						228.0,
						103.0,
						19.0
					],
					"text": "j.receive data/in.1"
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
						505.0,
						407.0,
						104.0,
						19.0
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
						296.0,
						407.0,
						154.0,
						19.0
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
						62.0,
						316.0,
						96.0,
						19.0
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
						296.0,
						284.0,
						93.0,
						19.0
					],
					"text": "unpack 0. 0. 0."
				}
			},
			{
				"box": {
					"annotation": "minkey of the chromakey",
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-25",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						486.0,
						142.0,
						35.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						78.0,
						67.0,
						35.0,
						19.0
					],
					"triangle": 0,
					"triscale": 0.9,
					"varname": "minkey"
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
						489.0,
						224.0,
						15.0,
						15.0
					],
					"presentation": 1,
					"presentation_rect": [
						78.0,
						109.0,
						15.0,
						15.0
					],
					"varname": "alphaignore"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-27",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						445.0,
						366.0,
						28.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						259.0,
						78.0,
						33.0,
						19.0
					],
					"triangle": 0,
					"triscale": 0.9,
					"varname": "B"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-28",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						371.0,
						366.0,
						29.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						198.0,
						78.0,
						34.0,
						19.0
					],
					"triangle": 0,
					"triscale": 0.9,
					"varname": "G"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-29",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						296.0,
						366.0,
						29.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						148.0,
						78.0,
						34.0,
						19.0
					],
					"triangle": 0,
					"triscale": 0.9,
					"varname": "R"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-30",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						414.0,
						366.0,
						17.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						243.0,
						77.0,
						17.0,
						19.0
					],
					"text": "B"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-31",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						339.0,
						366.0,
						18.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						182.0,
						78.0,
						18.0,
						19.0
					],
					"text": "G"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-32",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						265.0,
						366.0,
						17.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						129.0,
						78.0,
						17.0,
						19.0
					],
					"text": "R"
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
						402.0,
						224.0,
						46.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						11.0,
						108.0,
						46.0,
						19.0
					],
					"text": "Alpha :"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-34",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						402.0,
						183.0,
						67.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						11.0,
						88.0,
						67.0,
						19.0
					],
					"text": "Maximum :"
				}
			},
			{
				"box": {
					"annotation": "maxkey of the chromakey",
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-35",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						488.0,
						183.0,
						35.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						78.0,
						87.0,
						35.0,
						19.0
					],
					"triangle": 0,
					"triscale": 0.9,
					"varname": "maxkey"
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
						399.0,
						142.0,
						64.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						11.0,
						68.0,
						64.0,
						19.0
					],
					"text": "Minimum :"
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
						399.0,
						101.0,
						43.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						11.0,
						48.0,
						43.0,
						19.0
					],
					"text": "Fade :"
				}
			},
			{
				"box": {
					"annotation": "fade of the chromakey",
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-38",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						486.0,
						101.0,
						35.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						78.0,
						47.0,
						35.0,
						19.0
					],
					"triangle": 0,
					"triscale": 0.9,
					"varname": "fade"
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
						538.0,
						224.0,
						118.0,
						19.0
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
						537.0,
						183.0,
						101.0,
						19.0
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
						537.0,
						142.0,
						98.0,
						19.0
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
						539.0,
						101.0,
						79.0,
						19.0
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
						216.0,
						251.0,
						32.0,
						24.0
					],
					"presentation": 1,
					"presentation_rect": [
						131.0,
						99.0,
						161.0,
						33.0
					],
					"varname": "color"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-50",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						396.0,
						60.0,
						69.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						11.0,
						28.0,
						69.0,
						19.0
					],
					"text": "Tolerance :"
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
						532.0,
						19.0,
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
					"id": "obj-54",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						8.0,
						274.0,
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
					"id": "obj-60",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						8.0,
						357.0,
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
						8.0,
						240.0,
						21.0,
						21.0
					]
				}
			},
			{
				"box": {
					"annotation": "Tolerance of the chromakey",
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-62",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						482.0,
						19.0,
						35.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						78.0,
						27.0,
						35.0,
						19.0
					],
					"triangle": 0,
					"triscale": 0.9,
					"varname": "tol"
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
						216.0,
						209.0,
						28.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						130.0,
						29.0,
						57.0,
						42.0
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
						62.0,
						357.0,
						56.0,
						48.0
					],
					"presentation": 1,
					"presentation_rect": [
						130.0,
						28.0,
						60.0,
						45.0
					],
					"varname": "pik"
				}
			},
			{
				"box": {
					"id": "obj-63",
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
					"id": "obj-m11-1",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						670.0,
						694.0,
						139.5,
						22.0
					],
					"text": "jit.matrix @adapt 1"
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
					"midpoints": [
						332.5,
						439.0,
						249.0,
						439.0,
						249.0,
						339.0,
						454.5,
						339.0
					],
					"source": [
						"obj-2",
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
					"midpoints": [
						319.0,
						436.0,
						253.0,
						436.0,
						253.0,
						342.0,
						380.5,
						342.0
					],
					"source": [
						"obj-2",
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
					"midpoints": [
						305.5,
						433.0,
						257.0,
						433.0,
						257.0,
						359.0,
						305.5,
						359.0
					],
					"source": [
						"obj-2",
						0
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
					"midpoints": [
						71.5,
						263.0,
						162.5,
						263.0
					],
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
						"obj-47",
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
					"midpoints": [
						225.5,
						237.0,
						225.5,
						237.0
					],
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
					"midpoints": [
						542.833344,
						454.0,
						204.0,
						454.0,
						204.0,
						242.0,
						225.5,
						242.0
					],
					"source": [
						"obj-5",
						1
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
			}
		]
	}
}