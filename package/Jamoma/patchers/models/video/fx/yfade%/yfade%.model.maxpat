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
			242.0,
			145.0,
			670.0,
			541.0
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
					"id": "obj-15",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						470.0,
						496.0,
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
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						76.0,
						496.0,
						130.0,
						19.0
					],
					"text": "j.out 1 @tags video"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-20",
					"linecount": 3,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						480.0,
						68.0,
						170.0,
						43.0
					],
					"text": "j.model @description \"crossfade a source to two outputs\"",
					"varname": "j.model"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-2",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						404.0,
						496.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-6",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						274.0,
						20.0,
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
						364.0,
						496.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-1002",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						220.0,
						496.0,
						130.0,
						19.0
					],
					"text": "j.out 2 @tags video"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-1010",
					"linecount": 6,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						84.0,
						220.0,
						138.0,
						79.0
					],
					"text": "j.parameter yfade @type decimal @ramp/drive max @repetitions/filter 1 @range 0. 1. @clipmode both @description \"Crossfade switch\"",
					"varname": "yfade"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-1003",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						156.0,
						20.0,
						104.0,
						19.0
					],
					"text": "j.in 1 @tags video"
				}
			},
			{
				"box": {
					"id": "obj-m11-1",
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
						170.0,
						68.0,
						74.5,
						22.0
					],
					"text": "t l l l l"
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
						132.0,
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
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						138.0,
						132.0,
						81.0,
						22.0
					],
					"text": "j.fx_ready"
				}
			},
			{
				"box": {
					"id": "obj-m11-4",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						76.0,
						408.0,
						100.5,
						22.0
					],
					"text": "jit.fx.brcosa"
				}
			},
			{
				"box": {
					"id": "obj-m11-5",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						194.0,
						364.0,
						100.5,
						22.0
					],
					"text": "jit.fx.brcosa"
				}
			},
			{
				"box": {
					"id": "obj-m11-6",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						76.0,
						452.0,
						120.0,
						22.0
					],
					"text": "j.video_controls"
				}
			},
			{
				"box": {
					"id": "obj-m11-7",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						222.0,
						408.0,
						120.0,
						22.0
					],
					"text": "j.video_controls"
				}
			},
			{
				"box": {
					"id": "obj-m11-8",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						84.0,
						176.0,
						35.5,
						22.0
					],
					"text": "t b"
				}
			},
			{
				"box": {
					"id": "obj-m11-9",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						186.0,
						176.0,
						35.5,
						22.0
					],
					"text": "t b"
				}
			},
			{
				"box": {
					"id": "obj-m11-10",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						46.0,
						320.0,
						48.5,
						22.0
					],
					"text": "!- 1."
				}
			},
			{
				"box": {
					"id": "obj-m11-11",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						46.0,
						364.0,
						133.0,
						22.0
					],
					"text": "prepend brightness"
				}
			},
			{
				"box": {
					"id": "obj-m11-12",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						120.0,
						320.0,
						133.0,
						22.0
					],
					"text": "prepend brightness"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"destination": [
						"obj-2",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-1002",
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
						"obj-15",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-20",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-1003",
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
					"source": [
						"obj-1003",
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
						3
					],
					"destination": [
						"obj-m11-7",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-1",
						2
					],
					"destination": [
						"obj-m11-6",
						1
					],
					"midpoints": [
						312.0,
						120.0,
						312.0,
						164.0,
						312.0,
						164.0,
						312.0,
						208.0,
						312.0,
						208.0,
						312.0,
						310.0,
						308.0,
						308.0,
						308.0,
						352.0,
						312.0,
						352.0,
						312.0,
						396.0,
						196.0,
						396.0,
						196.0,
						440.0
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
						"obj-m11-3",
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
						"obj-m11-4",
						0
					],
					"midpoints": [
						36.0,
						164.0,
						36.0,
						208.0,
						32.0,
						208.0,
						32.0,
						310.0,
						32.0,
						308.0,
						32.0,
						352.0,
						32.0,
						352.0,
						32.0,
						396.0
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
						"obj-m11-5",
						0
					],
					"midpoints": [
						172.0,
						164.0,
						172.0,
						208.0,
						272.0,
						208.0,
						272.0,
						310.0,
						268.0,
						308.0,
						268.0,
						352.0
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
						"obj-m11-8",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-8",
						0
					],
					"destination": [
						"obj-1010",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-3",
						1
					],
					"destination": [
						"obj-m11-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-9",
						0
					],
					"destination": [
						"obj-1010",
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
						"obj-m11-6",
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
						"obj-m11-7",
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
						"obj-12",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-7",
						0
					],
					"destination": [
						"obj-1002",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1010",
						0
					],
					"destination": [
						"obj-m11-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-10",
						0
					],
					"destination": [
						"obj-m11-11",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-11",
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
						"obj-1010",
						0
					],
					"destination": [
						"obj-m11-12",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-12",
						0
					],
					"destination": [
						"obj-m11-5",
						0
					]
				}
			}
		],
		"dependency_cache": [
			{
				"name": "j.in.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.parameter.mxo",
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