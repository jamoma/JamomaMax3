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
			61.0,
			44.0,
			732.0,
			261.0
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
					"id": "obj-36",
					"background": 1,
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
					"id": "obj-12",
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
						575.0,
						212.0,
						125.0,
						22.0
					],
					"text": "j.remote monochrome",
					"varname": "monochrome[1]"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-13",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						575.0,
						134.0,
						79.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						190.0,
						35.0,
						79.0,
						19.0
					],
					"text": "monochrome"
				}
			},
			{
				"box": {
					"id": "obj-14",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						575.0,
						178.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						272.0,
						36.0,
						17.0,
						17.0
					]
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
						431.0,
						212.0,
						108.0,
						22.0
					],
					"text": "j.remote saturation",
					"varname": "saturation[1]"
				}
			},
			{
				"box": {
					"id": "obj-17",
					"patching_rect": [
						431.0,
						178.0,
						35.0,
						22.0
					],
					"varname": "saturation",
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
						180.0,
						15.0
					],
					"text": "saturation",
					"range": [
						0.0,
						4.0
					],
					"defaultvalue": 1.0
				}
			},
			{
				"box": {
					"id": "obj-18",
					"patching_rect": [
						297.0,
						178.0,
						35.0,
						22.0
					],
					"varname": "contrast",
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
						180.0,
						15.0
					],
					"text": "contrast",
					"range": [
						0.0,
						4.0
					],
					"defaultvalue": 1.0
				}
			},
			{
				"box": {
					"id": "obj-19",
					"patching_rect": [
						150.0,
						178.0,
						35.0,
						22.0
					],
					"varname": "brightness",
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
						180.0,
						15.0
					],
					"text": "brightness",
					"range": [
						0.0,
						4.0
					],
					"defaultvalue": 1.0
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-25",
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
						297.0,
						212.0,
						98.0,
						22.0
					],
					"text": "j.remote contrast",
					"varname": "contrast[1]"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-26",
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
						212.0,
						111.0,
						22.0
					],
					"text": "j.remote brightness",
					"varname": "brightness[1]"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-33",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						178.0,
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
					"id": "obj-34",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						222.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-35",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20.0,
						134.0,
						25.0,
						25.0
					]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"destination": [
						"obj-14",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-12",
						0
					],
					"midpoints": [
						584.5,
						241.0,
						712.0,
						241.0,
						712.0,
						168.0,
						584.5,
						168.0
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
						"obj-14",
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
						"obj-16",
						0
					],
					"midpoints": [
						440.5,
						241.0,
						551.0,
						241.0,
						551.0,
						168.0,
						440.5,
						168.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-16",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-17",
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
						"obj-18",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-18",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-25",
						0
					],
					"midpoints": [
						306.5,
						241.0,
						407.0,
						241.0,
						407.0,
						168.0,
						306.5,
						168.0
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
						"obj-26",
						0
					],
					"midpoints": [
						159.5,
						241.0,
						273.0,
						241.0,
						273.0,
						168.0,
						159.5,
						168.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-34",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-33",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-33",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-35",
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
			}
		]
	}
}
