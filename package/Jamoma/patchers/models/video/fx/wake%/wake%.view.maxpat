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
			430.0,
			108.0,
			759.0,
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
					"id": "obj-32",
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
					"id": "obj-10",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						502.0,
						179.0,
						59.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						173.0,
						35.0,
						59.0,
						19.0
					],
					"text": "normalize"
				}
			},
			{
				"box": {
					"disabled": [
						0
					],
					"id": "obj-11",
					"itemtype": 1,
					"maxclass": "radiogroup",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						415.0,
						178.0,
						79.0,
						18.0
					],
					"presentation": 1,
					"presentation_rect": [
						153.0,
						35.0,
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
						415.0,
						208.0,
						106.0,
						19.0
					],
					"text": "j.remote normalize",
					"varname": "normalize"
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
						615.0,
						94.0,
						120.0,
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
					"text": "bleed",
					"range": [
						0.0,
						1.0
					],
					"defaultvalue": 0.15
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
						215.0,
						178.0,
						120.0,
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
					"text": "gain",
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
						615.0,
						125.0,
						84.0,
						19.0
					],
					"text": "j.remote bleed",
					"varname": "bleed"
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
						215.0,
						209.0,
						78.0,
						19.0
					],
					"text": "j.remote gain",
					"varname": "gain"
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
						94.0,
						120.0,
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
					"text": "feedforward",
					"range": [
						0.0,
						1.0
					],
					"defaultvalue": 0.1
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
						94.0,
						120.0,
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
					"text": "feedback",
					"range": [
						0.0,
						1.0
					],
					"defaultvalue": 0.6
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
						415.0,
						125.0,
						102.0,
						19.0
					],
					"text": "j.remote feedback",
					"varname": "feedback"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-26",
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
					"id": "obj-27",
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
					"id": "obj-28",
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
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-29",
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
						117.0,
						19.0
					],
					"text": "j.remote feedforward",
					"varname": "feedforward"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"destination": [
						"obj-12",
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
						"obj-11",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-12",
						0
					],
					"midpoints": [
						424.5,
						233.0,
						399,
						233.0,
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
						"obj-29",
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
						"obj-21",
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
						"obj-19",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-21",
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
						"obj-27",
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
						"obj-26",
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
						"obj-17",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-29",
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
			}
		],
		"dependency_cache": [
			{
				"name": "j.ui.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.remote.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.view.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.textslider.mxo",
				"type": "iLaX"
			}
		]
	}
}
