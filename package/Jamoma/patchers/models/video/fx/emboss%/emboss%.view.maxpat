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
			171.0,
			44.0,
			785.0,
			268.0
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
					"id": "obj-6",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						615.0,
						94.0,
						144.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						4.0,
						53.0,
						144.0,
						15.0
					],
					"clickjump": 0,
					"fontsize": 10.0,
					"text": "mask horizontal",
					"range": [
						-100.0,
						100.0
					],
					"fromzero": 1,
					"defaultvalue": -25.0
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-7",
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
						615.0,
						125.0,
						110.0,
						19.0
					],
					"text": "j.remote mask/blue",
					"varname": "mask/blue"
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
						615.0,
						178.0,
						144.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						152.0,
						53.0,
						144.0,
						15.0
					],
					"clickjump": 0,
					"fontsize": 10.0,
					"text": "tint blue",
					"range": [
						0.0,
						1.0
					],
					"defaultvalue": 0.5,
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
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-10",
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
						615.0,
						209.0,
						100.0,
						19.0
					],
					"text": "j.remote tint/blue",
					"varname": "tint/blue"
				}
			},
			{
				"box": {
					"id": "obj-13",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						215.0,
						94.0,
						144.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						4.0,
						19.0,
						144.0,
						15.0
					],
					"clickjump": 0,
					"fontsize": 10.0,
					"text": "mask vertical",
					"range": [
						-100.0,
						100.0
					],
					"fromzero": 1,
					"defaultvalue": -25.0
				}
			},
			{
				"box": {
					"id": "obj-14",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						415.0,
						94.0,
						144.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						4.0,
						36.0,
						144.0,
						15.0
					],
					"clickjump": 0,
					"fontsize": 10.0,
					"text": "mask diagonal",
					"range": [
						-100.0,
						100.0
					],
					"fromzero": 1,
					"defaultvalue": -25.0
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-15",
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
						215.0,
						125.0,
						105.0,
						19.0
					],
					"text": "j.remote mask/red",
					"varname": "mask/red"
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
						415.0,
						125.0,
						117.0,
						19.0
					],
					"text": "j.remote mask/green",
					"varname": "mask/green"
				}
			},
			{
				"box": {
					"id": "obj-17",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						215.0,
						178.0,
						144.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						152.0,
						19.0,
						144.0,
						15.0
					],
					"clickjump": 0,
					"fontsize": 10.0,
					"text": "tint red",
					"range": [
						0.0,
						1.0
					],
					"defaultvalue": 0.5,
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
					"id": "obj-19",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						415.0,
						178.0,
						144.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						152.0,
						36.0,
						144.0,
						15.0
					],
					"clickjump": 0,
					"fontsize": 10.0,
					"text": "tint green",
					"range": [
						0.0,
						1.0
					],
					"defaultvalue": 0.5,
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
						215.0,
						209.0,
						95.0,
						19.0
					],
					"text": "j.remote tint/red",
					"varname": "tint/red"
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
						415.0,
						209.0,
						107.0,
						19.0
					],
					"text": "j.remote tint/green",
					"varname": "tint/green"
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
						138.0,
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
						182.0,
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
						94.0,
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
						"obj-8",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-10",
						0
					],
					"midpoints": [
						624.5,
						234.0,
						599,
						234.0,
						599,
						172.0,
						624.5,
						172.0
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
						"obj-13",
						0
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
						"obj-14",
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
						"obj-15",
						0
					],
					"midpoints": [
						224.5,
						150.0,
						199,
						150.0,
						199,
						88.0,
						224.5,
						88.0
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
						"obj-16",
						0
					],
					"midpoints": [
						424.5,
						150.0,
						399,
						150.0,
						399,
						88.0,
						424.5,
						88.0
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
						"obj-17",
						0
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
						"obj-19",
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
						"obj-21",
						0
					],
					"midpoints": [
						224.5,
						234.0,
						199,
						234.0,
						199,
						172.0,
						224.5,
						172.0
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
						"obj-22",
						0
					],
					"midpoints": [
						424.5,
						234.0,
						399,
						234.0,
						399,
						172.0,
						424.5,
						172.0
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
						"obj-7",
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
						"obj-6",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-7",
						0
					],
					"midpoints": [
						624.5,
						150.0,
						599,
						150.0,
						599,
						88.0,
						624.5,
						88.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-10",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-8",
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
				"name": "j.textslider.mxo",
				"type": "iLaX"
			}
		]
	}
}
