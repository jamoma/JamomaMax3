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
			7.0,
			46.0,
			760.0,
			679.0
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
					"id": "obj-1",
					"ignoreclick": 1,
					"jsarguments": [
						"rgb2gray%.model"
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
					"id": "obj-6",
					"lockeddragscroll": 1,
					"maxclass": "bpatcher",
					"name": "movie%.module.maxpat",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						25.0,
						167.0,
						300.0,
						140.0
					],
					"presentation_rect": [
						0.0,
						0.0,
						300.0,
						70.0
					],
					"varname": "bball",
					"args": [
						"bball"
					]
				}
			},
			{
				"box": {
					"id": "obj-20",
					"maxclass": "jit.pwindow",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						25.0,
						483.0,
						240.0,
						180.0
					]
				}
			},
			{
				"box": {
					"id": "obj-21",
					"lockeddragscroll": 1,
					"maxclass": "bpatcher",
					"name": "rgb2gray%.module.maxpat",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						25.0,
						343.0,
						300.0,
						70.0
					],
					"presentation_rect": [
						0.0,
						0.0,
						300.0,
						70.0
					],
					"varname": "rgb2grayhelp",
					"args": [
						"rgb2grayhelp"
					]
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
						25.0,
						435.0,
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
						164.0,
						436.0,
						330.0,
						20.0
					],
					"text": "reads the texture back, so that it can be shown here",
					"fontname": "Arial",
					"fontsize": 12.0
				}
			},
			{
				"box": {
					"id": "obj-l0",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						39.0,
						317.0,
						37.0,
						20.0
					],
					"text": "input"
				}
			},
			{
				"box": {
					"id": "obj-init",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 0,
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 2,
							"revision": 3,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							100.0,
							100.0,
							720.0,
							140.0
						],
						"boxes": [
							{
								"box": {
									"id": "obj-i0",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20.0,
										20.0,
										180.0,
										22.0
									],
									"text": "j.initialized /bball"
								}
							},
							{
								"box": {
									"id": "obj-m0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20.0,
										50.0,
										90.0,
										22.0
									],
									"text": "bball"
								}
							},
							{
								"box": {
									"id": "obj-n0",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20.0,
										80.0,
										210.0,
										22.0
									],
									"text": "j.send /bball/preset:recall"
								}
							},
							{
								"box": {
									"id": "obj-i1",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										250.0,
										20.0,
										180.0,
										22.0
									],
									"text": "j.initialized /rgb2grayhelp"
								}
							},
							{
								"box": {
									"id": "obj-m1",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										250.0,
										50.0,
										90.0,
										22.0
									],
									"text": "luminosity"
								}
							},
							{
								"box": {
									"id": "obj-n1",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										250.0,
										80.0,
										210.0,
										22.0
									],
									"text": "j.send /rgb2grayhelp/preset:recall"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-i0",
										0
									],
									"destination": [
										"obj-m0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-m0",
										0
									],
									"destination": [
										"obj-n0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-i1",
										0
									],
									"destination": [
										"obj-m1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-m1",
										0
									],
									"destination": [
										"obj-n1",
										0
									]
								}
							}
						]
					},
					"patching_rect": [
						25.0,
						119.0,
						81.0,
						22.0
					],
					"text": "p Initialisation"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"obj-6",
						0
					],
					"destination": [
						"obj-21",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-21",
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
						"obj-20",
						0
					]
				}
			}
		],
		"dependency_cache": [
			{
				"name": "rgb2gray%.module.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/modules/video/fx/rgb2gray%",
				"patcherrelativepath": ".",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "rgb2gray%.model.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/modules/video/fx/rgb2gray%",
				"patcherrelativepath": ".",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "rgb2gray%.view.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/modules/video/fx/rgb2gray%",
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
				"name": "j.model.mxo",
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
				"name": "j.parameter.mxo",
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
				"name": "j.message.mxo",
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
