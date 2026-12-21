{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 9,
			"minor": 0,
			"revision": 0,
			"architecture": "x64",
			"modernui": 1
		},
		"classnamespace": "box",
		"rect": [
			100.0,
			100.0,
			731.0,
			868.0
		],
		"default_fontsize": 12.0,
		"default_fontname": "Arial",
		"boxes": [
			{
				"box": {
					"border": 0,
					"filename": "helpdetails.js",
					"id": "obj-header",
					"ignoreclick": 1,
					"jsarguments": [
						"chromakey%.model"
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
						122.0
					]
				}
			},
			{
				"box": {
					"id": "obj-s0",
					"maxclass": "bpatcher",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						25.0,
						215.0,
						300.0,
						140.0
					],
					"name": "movie%.module.maxpat",
					"args": [
						"oh"
					],
					"outlettype": [
						"",
						""
					],
					"bgmode": 0,
					"border": 0,
					"clickthrough": 0,
					"enablehscroll": 0,
					"enablevscroll": 0,
					"lockeddragscroll": 0,
					"lockedsize": 0,
					"offset": [
						0.0,
						0.0
					],
					"viewvisibility": 1
				}
			},
			{
				"box": {
					"id": "obj-7",
					"maxclass": "bpatcher",
					"numinlets": 2,
					"numoutlets": 2,
					"patching_rect": [
						25.0,
						446.0,
						300.0,
						140.0
					],
					"name": "chromakey%.module.maxpat",
					"args": [
						"chromakeyhelp"
					],
					"outlettype": [
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-8",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						25.0,
						616.0,
						131.0,
						22.0
					],
					"outlettype": [
						"",
						""
					],
					"text": "texture2matrix%.model"
				}
			},
			{
				"box": {
					"id": "obj-9",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						164.0,
						617.0,
						330.0,
						20.0
					],
					"text": "reads the texture back, so that it can be shown here"
				}
			},
			{
				"box": {
					"id": "obj-10",
					"maxclass": "jit.pwindow",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						25.0,
						664.0,
						240.0,
						180.0
					],
					"outlettype": [
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-s2",
					"maxclass": "bpatcher",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						343.0,
						215.0,
						300.0,
						140.0
					],
					"name": "movie%.module.maxpat",
					"args": [
						"traffic"
					],
					"outlettype": [
						"",
						""
					],
					"bgmode": 0,
					"border": 0,
					"clickthrough": 0,
					"enablehscroll": 0,
					"enablevscroll": 0,
					"lockeddragscroll": 0,
					"lockedsize": 0,
					"offset": [
						0.0,
						0.0
					],
					"viewvisibility": 1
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
						420.0,
						46.0,
						20.0
					],
					"text": "source"
				}
			},
			{
				"box": {
					"id": "obj-l1",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						345.0,
						420.0,
						75.0,
						20.0
					],
					"text": "background"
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
									"text": "j.initialized /oh"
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
									"text": "oh"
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
									"text": "j.send /oh/preset:recall"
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
									"text": "j.initialized /traffic"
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
									"text": "traffic"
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
									"text": "j.send /traffic/preset:recall"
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
										480.0,
										20.0,
										180.0,
										22.0
									],
									"text": "j.initialized /chromakeyhelp"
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
										480.0,
										50.0,
										90.0,
										22.0
									],
									"text": "blue_screen"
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
										480.0,
										80.0,
										210.0,
										22.0
									],
									"text": "j.send /chromakeyhelp/preset:recall"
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
										"obj-m1",
										0
									],
									"source": [
										"obj-i1",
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
										"obj-n1",
										0
									],
									"source": [
										"obj-m1",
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
						167.0,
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
						"obj-s0",
						0
					],
					"destination": [
						"obj-7",
						0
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
						"obj-7",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-7",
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
						"obj-10",
						0
					]
				}
			}
		]
	}
}