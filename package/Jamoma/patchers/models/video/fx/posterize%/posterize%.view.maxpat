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
			301.0,
			44.0,
			275.0,
			335.0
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
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"presentation": 1,
					"presentation_rect": [
						0.0,
						0.0,
						150.0,
						70.0
					],
					"text": "/no_model_address",
					"background": 1,
					"patching_rect": [
						0.0,
						0.0,
						150.0,
						70.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-2",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						134.0,
						150.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						10.0,
						35.0,
						45.0,
						19.0
					],
					"text": "Levels"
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
						146.0,
						208.0,
						95.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						55.0,
						35.0,
						55.0,
						19.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-27",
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
						146.0,
						250.0,
						85.0,
						19.0
					],
					"text": "j.remote levels"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-18",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						24.0,
						290.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-17",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20.0,
						162.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-15",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						208.0,
						40.0,
						19.0
					],
					"text": "j.view"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"destination": [
						"obj-18",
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
						"obj-15",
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
						"obj-28",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-27",
						0
					],
					"midpoints": [
						156.0,
						280.0,
						256.0,
						280.0,
						256.0,
						198.0,
						156.0,
						198.0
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
			}
		],
		"dependency_cache": [
			{
				"name": "j.view.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.ui.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.remote.mxo",
				"type": "iLaX"
			}
		]
	}
}
