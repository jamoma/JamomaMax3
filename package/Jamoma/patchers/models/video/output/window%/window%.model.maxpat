{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 7,
			"minor": 1,
			"revision": 0,
			"architecture": "x86",
			"modernui": 1
		},
		"rect": [
			562.0,
			229.0,
			1320.0,
			520.0
		],
		"bglocked": 0,
		"openinpresentation": 0,
		"default_fontsize": 12.0,
		"default_fontface": 0,
		"default_fontname": "Arial",
		"gridonopen": 1,
		"gridsize": [
			5.0,
			5.0
		],
		"gridsnaponopen": 1,
		"objectsnaponopen": 1,
		"statusbarvisible": 2,
		"toolbarvisible": 1,
		"lefttoolbarpinned": 0,
		"toptoolbarpinned": 0,
		"righttoolbarpinned": 0,
		"bottomtoolbarpinned": 0,
		"toolbars_unpinned_last_save": 0,
		"tallnewobj": 0,
		"boxanimatetime": 200,
		"enablehscroll": 1,
		"enablevscroll": 1,
		"devicewidth": 0.0,
		"description": "",
		"digest": "",
		"tags": "",
		"style": "",
		"subpatcher_template": "",
		"boxes": [
			{
				"box": {
					"id": "obj-13",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1020.0,
						78.0,
						52.0,
						21.0
					],
					"presentation_rect": [
						131.0,
						189.0,
						0.0,
						0.0
					],
					"style": "",
					"text": "visible 0"
				}
			},
			{
				"box": {
					"id": "obj-12",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1084.0,
						78.0,
						52.0,
						21.0
					],
					"style": "",
					"text": "visible 1"
				}
			},
			{
				"box": {
					"fontface": 0,
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-3",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"bang",
						"bang"
					],
					"patching_rect": [
						1020.0,
						34.0,
						83.166656,
						21.0
					],
					"style": "",
					"text": "j.init"
				}
			},
			{
				"box": {
					"id": "obj-22",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 7,
							"minor": 1,
							"revision": 0,
							"architecture": "x86",
							"modernui": 1
						},
						"rect": [
							59.0,
							104.0,
							356.0,
							246.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 12.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							15.0,
							15.0
						],
						"gridsnaponopen": 1,
						"objectsnaponopen": 1,
						"statusbarvisible": 2,
						"toolbarvisible": 1,
						"lefttoolbarpinned": 0,
						"toptoolbarpinned": 0,
						"righttoolbarpinned": 0,
						"bottomtoolbarpinned": 0,
						"toolbars_unpinned_last_save": 0,
						"tallnewobj": 0,
						"boxanimatetime": 200,
						"enablehscroll": 1,
						"enablevscroll": 1,
						"devicewidth": 0.0,
						"description": "",
						"digest": "",
						"tags": "",
						"style": "",
						"subpatcher_template": "",
						"boxes": [
							{
								"box": {
									"id": "obj-38",
									"linecount": 3,
									"maxclass": "comment",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20.0,
										152.0,
										199.0,
										47.0
									],
									"style": "",
									"text": "when a second argument is specified, it defines window name \n+ \"freeze\" parameter (so "
								}
							},
							{
								"box": {
									"id": "obj-12",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										210.0,
										64.0,
										92.5,
										22.0
									],
									"style": "",
									"text": "#2"
								}
							},
							{
								"box": {
									"id": "obj-11",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										228.0,
										152.0,
										108.0,
										22.0
									],
									"style": "",
									"text": "$1, active 0"
								}
							},
							{
								"box": {
									"id": "obj-13",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"bang",
										""
									],
									"patching_rect": [
										210.0,
										108.0,
										36.0,
										22.0
									],
									"style": "",
									"text": "sel 0"
								}
							},
							{
								"box": {
									"id": "obj-3",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"bang",
										"bang"
									],
									"patching_rect": [
										196.0,
										20.0,
										32.0,
										22.0
									],
									"style": "",
									"text": "j.init"
								}
							},
							{
								"box": {
									"comment": "",
									"id": "obj-21",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										228.0,
										196.0,
										30.0,
										30.0
									],
									"style": ""
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"destination": [
										"obj-21",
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
										"obj-13",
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
										"obj-11",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-13",
										1
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-12",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-3",
										1
									]
								}
							}
						]
					},
					"patching_rect": [
						190.0,
						298.0,
						100.0,
						21.0
					],
					"saved_object_attributes": {
						"description": "",
						"digest": "",
						"globalpatchername": "",
						"style": "",
						"tags": ""
					},
					"style": "",
					"text": "p 2nd_arg=name"
				}
			},
			{
				"box": {
					"id": "obj-10",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 7,
							"minor": 1,
							"revision": 0,
							"architecture": "x86",
							"modernui": 1
						},
						"rect": [
							342.0,
							434.0,
							414.0,
							354.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 12.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							15.0,
							15.0
						],
						"gridsnaponopen": 1,
						"objectsnaponopen": 1,
						"statusbarvisible": 2,
						"toolbarvisible": 1,
						"lefttoolbarpinned": 0,
						"toptoolbarpinned": 0,
						"righttoolbarpinned": 0,
						"bottomtoolbarpinned": 0,
						"toolbars_unpinned_last_save": 0,
						"tallnewobj": 0,
						"boxanimatetime": 200,
						"enablehscroll": 1,
						"enablevscroll": 1,
						"devicewidth": 0.0,
						"description": "",
						"digest": "",
						"tags": "",
						"style": "",
						"subpatcher_template": "",
						"boxes": [
							{
								"box": {
									"id": "obj-5",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										344.0,
										248.0,
										50.0,
										22.0
									],
									"style": "",
									"text": "name"
								}
							},
							{
								"box": {
									"id": "obj-7",
									"linecount": 4,
									"maxclass": "comment",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										30.0,
										204.0,
										199.0,
										60.0
									],
									"style": "",
									"text": "(this way, we can still recall presets containing parameter context set to \"default\" without interfering with the current settings)"
								}
							},
							{
								"box": {
									"id": "obj-38",
									"linecount": 3,
									"maxclass": "comment",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20.0,
										116.0,
										199.0,
										47.0
									],
									"style": "",
									"text": "when a second argument is specified, it defines context name \n+ replaces the \"default\" context"
								}
							},
							{
								"box": {
									"id": "obj-6",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										250.0,
										204.0,
										105.0,
										22.0
									],
									"style": "",
									"text": "zl reg my_context"
								}
							},
							{
								"box": {
									"id": "obj-1",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"bang",
										""
									],
									"patching_rect": [
										228.0,
										160.0,
										39.5,
										22.0
									],
									"style": "",
									"text": "sel 0"
								}
							},
							{
								"box": {
									"id": "obj-31",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										228.0,
										116.0,
										50.0,
										22.0
									],
									"style": "",
									"text": "#2"
								}
							},
							{
								"box": {
									"id": "obj-2",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"bang",
										"bang"
									],
									"patching_rect": [
										214.0,
										72.0,
										32.0,
										22.0
									],
									"style": "",
									"text": "j.init"
								}
							},
							{
								"box": {
									"id": "obj-34",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"bang"
									],
									"patching_rect": [
										292.0,
										116.0,
										24.0,
										22.0
									],
									"style": "",
									"text": "t b"
								}
							},
							{
								"box": {
									"id": "obj-30",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										292.0,
										72.0,
										89.0,
										22.0
									],
									"style": "default",
									"text": "route default"
								}
							},
							{
								"box": {
									"id": "obj-12",
									"linecount": 2,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										262.0,
										248.0,
										58.0,
										35.0
									],
									"style": "default",
									"text": "prepend name"
								}
							},
							{
								"box": {
									"comment": "",
									"id": "obj-35",
									"maxclass": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										292.0,
										20.0,
										30.0,
										30.0
									],
									"style": ""
								}
							},
							{
								"box": {
									"comment": "",
									"id": "obj-36",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										308.0,
										304.0,
										30.0,
										30.0
									],
									"style": ""
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"destination": [
										"obj-6",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-1",
										1
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-36",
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
										"obj-31",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-2",
										1
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-12",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-30",
										1
									],
									"midpoints": [
										371.5,
										236,
										271.5,
										236
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-34",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-30",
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
										"obj-31",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-6",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-34",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-30",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-35",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-36",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-12",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-6",
										0
									]
								}
							}
						]
					},
					"patching_rect": [
						306.0,
						298.0,
						193.0,
						21.0
					],
					"saved_object_attributes": {
						"description": "",
						"digest": "",
						"globalpatchername": "",
						"style": "",
						"tags": ""
					},
					"style": "",
					"text": "p handle_default_and_second_arg"
				}
			},
			{
				"box": {
					"id": "obj-18",
					"linecount": 2,
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						580.0,
						104.0,
						150.0,
						31.0
					],
					"style": "",
					"text": "second argument defines name, and replace default"
				}
			},
			{
				"box": {
					"id": "obj-16",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						631.0,
						298.0,
						103.0,
						21.0
					],
					"style": "",
					"text": "zl reg my_context"
				}
			},
			{
				"box": {
					"id": "obj-8",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						550.0,
						166.0,
						99.0,
						21.0
					],
					"style": "",
					"text": "my_context"
				}
			},
			{
				"box": {
					"id": "obj-7",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						997.0,
						342.0,
						157.0,
						21.0
					],
					"style": "",
					"text": "v window%_default_context"
				}
			},
			{
				"box": {
					"dontreplace": 1,
					"id": "obj-6",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1170.0,
						342.0,
						90.0,
						21.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"id": "obj-2",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						997.0,
						298.0,
						100.0,
						21.0
					],
					"style": "",
					"text": "route name"
				}
			},
			{
				"box": {
					"id": "obj-1",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"bang",
						""
					],
					"patching_rect": [
						515.0,
						298.0,
						100.0,
						21.0
					],
					"style": "",
					"text": "sel default"
				}
			},
			{
				"box": {
					"id": "obj-5",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						190.0,
						342.0,
						65.0,
						21.0
					],
					"style": "",
					"text": "getname"
				}
			},
			{
				"box": {
					"id": "obj-37",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						670.0,
						166.0,
						86.0,
						21.0
					],
					"style": "",
					"text": "prepend name"
				}
			},
			{
				"box": {
					"fontface": 0,
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-78",
					"linecount": 4,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						400.0,
						34.0,
						307.0,
						62.0
					],
					"style": "",
					"text": "j.parameter name @type string @default my_context @description \"The name of the window. Jitter OpenGL objects attach to a rendering context through the window's name.\""
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-66",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 7,
							"minor": 1,
							"revision": 0,
							"architecture": "x86",
							"modernui": 1
						},
						"rect": [
							990.0,
							199.0,
							1200.0,
							179.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 12.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							15.0,
							15.0
						],
						"gridsnaponopen": 1,
						"objectsnaponopen": 1,
						"statusbarvisible": 2,
						"toolbarvisible": 1,
						"lefttoolbarpinned": 0,
						"toptoolbarpinned": 0,
						"righttoolbarpinned": 0,
						"bottomtoolbarpinned": 0,
						"toolbars_unpinned_last_save": 0,
						"tallnewobj": 0,
						"boxanimatetime": 200,
						"enablehscroll": 1,
						"enablevscroll": 1,
						"devicewidth": 0.0,
						"description": "",
						"digest": "",
						"tags": "",
						"style": "",
						"subpatcher_template": "",
						"boxes": [
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-77",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										752.0,
										92.0,
										117.0,
										21.0
									],
									"style": "",
									"text": "prepend depthbuffer"
								}
							},
							{
								"box": {
									"fontface": 0,
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-78",
									"linecount": 3,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										752.0,
										20.0,
										220.0,
										49.0
									],
									"style": "",
									"text": "j.parameter depthbuffer @type boolean @default 1 @description \"depth buffer\" @repetitions/filter 1"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-75",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										986.0,
										92.0,
										93.0,
										21.0
									],
									"style": "",
									"text": "prepend shared"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-22",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										508.0,
										92.0,
										81.0,
										21.0
									],
									"style": "",
									"text": "prepend sync"
								}
							},
							{
								"box": {
									"fontface": 0,
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-23",
									"linecount": 3,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										508.0,
										20.0,
										230.0,
										49.0
									],
									"style": "",
									"text": "j.parameter sync @type boolean @default 1 @description \"window sync with screen\" @repetitions/filter 1"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-33",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										254.0,
										92.0,
										123.0,
										21.0
									],
									"style": "",
									"text": "prepend doublebuffer"
								}
							},
							{
								"box": {
									"fontface": 0,
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-21",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										254.0,
										20.0,
										240.0,
										49.0
									],
									"style": "",
									"text": "j.parameter doublebuffer @type boolean @default 1 @description \"window double buffer\" @repetitions/filter 1",
									"linecount": 3
								}
							},
							{
								"box": {
									"fontface": 0,
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-62",
									"linecount": 3,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										986.0,
										20.0,
										220.0,
										49.0
									],
									"style": "",
									"text": "j.parameter shared @type boolean @description \"window context shared\" @repetitions/filter 1"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-18",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20.0,
										92.0,
										79.0,
										21.0
									],
									"style": "",
									"text": "prepend fsaa"
								}
							},
							{
								"box": {
									"fontface": 0,
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-34",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20.0,
										20.0,
										220.0,
										49.0
									],
									"style": "",
									"text": "j.parameter fsaa @type boolean @description \"window fullscreen anti-aliasing\" @repetitions/filter 1",
									"linecount": 3
								}
							},
							{
								"box": {
									"comment": "",
									"id": "obj-65",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20.0,
										134.0,
										25.0,
										25.0
									],
									"style": ""
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"destination": [
										"obj-65",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-18",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-33",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-21",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-65",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-22",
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
										"obj-23",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-65",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-33",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-18",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-34",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-75",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-62",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-65",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-75",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-65",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-77",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-77",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-78",
										0
									]
								}
							}
						]
					},
					"patching_rect": [
						935.0,
						34.0,
						71.0,
						23.0
					],
					"saved_object_attributes": {
						"description": "",
						"digest": "",
						"globalpatchername": "",
						"style": "",
						"tags": ""
					},
					"style": "",
					"text": "p OpenGL"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-64",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 7,
							"minor": 1,
							"revision": 0,
							"architecture": "x86",
							"modernui": 1
						},
						"rect": [
							840.0,
							184.0,
							1705.0,
							760.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 12.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							15.0,
							15.0
						],
						"gridsnaponopen": 1,
						"objectsnaponopen": 1,
						"statusbarvisible": 2,
						"toolbarvisible": 1,
						"lefttoolbarpinned": 0,
						"toptoolbarpinned": 0,
						"righttoolbarpinned": 0,
						"bottomtoolbarpinned": 0,
						"toolbars_unpinned_last_save": 0,
						"tallnewobj": 0,
						"boxanimatetime": 200,
						"enablehscroll": 1,
						"enablevscroll": 1,
						"devicewidth": 0.0,
						"description": "",
						"digest": "",
						"tags": "",
						"style": "",
						"subpatcher_template": "",
						"boxes": [
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-26",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										411.0,
										811.5,
										91.0,
										21.0
									],
									"style": "",
									"text": "prepend border"
								}
							},
							{
								"box": {
									"fontface": 0,
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-27",
									"linecount": 3,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										411.0,
										747.0,
										594.0,
										33.0
									],
									"style": "",
									"text": "j.parameter border @type boolean @default 1 @description \"enable or disable window's border\" @repetitions/filter 1"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-24",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										306.0,
										736.5,
										95.0,
										21.0
									],
									"style": "",
									"text": "prepend floating"
								}
							},
							{
								"box": {
									"fontface": 0,
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-25",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										306.0,
										675.5,
										692.0,
										21.0
									],
									"style": "",
									"text": "j.parameter floating @type boolean @default 0 @description \"keep the window always in front of other apps\" @repetitions/filter 1",
									"linecount": 3
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-36",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										516.0,
										869.0,
										113.0,
										21.0
									],
									"style": "",
									"text": "prepend fsmenubar"
								}
							},
							{
								"box": {
									"fontface": 0,
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-41",
									"linecount": 3,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										516.0,
										808.0,
										436.0,
										33.0
									],
									"style": "",
									"text": "j.parameter fsmenubar @type boolean @default 1 @description \"show menu bar at fullscreen\" @repetitions/filter 1"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-28",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										287.0,
										643.0,
										80.0,
										21.0
									],
									"style": "",
									"text": "prepend front"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-32",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										287.0,
										582.0,
										287.0,
										21.0
									],
									"style": "",
									"text": "j.message front @description \"bring window to front\"",
									"linecount": 3
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-56",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										263.5,
										555.0,
										82.0,
										21.0
									],
									"style": "",
									"text": "prepend grow"
								}
							},
							{
								"box": {
									"fontface": 0,
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-57",
									"linecount": 3,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										263.5,
										494.0,
										567.0,
										33.0
									],
									"style": "",
									"text": "j.parameter grow @type boolean @default 1 @description \"allow to resize the window from the bottom right\" @repetitions/filter 1"
								}
							},
							{
								"box": {
									"comment": "",
									"id": "obj-63",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										19.5,
										988.0,
										25.0,
										25.0
									],
									"style": ""
								}
							},
							{
								"box": {
									"id": "obj-5",
									"maxclass": "toggle",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										130.0,
										181.0,
										20.0,
										20.0
									],
									"style": ""
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-31",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"bang"
									],
									"patcher": {
										"fileversion": 1,
										"appversion": {
											"major": 7,
											"minor": 1,
											"revision": 0,
											"architecture": "x86",
											"modernui": 1
										},
										"rect": [
											25.0,
											69.0,
											127.0,
											193.0
										],
										"bglocked": 0,
										"openinpresentation": 0,
										"default_fontsize": 12.0,
										"default_fontface": 0,
										"default_fontname": "Arial",
										"gridonopen": 1,
										"gridsize": [
											15.0,
											15.0
										],
										"gridsnaponopen": 1,
										"objectsnaponopen": 1,
										"statusbarvisible": 2,
										"toolbarvisible": 1,
										"lefttoolbarpinned": 0,
										"toptoolbarpinned": 0,
										"righttoolbarpinned": 0,
										"bottomtoolbarpinned": 0,
										"toolbars_unpinned_last_save": 0,
										"tallnewobj": 0,
										"boxanimatetime": 200,
										"enablehscroll": 1,
										"enablevscroll": 1,
										"devicewidth": 0.0,
										"description": "",
										"digest": "",
										"tags": "",
										"style": "",
										"subpatcher_template": "",
										"boxes": [
											{
												"box": {
													"fontname": "Arial",
													"fontsize": 12.0,
													"id": "obj-5",
													"maxclass": "newobj",
													"numinlets": 2,
													"numoutlets": 2,
													"outlettype": [
														"bang",
														""
													],
													"patching_rect": [
														34.0,
														108.0,
														57.766541,
														19.0
													],
													"style": "",
													"text": "sel 27"
												}
											},
											{
												"box": {
													"fontname": "Arial",
													"fontsize": 12.0,
													"id": "obj-7",
													"maxclass": "newobj",
													"numinlets": 0,
													"numoutlets": 4,
													"outlettype": [
														"int",
														"int",
														"int",
														"int"
													],
													"patching_rect": [
														20.0,
														68.0,
														56.0,
														19.0
													],
													"style": "",
													"text": "key"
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
														82.0,
														20.0,
														25.0,
														25.0
													],
													"style": ""
												}
											},
											{
												"box": {
													"comment": "",
													"id": "obj-20",
													"maxclass": "outlet",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [
														34.0,
														148.0,
														25.0,
														25.0
													],
													"style": ""
												}
											}
										],
										"lines": [
											{
												"patchline": {
													"destination": [
														"obj-20",
														0
													],
													"disabled": 0,
													"hidden": 0,
													"source": [
														"obj-5",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-5",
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
														"obj-5",
														0
													],
													"disabled": 0,
													"hidden": 0,
													"source": [
														"obj-7",
														0
													]
												}
											}
										]
									},
									"patching_rect": [
										130.0,
										137.0,
										38.0,
										21.0
									],
									"saved_object_attributes": {
										"description": "",
										"digest": "",
										"globalpatchername": "",
										"style": "",
										"tags": ""
									},
									"style": "",
									"text": "p key"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-17",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										167.5,
										396.0,
										77.0,
										21.0
									],
									"style": "",
									"text": "prepend size"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-12",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										246.0,
										461.0,
										75.0,
										21.0
									],
									"style": "",
									"text": "prepend pos"
								}
							},
							{
								"box": {
									"fontface": 0,
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-11",
									"linecount": 3,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										246.0,
										400.0,
										471.0,
										35.0
									],
									"style": "",
									"text": "j.parameter position @type array @default 0 45 @description \"position of the window\" @repetitions/filter 1"
								}
							},
							{
								"box": {
									"fontface": 0,
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-10",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										167.5,
										335.0,
										553.0,
										22.0
									],
									"style": "",
									"text": "j.parameter size @type array @default 320 240 @description \"size of the window\" @repetitions/filter 1",
									"linecount": 3
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-3",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										130.0,
										76.0,
										614.0,
										21.0
									],
									"style": "",
									"text": "j.parameter fullscreen/shortcut @type integer @description \"ascii reference of the key that toggle fullscreen on/off\"",
									"varname": "fullscreen[2]",
									"linecount": 3
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-1",
									"linecount": 2,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										19.5,
										396.0,
										56.0,
										33.0
									],
									"style": "",
									"text": "prepend interp"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-8",
									"linecount": 2,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										130.0,
										286.0,
										64.0,
										33.0
									],
									"style": "",
									"text": "prepend fullscreen"
								}
							},
							{
								"box": {
									"fontface": 0,
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-1007",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										19.5,
										15.0,
										551.0,
										21.0
									],
									"style": "",
									"text": "j.parameter interpolate @type boolean @description \"Interpolate the video output\" @repetitions/filter 1",
									"varname": "interpolate[1]",
									"linecount": 3
								}
							},
							{
								"box": {
									"fontface": 0,
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-1009",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										130.0,
										225.0,
										731.0,
										21.0
									],
									"style": "",
									"text": "j.parameter fullscreen @type boolean @description \"Toggle fullscreen - can be turned on and off with the ESC key.\" @repetitions/filter 1",
									"varname": "fullscreen[1]",
									"linecount": 3
								}
							},
							{
								"box": {
									"id": "obj-scr",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										19.5,
										938.0,
										60.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "p screen",
									"patcher": {
										"fileversion": 1,
										"appversion": {
											"major": 7,
											"minor": 1,
											"revision": 0,
											"architecture": "x86",
											"modernui": 1
										},
										"rect": [
											200.0,
											200.0,
											420.0,
											300.0
										],
										"bglocked": 0,
										"openinpresentation": 0,
										"default_fontsize": 12.0,
										"default_fontface": 0,
										"default_fontname": "Arial",
										"gridonopen": 1,
										"gridsize": [
											15.0,
											15.0
										],
										"gridsnaponopen": 1,
										"objectsnaponopen": 1,
										"statusbarvisible": 2,
										"toolbarvisible": 1,
										"lefttoolbarpinned": 0,
										"toptoolbarpinned": 0,
										"righttoolbarpinned": 0,
										"bottomtoolbarpinned": 0,
										"toolbars_unpinned_last_save": 0,
										"tallnewobj": 0,
										"boxanimatetime": 200,
										"enablehscroll": 1,
										"enablevscroll": 1,
										"devicewidth": 0.0,
										"description": "",
										"digest": "",
										"tags": "",
										"style": "",
										"subpatcher_template": "",
										"boxes": [
											{
												"box": {
													"id": "obj-1",
													"maxclass": "inlet",
													"numinlets": 0,
													"numoutlets": 1,
													"patching_rect": [
														20.0,
														20.0,
														25.0,
														25.0
													],
													"comment": "messages to the window, and screen <left, right or a number>",
													"outlettype": [
														""
													]
												}
											},
											{
												"box": {
													"id": "obj-2",
													"maxclass": "newobj",
													"numinlets": 2,
													"numoutlets": 2,
													"patching_rect": [
														20.0,
														110.0,
														125.0,
														22.0
													],
													"outlettype": [
														"",
														""
													],
													"text": "js window_screen.js"
												}
											},
											{
												"box": {
													"id": "obj-3",
													"maxclass": "newobj",
													"numinlets": 1,
													"numoutlets": 2,
													"patching_rect": [
														180.0,
														170.0,
														70.0,
														22.0
													],
													"outlettype": [
														"",
														""
													],
													"text": "jit.displays"
												}
											},
											{
												"box": {
													"id": "obj-4",
													"maxclass": "outlet",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [
														20.0,
														240.0,
														25.0,
														25.0
													],
													"comment": "to the window"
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
														"obj-2",
														0
													]
												}
											},
											{
												"patchline": {
													"source": [
														"obj-2",
														0
													],
													"destination": [
														"obj-4",
														0
													]
												}
											},
											{
												"patchline": {
													"source": [
														"obj-2",
														1
													],
													"destination": [
														"obj-3",
														0
													]
												}
											},
											{
												"patchline": {
													"source": [
														"obj-3",
														0
													],
													"destination": [
														"obj-2",
														1
													],
													"midpoints": [
														189.5,
														215.0,
														290.0,
														215.0,
														290.0,
														80.0,
														135.5,
														80.0
													]
												}
											}
										]
									}
								}
							},
							{
								"box": {
									"id": "obj-scr-p",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										1045.0,
										100.0,
										620.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "j.parameter screen @type string @repetitions/filter 0 @description \"Screen of the window: left, right, or a number counted from the left\""
								}
							},
							{
								"box": {
									"id": "obj-scr-c",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										1045.0,
										160.0,
										95.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "prepend screen"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"destination": [
										"obj-scr",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-1",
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
										"obj-10",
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
										"obj-1007",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-8",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-1009",
										0
									]
								}
							},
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
										"obj-scr",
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
										"obj-scr",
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
										"obj-scr",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-24",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-24",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-scr",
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
										"obj-27",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-scr",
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
										"obj-31",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-5",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-31",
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
										"obj-32",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-scr",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-36",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-36",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-1009",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-scr",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-56",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-56",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-57",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-scr",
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
										"obj-scr",
										0
									],
									"destination": [
										"obj-63",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-scr-p",
										0
									],
									"destination": [
										"obj-scr-c",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-scr-c",
										0
									],
									"destination": [
										"obj-scr",
										0
									],
									"midpoints": [
										1054.5,
										915.0,
										29.0,
										915.0
									]
								}
							}
						]
					},
					"patching_rect": [
						770.0,
						34.0,
						67.0,
						23.0
					],
					"saved_object_attributes": {
						"description": "",
						"digest": "",
						"globalpatchername": "",
						"style": "",
						"tags": ""
					},
					"style": "",
					"text": "p window"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-59",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 7,
							"minor": 1,
							"revision": 0,
							"architecture": "x86",
							"modernui": 1
						},
						"rect": [
							34.0,
							79.0,
							1024.0,
							221.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 12.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							15.0,
							15.0
						],
						"gridsnaponopen": 1,
						"objectsnaponopen": 1,
						"statusbarvisible": 2,
						"toolbarvisible": 1,
						"lefttoolbarpinned": 0,
						"toptoolbarpinned": 0,
						"righttoolbarpinned": 0,
						"bottomtoolbarpinned": 0,
						"toolbars_unpinned_last_save": 0,
						"tallnewobj": 0,
						"boxanimatetime": 200,
						"enablehscroll": 1,
						"enablevscroll": 1,
						"devicewidth": 0.0,
						"description": "",
						"digest": "",
						"tags": "",
						"style": "",
						"subpatcher_template": "",
						"boxes": [
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-47",
									"linecount": 2,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										500.0,
										120.0,
										112.0,
										33.0
									],
									"style": "",
									"text": "j.send mousewheel:active"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-48",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"int",
										"int"
									],
									"patching_rect": [
										362.0,
										78.0,
										32.5,
										21.0
									],
									"style": "",
									"text": "t i i"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-49",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										362.0,
										120.0,
										123.0,
										21.0
									],
									"style": "",
									"text": "prepend mousewheel"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-50",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										362.0,
										20.0,
										300.0,
										36.0
									],
									"style": "",
									"text": "j.parameter mousewheel/active @type boolean @description \"active the mouse wheel\"",
									"linecount": 2
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-46",
									"linecount": 2,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										128.0,
										120.0,
										83.666687,
										33.0
									],
									"style": "",
									"text": "j.send pickray:active"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-44",
									"linecount": 2,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										830.0,
										120.0,
										99.0,
										33.0
									],
									"style": "",
									"text": "j.send idlemouse:active"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-42",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"int",
										"int"
									],
									"patching_rect": [
										704.0,
										78.0,
										32.5,
										21.0
									],
									"style": "",
									"text": "t i i"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-39",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"int",
										"int"
									],
									"patching_rect": [
										20.0,
										78.0,
										32.5,
										21.0
									],
									"style": "",
									"text": "t i i"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-7",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										704.0,
										120.0,
										111.0,
										21.0
									],
									"style": "",
									"text": "prepend idlemouse"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-20",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										704.0,
										20.0,
										300.0,
										36.0
									],
									"style": "",
									"text": "j.parameter idlemouse/active @type boolean @description \"active the mouse IDLE\"",
									"linecount": 2
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-2",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20.0,
										120.0,
										94.0,
										21.0
									],
									"style": "",
									"text": "prepend pickray"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-6",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20.0,
										20.0,
										300.0,
										36.0
									],
									"style": "",
									"text": "j.parameter pickray/active @type boolean @description \"active the mouse\"",
									"linecount": 2
								}
							},
							{
								"box": {
									"comment": "",
									"id": "obj-51",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										44.0,
										176.0,
										25.0,
										25.0
									],
									"style": ""
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"destination": [
										"obj-51",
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
										"obj-42",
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
										"obj-2",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-39",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-46",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-39",
										1
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-44",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-42",
										1
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-7",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-47",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-48",
										1
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-49",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-48",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-51",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-48",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-39",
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
									"destination": [
										"obj-51",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-7",
										0
									],
									"midpoints": [
										713.5,
										165,
										53.5,
										165
									]
								}
							}
						]
					},
					"patching_rect": [
						855.0,
						34.0,
						62.0,
						23.0
					],
					"saved_object_attributes": {
						"description": "",
						"digest": "",
						"globalpatchername": "",
						"style": "",
						"tags": ""
					},
					"style": "",
					"text": "p mouse"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-45",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1151.0,
						430.0,
						110.0,
						35.0
					],
					"style": "",
					"text": "j.return idlemouse @type array"
				}
			},
			{
				"box": {
					"comment": "Returned messages",
					"id": "obj-15",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						770.0,
						298.0,
						25.0,
						25.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-4",
					"linecount": 4,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1160.0,
						34.0,
						129.0,
						62.5
					],
					"style": "",
					"text": "j.model @description \"Output to an OpenGL window\" @priority 1 @amenities none"
				}
			},
			{
				"box": {
					"fontface": 0,
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-9",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"bang",
						""
					],
					"patching_rect": [
						770.0,
						254.0,
						246.0,
						21.0
					],
					"style": "",
					"text": "jit.window my_context @pos 0 45 @visible 0",
					"varname": "window"
				}
			},
			{
				"box": {
					"comment": "Returned messages",
					"id": "obj-14",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1160.0,
						97.0,
						25.0,
						25.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"comment": "Video input",
					"id": "obj-19",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						25.0,
						34.0,
						25.0,
						25.0
					],
					"style": ""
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
						25.0,
						78.0,
						55.0,
						21.0
					],
					"style": "",
					"text": "j.in 1"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-30",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						800.0,
						430.0,
						89.666672,
						35.0
					],
					"style": "",
					"text": "j.return mouse @type array"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-53",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1014.0,
						430.0,
						120.666672,
						35.0
					],
					"style": "",
					"text": "j.return mousewheel @type array"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-55",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						906.0,
						430.0,
						91.666672,
						35.0
					],
					"style": "",
					"text": "j.return pickray @type array"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-40",
					"maxclass": "newobj",
					"numinlets": 5,
					"numoutlets": 5,
					"outlettype": [
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						800.0,
						386.0,
						324.0,
						22.0
					],
					"style": "",
					"text": "route mouse pickray mousewheel mouseidle"
				}
			},
			{
				"box": {
					"id": "obj-m11-1",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						25.0,
						122.0,
						61.5,
						22.0
					],
					"text": "t b l b"
				}
			},
			{
				"box": {
					"id": "obj-m11-2",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						68.0,
						166.0,
						61.5,
						22.0
					],
					"text": "t erase"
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
						360.0,
						210.0,
						321.5,
						22.0
					],
					"text": "jit.gl.videoplane my_context @transform_reset 2"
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
						25.0,
						210.0,
						308.5,
						22.0
					],
					"text": "jit.gl.render my_context @erase_color 0 0 0 1"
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
						400.0,
						166.0,
						107.0,
						22.0
					],
					"text": "prepend drawto"
				}
			}
		],
		"lines": [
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
						"obj-9",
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
						"obj-1001",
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
						"obj-6",
						1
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
						"obj-7",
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
						"obj-12",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-3",
						1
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
						"obj-3",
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
						"obj-37",
						0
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
						"obj-4",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-30",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-40",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-45",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-40",
						3
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-53",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-40",
						2
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-55",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-40",
						1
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
						"obj-59",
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
						"obj-64",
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
						"obj-66",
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
						"obj-78",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-8",
						1
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-78",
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
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-2",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-9",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-40",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-9",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1001",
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
						2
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
					],
					"midpoints": [
						56,
						155,
						369.5,
						155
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
						"obj-m11-4",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-78",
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
						"obj-m11-5",
						0
					],
					"destination": [
						"obj-m11-4",
						0
					]
				}
			}
		]
	}
}