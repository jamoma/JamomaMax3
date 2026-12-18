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
			60.0,
			76.0,
			320.0,
			337.0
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
					"comment": "video input 3",
					"id": "obj-7",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						179.0,
						204.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "model info",
					"id": "obj-1",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						179.0,
						292.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "video input 2",
					"id": "obj-6",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						100.0,
						204.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"annotation": "none",
					"args": [
						"#1"
					],
					"id": "obj-5",
					"maxclass": "bpatcher",
					"name": "keyscreen%.view.maxpat",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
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
					]
				}
			},
			{
				"box": {
					"annotation": "Choke chromakey 3 sources",
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-4",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						248.0,
						178.0,
						22.0
					],
					"text": "keyscreen%.model #1"
				}
			},
			{
				"box": {
					"comment": "video out: the keyed picture",
					"id": "obj-3",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						292.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "video input 1",
					"id": "obj-2",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20.0,
						204.0,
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
						"obj-4",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-2",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-1",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-4",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-3",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-4",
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
						"obj-6",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-4",
						2
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-7",
						0
					]
				}
			}
		],
		"dependency_cache": [
			{
				"name": "keyscreen%.model.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/modules/video/keyscreen%",
				"patcherrelativepath": ".",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "keyscreen%.view.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/modules/video/keyscreen%",
				"patcherrelativepath": ".",
				"type": "JSON",
				"implicit": 1
			},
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
			},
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
