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
						20.0,
						374.0,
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
						568.0,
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
						534.0,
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
						434.0,
						135.0,
						22.0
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
						406.0,
						248.0,
						35.0,
						22.0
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
						677.0,
						248.0,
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
						316.0,
						500.0,
						28.0,
						22.0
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
						258.0,
						500.0,
						29.0,
						22.0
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
						200.0,
						500.0,
						29.0,
						22.0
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
						291.0,
						501.0,
						17.0,
						20.0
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
						232.0,
						501.0,
						18.0,
						20.0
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
						175.0,
						501.0,
						17.0,
						20.0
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
						677.0,
						204.0,
						46.0,
						20.0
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
						540.0,
						204.0,
						67.0,
						20.0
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
						540.0,
						248.0,
						35.0,
						22.0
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
						406.0,
						204.0,
						64.0,
						20.0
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
						291.0,
						204.0,
						43.0,
						20.0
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
						291.0,
						248.0,
						35.0,
						22.0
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
					"compatibility": 1,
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
						150.0,
						204.0,
						69.0,
						20.0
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
						150.0,
						248.0,
						35.0,
						22.0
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
						200.0,
						346.0,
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
						20.0,
						506.0,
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
						462.0,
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
					"source": [
						"obj-2",
						2
					],
					"midpoints": [
						325.5,
						606.0,
						908.0,
						606.0,
						908.0,
						494.0,
						325.5,
						494.0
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
						616.0,
						920.0,
						616.0,
						920.0,
						486.0,
						267.5,
						486.0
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
						626.0,
						932.0,
						626.0,
						932.0,
						478.0,
						209.5,
						478.0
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
						598.0,
						896.0,
						598.0,
						896.0,
						524.0,
						789.5,
						524.0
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
						"obj-5",
						1
					],
					"midpoints": [
						817.8333333333334,
						594.0,
						944.0,
						594.0,
						944.0,
						378.0,
						209.5,
						378.0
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
			}
		]
	}
}