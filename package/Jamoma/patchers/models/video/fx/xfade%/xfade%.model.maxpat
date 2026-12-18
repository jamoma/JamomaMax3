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
			241.0,
			381.0,
			661.0,
			457.0
		],
		"bglocked": 0,
		"openinpresentation": 0,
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
					"comment": "",
					"id": "obj-17",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						384.0,
						20.0,
						25.0,
						25.0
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
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						108.0,
						20.0,
						104.0,
						19.0
					],
					"text": "j.in 1 @tags video"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-15",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						344.0,
						20.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-12",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						460.0,
						68.0,
						181.0,
						31.0
					],
					"text": "j.model @description \"Crossfade between two video sources.\"",
					"varname": "xfade[2]"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-11",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						312.0,
						412.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-9",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						450.0,
						412.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-1001",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						166.0,
						412.0,
						131.0,
						19.0
					],
					"text": "j.out 1 @tags video"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-1006",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						226.0,
						20.0,
						104.0,
						19.0
					],
					"text": "j.in 2 @tags video"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-1012",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						66.0,
						208.0,
						300.0,
						49.0
					],
					"text": "j.parameter xfade @type decimal @ramp/drive max @repetitions/filter 1 @range 0. 1. @clipmode both @description \"Crossfade value\"",
					"varname": "xfade[1]"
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
						190.0,
						68.0,
						48.5,
						22.0
					],
					"text": "t l l"
				}
			},
			{
				"box": {
					"id": "obj-m11-2",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						120.0,
						81.0,
						22.0
					],
					"text": "j.fx_ready"
				}
			},
			{
				"box": {
					"id": "obj-m11-3",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						162.0,
						324.0,
						113.5,
						22.0
					],
					"text": "jit.fx.tr.xfade"
				}
			},
			{
				"box": {
					"id": "obj-m11-4",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						166.0,
						368.0,
						120.0,
						22.0
					],
					"text": "j.video_controls"
				}
			},
			{
				"box": {
					"id": "obj-m11-5",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						164.0,
						280.0,
						100.5,
						22.0
					],
					"text": "prepend xfade"
				}
			},
			{
				"box": {
					"id": "obj-m11-6",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						66.0,
						164.0,
						35.5,
						22.0
					],
					"text": "t b"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"destination": [
						"obj-11",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-1001",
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
						"obj-12",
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
						"obj-15",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-1006",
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
					"source": [
						"obj-16",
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
						1
					],
					"destination": [
						"obj-m11-4",
						1
					],
					"midpoints": [
						404.0,
						108.0,
						404.0,
						152.0,
						400.0,
						152.0,
						400.0,
						196.0,
						400.0,
						196.0,
						400.0,
						268.0,
						304.0,
						268.0,
						304.0,
						312.0,
						292.0,
						312.0,
						292.0,
						356.0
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
						"obj-m11-2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-2",
						0
					],
					"destination": [
						"obj-m11-3",
						0
					],
					"midpoints": [
						52.0,
						152.0,
						52.0,
						196.0,
						52.0,
						196.0,
						52.0,
						268.0,
						148.0,
						268.0,
						148.0,
						312.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-2",
						1
					],
					"destination": [
						"obj-m11-6",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-6",
						0
					],
					"destination": [
						"obj-1012",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1006",
						0
					],
					"destination": [
						"obj-m11-3",
						1
					],
					"midpoints": [
						384.0,
						56.0,
						384.0,
						110.0,
						384.0,
						108.0,
						384.0,
						152.0,
						380.0,
						152.0,
						380.0,
						196.0,
						380.0,
						196.0,
						380.0,
						268.0,
						280.0,
						268.0,
						280.0,
						312.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1012",
						0
					],
					"destination": [
						"obj-m11-5",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-5",
						0
					],
					"destination": [
						"obj-m11-3",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-3",
						0
					],
					"destination": [
						"obj-m11-4",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-4",
						0
					],
					"destination": [
						"obj-1001",
						0
					]
				}
			}
		],
		"dependency_cache": [
			{
				"name": "j.parameter.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.in.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.out.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.model.mxo",
				"type": "iLaX"
			}
		]
	}
}