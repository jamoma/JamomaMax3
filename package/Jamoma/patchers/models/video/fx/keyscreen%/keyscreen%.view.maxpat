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
			851.0,
			564.0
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
					"id": "obj-42",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						350.0,
						918.0,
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
						666.0,
						780.0,
						157.0,
						67.0
					],
					"text": "ideally, this should be done dynamically by changing the j.receive address (eg with sprintf data/in.%i), but that crashes"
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
						636.0,
						739.0,
						103.0,
						19.0
					],
					"text": "j.receive data/in.2"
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
						609.0,
						698.0,
						103.0,
						19.0
					],
					"text": "j.receive data/in.2"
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
						479.0,
						780.0,
						100.0,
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
						582.0,
						657.0,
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
					"frgb": 0.0,
					"id": "obj-3",
					"linecount": 2,
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						497.0,
						824.0,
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
						399.0,
						877.0,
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
					"id": "obj-5",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						399.0,
						781.0,
						61.0,
						19.0
					],
					"text": "pvar pik 2"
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
						399.0,
						822.0,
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
						443.0,
						162.0,
						59.0,
						43.0
					],
					"presentation": 1,
					"presentation_rect": [
						131.0,
						22.0,
						59.0,
						43.0
					],
					"varname": "pik"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-11",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						421.0,
						739.0,
						54.0,
						19.0
					],
					"text": "pvar key"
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
						765.0,
						590.0,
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
						765.0,
						468.0,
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
						766.0,
						339.0,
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
						903.0,
						628.0,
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
						903.0,
						499.0,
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
						902.0,
						409.0,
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
					"id": "obj-23",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						596.0,
						579.0,
						43.0,
						19.0
					],
					"text": "pvar B"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-24",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						479.0,
						579.0,
						45.0,
						19.0
					],
					"text": "pvar G"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-25",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						421.0,
						579.0,
						44.0,
						19.0
					],
					"text": "pvar R"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-26",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						421.0,
						456.0,
						61.0,
						19.0
					],
					"text": "pvar color"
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
						421.0,
						538.0,
						93.0,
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
						421.0,
						497.0,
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
						905.0,
						17.0,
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
					"annotation": "blue level of the chromakey",
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-30",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						904.0,
						587.0,
						27.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						229.0,
						68.0,
						27.0,
						19.0
					],
					"triangle": 0,
					"triscale": 0.9,
					"varname": "B"
				}
			},
			{
				"box": {
					"annotation": "green level of the chromakey",
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-31",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						904.0,
						458.0,
						29.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						188.0,
						68.0,
						29.0,
						19.0
					],
					"triangle": 0,
					"triscale": 0.9,
					"varname": "G"
				}
			},
			{
				"box": {
					"annotation": "red level of the chromakey",
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-32",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						903.0,
						368.0,
						31.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						145.0,
						68.0,
						31.0,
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
					"id": "obj-33",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						623.0,
						298.0,
						17.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						215.5,
						68.0,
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
					"id": "obj-34",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						582.0,
						298.0,
						18.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						173.5,
						68.0,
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
					"id": "obj-35",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						445.0,
						298.0,
						17.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						131.453079,
						68.0,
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
					"id": "obj-36",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						0.0,
						366.0,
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
						314.0,
						325.0,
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
						0.0,
						284.0,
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
						0.0,
						243.0,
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
						902.0,
						242.0,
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
						766.0,
						632.0,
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
						764.0,
						509.0,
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
						765.0,
						381.0,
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
						445.0,
						339.0,
						123.0,
						34.0
					],
					"presentation": 1,
					"presentation_rect": [
						132.0,
						88.0,
						123.0,
						34.0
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
						443.0,
						227.0,
						62.0,
						41.0
					],
					"presentation": 1,
					"presentation_rect": [
						130.0,
						21.0,
						62.0,
						45.077705
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-52",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						314.0,
						163.0,
						69.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						1.0,
						21.0,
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
						765.0,
						242.0,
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
						320.0,
						509.0,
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
						320.0,
						601.0,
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
						320.0,
						453.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"annotation": "Tolerance of the chromakey",
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-66",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						765.0,
						17.0,
						35.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						69.0,
						21.5,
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
					"id": "obj-67",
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
						"obj-9",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-11",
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
					"midpoints": [
						912.5,
						658.0,
						889.0,
						658.0,
						889.0,
						584.0,
						913.5,
						584.0
					],
					"source": [
						"obj-17",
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
					"disabled": 0,
					"hidden": 0,
					"midpoints": [
						912.5,
						546.0,
						889.0,
						546.0,
						889.0,
						454.0,
						913.5,
						454.0
					],
					"source": [
						"obj-19",
						0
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
					"midpoints": [
						911.5,
						439.0,
						888.0,
						439.0,
						888.0,
						345.0,
						912.5,
						345.0
					],
					"source": [
						"obj-21",
						0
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
						"obj-26",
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
						"obj-27",
						2
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-24",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-27",
						1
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
						"obj-27",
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
						"obj-5",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"midpoints": [
						408.5,
						900.0,
						387.0,
						900.0,
						387.0,
						763.0,
						408.5,
						763.0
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
						"obj-29",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"midpoints": [
						911.5,
						297.0,
						888.0,
						297.0,
						888.0,
						12.0,
						914.0,
						12.0
					],
					"source": [
						"obj-41",
						0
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
					"midpoints": [
						775.5,
						664.0,
						752.0,
						664.0,
						752.0,
						587.0,
						774.5,
						587.0
					],
					"source": [
						"obj-43",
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
					"midpoints": [
						773.5,
						557.0,
						750.0,
						557.0,
						750.0,
						465.0,
						774.5,
						465.0
					],
					"source": [
						"obj-45",
						0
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
					"midpoints": [
						774.5,
						444.0,
						750.0,
						444.0,
						750.0,
						332.0,
						775.5,
						332.0
					],
					"source": [
						"obj-47",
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
						"obj-5",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-49",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"midpoints": [
						452.5,
						334.0,
						454.5,
						334.0
					],
					"source": [
						"obj-50",
						0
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
					"midpoints": [
						774.5,
						296.0,
						750.0,
						296.0,
						750.0,
						14.0,
						774.5,
						14.0
					],
					"source": [
						"obj-54",
						0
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
