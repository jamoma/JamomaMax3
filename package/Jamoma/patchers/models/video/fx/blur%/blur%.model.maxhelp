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
			177.0,
			151.0,
			679.0,
			616.0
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
					"border": 0,
					"filename": "helpdetails.js",
					"id": "obj-15",
					"ignoreclick": 1,
					"jsarguments": [
						"blur%.model"
					],
					"maxclass": "jsui",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						10.0,
						10.0,
						700.0,
						74.0
					]
				}
			},
			{
				"box": {
					"args": [
						"/input%"
					],
					"id": "obj-8",
					"lockeddragscroll": 1,
					"maxclass": "bpatcher",
					"name": "input%.module.maxpat",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						14.0,
						91.0,
						300.0,
						70.0
					],
					"presentation_rect": [
						0.0,
						0.0,
						300.0,
						70.0
					],
					"varname": "/input%1"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-10",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						39.0,
						164.0,
						113.0,
						19.0
					],
					"text": "r blur%.module.cmd"
				}
			},
			{
				"box": {
					"id": "obj-21",
					"maxclass": "jit.pwindow",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						14.0,
						336.0,
						320.0,
						240.0
					]
				}
			},
			{
				"box": {
					"args": [
						"/blur%"
					],
					"id": "obj-22",
					"lockeddragscroll": 1,
					"maxclass": "bpatcher",
					"name": "blur%.module.maxpat",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						14.0,
						186.0,
						300.0,
						70.0
					],
					"presentation_rect": [
						0.0,
						0.0,
						300.0,
						70.0
					],
					"varname": "/mblur%"
				}
			},
			{
				"box": {
					"id": "obj-t2m",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						14.0,
						292.0,
						131.0,
						22.0
					],
					"text": "texture2matrix%.model",
					"fontname": "Arial",
					"fontsize": 12.0
				}
			},
			{
				"box": {
					"id": "obj-t2mc",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						153.0,
						293.0,
						200.0,
						20.0
					],
					"text": "reads the texture back for the display",
					"fontname": "Arial",
					"fontsize": 12.0
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"destination": [
						"obj-22",
						0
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
						"obj-22",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-8",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-22",
						0
					],
					"destination": [
						"obj-t2m",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-t2m",
						0
					],
					"destination": [
						"obj-21",
						0
					]
				}
			}
		],
		"dependency_cache": [
			{
				"name": "blur%.module.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/modules/video/fx/blur%",
				"patcherrelativepath": ".",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "blur%.model.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/modules/video/fx/blur%",
				"patcherrelativepath": ".",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "blur%.view.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/modules/video/fx/blur%",
				"patcherrelativepath": ".",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "input%.module.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/modules/video/sources/input%",
				"patcherrelativepath": "../../sources/input%",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "input%.model.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/modules/video/sources/input%",
				"patcherrelativepath": "../../sources/input%",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "noise%.model.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/modules/video/sources/noise%",
				"patcherrelativepath": "../../sources/noise%",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "movie%.model.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/modules/video/sources/movie%",
				"patcherrelativepath": "../../sources/movie%",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "grab%.model.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/modules/video/sources/grab%",
				"patcherrelativepath": "../../sources/grab%",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "input%.view.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/modules/video/sources/input%",
				"patcherrelativepath": "../../sources/input%",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "input%.ui.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/modules/video/sources/input%",
				"patcherrelativepath": "../../sources/input%",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "j.list2parameter.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/components/data/list2parameter",
				"patcherrelativepath": "../../../../components/data/list2parameter",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "j.jamomaPath.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/components/data/jamomaPath",
				"patcherrelativepath": "../../../../components/data/jamomaPath",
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
				"name": "j.message.mxo",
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
				"name": "j.return.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.send.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.init.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.receive.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.savebang.mxo",
				"type": "iLaX"
			}
		]
	}
}
