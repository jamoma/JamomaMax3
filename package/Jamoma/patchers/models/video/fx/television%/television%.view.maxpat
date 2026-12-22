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
			115.0,
			73.0,
			1332.0,
			304.0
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
					"id": "obj-16",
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
					"id": "obj-s0",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						102.0,
						178.0,
						144,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						4,
						19,
						144,
						15
					],
					"fontsize": 10.0,
					"text": "noise",
					"range": [
						0.0,
						1.0
					],
					"defaultvalue": 0.1,
					"varname": "noise"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-r0",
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
						102.0,
						218.0,
						190,
						22
					],
					"text": "j.remote noise/probability",
					"varname": "probability"
				}
			},
			{
				"box": {
					"id": "obj-s1",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						306.0,
						178.0,
						144,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						4,
						36,
						144,
						15
					],
					"fontsize": 10.0,
					"text": "grain x",
					"range": [
						0,
						100
					],
					"defaultvalue": 5,
					"varname": "grain x"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-r1",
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
						306.0,
						218.0,
						190,
						22
					],
					"text": "j.remote noise/granularity.x",
					"varname": "granularity.x"
				}
			},
			{
				"box": {
					"id": "obj-s2",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						510.0,
						178.0,
						144,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						4,
						53,
						144,
						15
					],
					"fontsize": 10.0,
					"text": "grain y",
					"range": [
						0,
						100
					],
					"defaultvalue": 5,
					"varname": "grain y"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-r2",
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
						510.0,
						218.0,
						190,
						22
					],
					"text": "j.remote noise/granularity.y",
					"varname": "granularity.y"
				}
			},
			{
				"box": {
					"id": "obj-s3",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						714.0,
						178.0,
						144,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						152,
						19,
						144,
						15
					],
					"fontsize": 10.0,
					"text": "fade",
					"range": [
						0.0,
						1.0
					],
					"defaultvalue": 0.35,
					"varname": "fade"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-r3",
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
						714.0,
						218.0,
						190,
						22
					],
					"text": "j.remote fade",
					"varname": "fade"
				}
			},
			{
				"box": {
					"id": "obj-s4",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						918.0,
						178.0,
						144,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						152,
						36,
						144,
						15
					],
					"fontsize": 10.0,
					"text": "stability",
					"range": [
						1,
						100
					],
					"defaultvalue": 100,
					"varname": "stability"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-r4",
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
						918.0,
						218.0,
						190,
						22
					],
					"text": "j.remote stability",
					"varname": "stability"
				}
			},
			{
				"box": {
					"id": "obj-s5",
					"maxclass": "j.textslider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1122.0,
						178.0,
						144,
						19
					],
					"presentation": 1,
					"presentation_rect": [
						152,
						53,
						144,
						15
					],
					"fontsize": 10.0,
					"text": "rate",
					"range": [
						1,
						100
					],
					"defaultvalue": 33,
					"varname": "rate"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-r5",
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
						1122.0,
						218.0,
						190,
						22
					],
					"text": "j.remote updaterate",
					"varname": "updaterate"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-37",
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
						19.0
					],
					"text": "j.view",
					"varname": "j.model"
				}
			},
			{
				"box": {
					"comment": "message",
					"id": "obj-38",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20.0,
						134.0,
						22.0,
						22.0
					]
				}
			},
			{
				"box": {
					"comment": "message",
					"id": "obj-39",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						24.0,
						262.0,
						22.0,
						22.0
					]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"destination": [
						"obj-39",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-37",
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
					"source": [
						"obj-s0",
						0
					],
					"destination": [
						"obj-r0",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-r0",
						0
					],
					"destination": [
						"obj-s0",
						0
					],
					"midpoints": [
						112.0,
						250.0,
						1326.0,
						250.0,
						1326.0,
						166.0,
						112.0,
						166.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-s1",
						0
					],
					"destination": [
						"obj-r1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-r1",
						0
					],
					"destination": [
						"obj-s1",
						0
					],
					"midpoints": [
						316.0,
						250.0,
						1340.0,
						250.0,
						1340.0,
						166.0,
						316.0,
						166.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-s2",
						0
					],
					"destination": [
						"obj-r2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-r2",
						0
					],
					"destination": [
						"obj-s2",
						0
					],
					"midpoints": [
						520.0,
						250.0,
						1354.0,
						250.0,
						1354.0,
						166.0,
						520.0,
						166.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-s3",
						0
					],
					"destination": [
						"obj-r3",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-r3",
						0
					],
					"destination": [
						"obj-s3",
						0
					],
					"midpoints": [
						724.0,
						250.0,
						1368.0,
						250.0,
						1368.0,
						166.0,
						724.0,
						166.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-s4",
						0
					],
					"destination": [
						"obj-r4",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-r4",
						0
					],
					"destination": [
						"obj-s4",
						0
					],
					"midpoints": [
						928.0,
						250.0,
						1382.0,
						250.0,
						1382.0,
						166.0,
						928.0,
						166.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-s5",
						0
					],
					"destination": [
						"obj-r5",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-r5",
						0
					],
					"destination": [
						"obj-s5",
						0
					],
					"midpoints": [
						1132.0,
						250.0,
						1396.0,
						250.0,
						1396.0,
						166.0,
						1132.0,
						166.0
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
