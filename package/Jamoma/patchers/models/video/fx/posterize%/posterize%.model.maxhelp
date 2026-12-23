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
			49.0,
			44.0,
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
					"id": "obj-21",
					"ignoreclick": 1,
					"jsarguments": [
						"posterize%.model"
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
					"id": "obj-19",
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
					"id": "obj-1",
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
					"args": [
						"sunflower"
					],
					"varname": "sunflower"
				}
			},
			{
				"box": {
					"id": "obj-8",
					"lockeddragscroll": 1,
					"maxclass": "bpatcher",
					"name": "posterize%.module.maxpat",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						25.0,
						343.0,
						150.0,
						70.0
					],
					"presentation_rect": [
						45.0,
						45.0,
						150.0,
						70.0
					],
					"args": [
						"posterizehelp"
					],
					"varname": "posterizehelp"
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
							490.0,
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
									"text": "j.initialized /sunflower"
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
									"text": "sunflower"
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
									"text": "j.send /sunflower/preset:recall"
								}
							},
							{
								"box": {
									"id": "obj-i2",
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
									"text": "j.initialized /posterizehelp"
								}
							},
							{
								"box": {
									"id": "obj-m2",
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
									"text": "default"
								}
							},
							{
								"box": {
									"id": "obj-n2",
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
									"text": "j.send /posterizehelp/preset:recall"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"destination": [
										"obj-m0",
										0
									],
									"source": [
										"obj-i0",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-m2",
										0
									],
									"source": [
										"obj-i2",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-n0",
										0
									],
									"source": [
										"obj-m0",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-n2",
										0
									],
									"source": [
										"obj-m2",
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
						"obj-1",
						0
					],
					"destination": [
						"obj-8",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-8",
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
						"obj-19",
						0
					]
				}
			}
		],
		"dependency_cache": [
			{
				"name": "posterize%.module.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/modules/video/fx/posterize%",
				"patcherrelativepath": ".",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "posterize%.model.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/modules/video/fx/posterize%",
				"patcherrelativepath": ".",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "posterize%.view.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/modules/video/fx/posterize%",
				"patcherrelativepath": ".",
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
				"type": "TEXT",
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
				"type": "TEXT",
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
				"name": "j.pass.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.receive.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.parameter.mxo",
				"type": "iLaX"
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
			},
			{
				"name": "j.send.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.savebang.mxo",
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
				"name": "j.init.mxo",
				"type": "iLaX"
			}
		]
	}
}
