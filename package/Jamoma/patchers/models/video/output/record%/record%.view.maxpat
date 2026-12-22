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
			100.0,
			100.0,
			1340.0,
			620.0
		],
		"bglocked": 0,
		"openinpresentation": 1,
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
					"id": "ui",
					"background": 1,
					"maxclass": "j.ui",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						0.0,
						0.0,
						300.0,
						70.0
					],
					"presentation": 1,
					"presentation_rect": [
						0.0,
						0.0,
						300.0,
						70.0
					]
				}
			},
			{
				"box": {
					"activebgoncolor": [
						1.0,
						0.3333333333333333,
						0.34901960784313724,
						1.0
					],
					"automation": "Off",
					"automationon": "On",
					"id": "rec",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"patching_rect": [
						20.0,
						290.0,
						63.0,
						21.0
					],
					"presentation": 1,
					"presentation_rect": [
						222.0,
						32.0,
						70.0,
						24.0
					],
					"saved_attribute_attributes": {
						"activebgoncolor": {
							"expression": "themecolor.live_record"
						},
						"valueof": {
							"parameter_enum": [
								"Off",
								"On"
							],
							"parameter_longname": "record% record",
							"parameter_mmax": 1,
							"parameter_modmode": 0,
							"parameter_shortname": "record",
							"parameter_type": 2
						}
					},
					"text": "Record",
					"texton": " ",
					"varname": "record% record",
					"annotation": "Starts and stops the recording. While recording it shows the length of the movie."
				}
			},
			{
				"box": {
					"id": "state",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"patching_rect": [
						20.0,
						250.0,
						173.0,
						22.0
					],
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"text": "j.remote file/recording"
				}
			},
			{
				"box": {
					"id": "sel",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 3,
					"patching_rect": [
						20.0,
						330.0,
						60.0,
						22.0
					],
					"outlettype": [
						"",
						"",
						""
					],
					"text": "sel 1 0"
				}
			},
			{
				"box": {
					"id": "write",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"patching_rect": [
						20.0,
						380.0,
						110.0,
						22.0
					],
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"text": "j.remote write"
				}
			},
			{
				"box": {
					"id": "stop",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"patching_rect": [
						140.0,
						380.0,
						103.0,
						22.0
					],
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"text": "j.remote stop"
				}
			},
			{
				"box": {
					"id": "time",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"patching_rect": [
						260.0,
						140.0,
						138.0,
						22.0
					],
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"text": "j.remote file/time"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "clock",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"float",
						"float",
						"float"
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 2,
							"revision": 2,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							542.0,
							99.0,
							640.0,
							480.0
						],
						"gridsize": [
							25.0,
							25.0
						],
						"boxes": [
							{
								"box": {
									"comment": "",
									"id": "obj-18",
									"index": 3,
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										198.0,
										363.0,
										25.0,
										25.0
									]
								}
							},
							{
								"box": {
									"comment": "",
									"id": "obj-17",
									"index": 2,
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										118.0,
										363.0,
										25.0,
										25.0
									]
								}
							},
							{
								"box": {
									"comment": "",
									"id": "obj-6",
									"index": 1,
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										43.0,
										363.0,
										25.0,
										25.0
									]
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 11.595187,
									"id": "obj-4",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										198.0,
										226.0,
										72.0,
										19.0
									],
									"text": "expr $f1-$i2"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 11.595187,
									"id": "obj-5",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"patching_rect": [
										198.0,
										292.0,
										34.0,
										19.0
									],
									"text": "* 60."
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 11.595187,
									"id": "obj-7",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										63.0,
										137.0,
										72.0,
										19.0
									],
									"text": "expr $f1-$i2"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 11.595187,
									"id": "obj-13",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"patching_rect": [
										118.0,
										178.0,
										34.0,
										19.0
									],
									"text": "* 60."
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 11.595187,
									"id": "obj-16",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"patching_rect": [
										44.0,
										98.0,
										46.0,
										19.0
									],
									"text": "/ 3600."
								}
							},
							{
								"box": {
									"comment": "",
									"id": "obj-2",
									"index": 1,
									"maxclass": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										44.0,
										27.0,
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
										"obj-17",
										0
									],
									"order": 2,
									"source": [
										"obj-13",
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
									"midpoints": [
										127.5,
										203.0,
										260.5,
										203.0
									],
									"order": 0,
									"source": [
										"obj-13",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-4",
										0
									],
									"midpoints": [
										127.5,
										203.0,
										207.5,
										203.0
									],
									"order": 1,
									"source": [
										"obj-13",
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
									"order": 2,
									"source": [
										"obj-16",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-7",
										1
									],
									"midpoints": [
										53.5,
										128.0,
										125.5,
										128.0
									],
									"order": 0,
									"source": [
										"obj-16",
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
									"midpoints": [
										53.5,
										129.0,
										72.5,
										129.0
									],
									"order": 1,
									"source": [
										"obj-16",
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
									"source": [
										"obj-2",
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
									"source": [
										"obj-4",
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
									"source": [
										"obj-5",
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
									"midpoints": [
										72.5,
										172.0,
										127.5,
										172.0
									],
									"source": [
										"obj-7",
										0
									]
								}
							}
						]
					},
					"patching_rect": [
						260.0,
						180.0,
						132.333313,
						22.0
					],
					"text": "p time"
				}
			},
			{
				"box": {
					"id": "fmt",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						260.0,
						220.0,
						133.0,
						22.0
					],
					"text": "sprintf %.2d:%.2d:%.2d"
				}
			},
			{
				"box": {
					"id": "ton",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						260.0,
						260.0,
						89.0,
						22.0
					],
					"text": "prepend texton"
				}
			},
			{
				"box": {
					"id": "ldim",
					"maxclass": "live.comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						420.0,
						140.0,
						26.0,
						16.0
					],
					"presentation": 1,
					"presentation_rect": [
						84.0,
						27.75,
						26.0,
						16.0
					],
					"text": "dim"
				}
			},
			{
				"box": {
					"id": "w",
					"maxclass": "live.numbox",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"annotation": "Width of the recorded movie, in pixels.",
					"patching_rect": [
						420.0,
						180.0,
						44.0,
						15.0
					],
					"presentation": 1,
					"presentation_rect": [
						110.0,
						27.75,
						44.0,
						15.0
					],
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "record% width",
							"parameter_shortname": "width",
							"parameter_type": 1,
							"parameter_mmin": 0.0,
							"parameter_mmax": 8192.0,
							"parameter_unitstyle": 0
						}
					},
					"varname": "record% width"
				}
			},
			{
				"box": {
					"id": "h",
					"maxclass": "live.numbox",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"annotation": "Height of the recorded movie, in pixels.",
					"patching_rect": [
						580.0,
						180.0,
						44.0,
						15.0
					],
					"presentation": 1,
					"presentation_rect": [
						156.0,
						27.75,
						44.0,
						15.0
					],
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "record% height",
							"parameter_shortname": "height",
							"parameter_type": 1,
							"parameter_mmin": 0.0,
							"parameter_mmax": 8192.0,
							"parameter_unitstyle": 0
						}
					},
					"varname": "record% height"
				}
			},
			{
				"box": {
					"id": "pak",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						420.0,
						220.0,
						119.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "pak 0 0"
				}
			},
			{
				"box": {
					"id": "dim",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"patching_rect": [
						420.0,
						270.0,
						96.0,
						22.0
					],
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"text": "j.remote dim"
				}
			},
			{
				"box": {
					"id": "un",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						420.0,
						320.0,
						119.0,
						22.0
					],
					"outlettype": [
						"",
						""
					],
					"text": "unpack 0 0"
				}
			},
			{
				"box": {
					"id": "sw",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						420.0,
						360.0,
						89.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "prepend set"
				}
			},
			{
				"box": {
					"id": "sh",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						580.0,
						360.0,
						89.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "prepend set"
				}
			},
			{
				"box": {
					"id": "lfps",
					"maxclass": "live.comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						760.0,
						140.0,
						26.0,
						16.0
					],
					"presentation": 1,
					"presentation_rect": [
						84.0,
						45.0,
						26.0,
						16.0
					],
					"text": "fps"
				}
			},
			{
				"box": {
					"id": "fps",
					"maxclass": "live.numbox",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"annotation": "Frames per second of the movie.",
					"patching_rect": [
						760.0,
						180.0,
						26.0,
						15.0
					],
					"presentation": 1,
					"presentation_rect": [
						110.0,
						45.0,
						26.0,
						15.0
					],
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "record% fps",
							"parameter_shortname": "fps",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 240.0,
							"parameter_unitstyle": 1
						}
					},
					"varname": "record% fps"
				}
			},
			{
				"box": {
					"id": "rfps",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"patching_rect": [
						760.0,
						230.0,
						138.0,
						22.0
					],
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"text": "j.remote framerate",
					"varname": "framerate"
				}
			},
			{
				"box": {
					"id": "rt",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"annotation": "Realtime: the movie follows the clock instead of counting the frames.",
					"patching_rect": [
						960.0,
						180.0,
						42.0,
						15.0
					],
					"presentation": 1,
					"presentation_rect": [
						138.0,
						45.0,
						42.0,
						15.0
					],
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "record% realtime",
							"parameter_shortname": "realtime",
							"parameter_type": 2,
							"parameter_enum": [
								"Off",
								"On"
							],
							"parameter_mmax": 1
						}
					},
					"varname": "record% realtime",
					"text": "realtime",
					"texton": "realtime"
				}
			},
			{
				"box": {
					"id": "rrt",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"patching_rect": [
						960.0,
						230.0,
						131.0,
						22.0
					],
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"text": "j.remote realtime",
					"varname": "realtime"
				}
			},
			{
				"box": {
					"id": "ip",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"annotation": "Interpolate when the picture is scaled to the size of the movie.",
					"patching_rect": [
						1140.0,
						180.0,
						28.0,
						15.0
					],
					"presentation": 1,
					"presentation_rect": [
						182.0,
						45.0,
						28.0,
						15.0
					],
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "record% interp",
							"parameter_shortname": "interp",
							"parameter_type": 2,
							"parameter_enum": [
								"Off",
								"On"
							],
							"parameter_mmax": 1
						}
					},
					"varname": "record% interp",
					"text": "interp",
					"texton": "interp"
				}
			},
			{
				"box": {
					"id": "rip",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"patching_rect": [
						1140.0,
						230.0,
						117.0,
						22.0
					],
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"text": "j.remote interp",
					"varname": "interp"
				}
			},
			{
				"box": {
					"id": "codec",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"annotation": "Codec of the movie.",
					"patching_rect": [
						760.0,
						380.0,
						80.0,
						15.0
					],
					"presentation": 1,
					"presentation_rect": [
						8.0,
						27.75,
						72.0,
						15.0
					],
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "record% codec",
							"parameter_shortname": "codec",
							"parameter_type": 2,
							"parameter_enum": [
								"jpeg",
								"h264",
								"prores4444",
								"prores422"
							],
							"parameter_mmax": 3
						}
					},
					"varname": "record% codec"
				}
			},
			{
				"box": {
					"id": "list",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"patching_rect": [
						760.0,
						300.0,
						138.0,
						22.0
					],
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"text": "j.remote codeclist"
				}
			},
			{
				"box": {
					"id": "range",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						760.0,
						330.0,
						180.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "prepend _parameter_range"
				}
			},
			{
				"box": {
					"id": "rcodec",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"patching_rect": [
						760.0,
						410.0,
						110.0,
						22.0
					],
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"text": "j.remote codec",
					"varname": "codec"
				}
			},
			{
				"box": {
					"id": "old",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						920.0,
						440.0,
						117.0,
						22.0
					],
					"outlettype": [
						"",
						""
					],
					"text": "route photojpeg"
				}
			},
			{
				"box": {
					"id": "jp",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						890.0,
						480.0,
						40.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "jpeg"
				}
			},
			{
				"box": {
					"id": "cs",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						920.0,
						520.0,
						131.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "prepend setsymbol"
				}
			},
			{
				"box": {
					"id": "quality",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"annotation": "Quality of the codec. It has no effect on macOS.",
					"patching_rect": [
						1140.0,
						360.0,
						80.0,
						15.0
					],
					"presentation": 1,
					"presentation_rect": [
						8.0,
						45.0,
						72.0,
						15.0
					],
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "record% quality",
							"parameter_shortname": "quality",
							"parameter_type": 2,
							"parameter_enum": [
								"lossless",
								"max",
								"high",
								"normal",
								"low",
								"min"
							],
							"parameter_mmax": 5
						}
					},
					"varname": "record% quality"
				}
			},
			{
				"box": {
					"id": "rq",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"patching_rect": [
						1140.0,
						410.0,
						124.0,
						22.0
					],
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"text": "j.remote quality",
					"varname": "quality"
				}
			},
			{
				"box": {
					"id": "qs",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						1140.0,
						480.0,
						131.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "prepend setsymbol"
				}
			},
			{
				"box": {
					"id": "in",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"patching_rect": [
						20.0,
						140.0,
						24.0,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "view",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						20.0,
						180.0,
						60.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "j.view"
				}
			},
			{
				"box": {
					"id": "out",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						100.0,
						210.0,
						24.0,
						22.0
					]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"state",
						0
					],
					"destination": [
						"rec",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"rec",
						0
					],
					"destination": [
						"sel",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"sel",
						0
					],
					"destination": [
						"write",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"sel",
						1
					],
					"destination": [
						"stop",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"time",
						1
					],
					"destination": [
						"clock",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"clock",
						0
					],
					"destination": [
						"fmt",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"clock",
						1
					],
					"destination": [
						"fmt",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"clock",
						2
					],
					"destination": [
						"fmt",
						2
					]
				}
			},
			{
				"patchline": {
					"source": [
						"fmt",
						0
					],
					"destination": [
						"ton",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ton",
						0
					],
					"destination": [
						"rec",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"w",
						0
					],
					"destination": [
						"pak",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"h",
						0
					],
					"destination": [
						"pak",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pak",
						0
					],
					"destination": [
						"dim",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"dim",
						1
					],
					"destination": [
						"un",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"un",
						0
					],
					"destination": [
						"sw",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"un",
						1
					],
					"destination": [
						"sh",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"sw",
						0
					],
					"destination": [
						"w",
						0
					],
					"midpoints": [
						429.5,
						390.0,
						406.0,
						390.0,
						406.0,
						172.0,
						429.5,
						172.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"sh",
						0
					],
					"destination": [
						"h",
						0
					],
					"midpoints": [
						589.5,
						390.0,
						566.0,
						390.0,
						566.0,
						172.0,
						589.5,
						172.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"fps",
						0
					],
					"destination": [
						"rfps",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"rfps",
						0
					],
					"destination": [
						"fps",
						0
					],
					"midpoints": [
						769.5,
						260.0,
						746.0,
						260.0,
						746.0,
						172.0,
						769.5,
						172.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"rt",
						0
					],
					"destination": [
						"rrt",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"rrt",
						0
					],
					"destination": [
						"rt",
						0
					],
					"midpoints": [
						969.5,
						260.0,
						946.0,
						260.0,
						946.0,
						172.0,
						969.5,
						172.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ip",
						0
					],
					"destination": [
						"rip",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"rip",
						0
					],
					"destination": [
						"ip",
						0
					],
					"midpoints": [
						1149.5,
						260.0,
						1126.0,
						260.0,
						1126.0,
						172.0,
						1149.5,
						172.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"list",
						1
					],
					"destination": [
						"range",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"range",
						0
					],
					"destination": [
						"codec",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"codec",
						1
					],
					"destination": [
						"rcodec",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"rcodec",
						1
					],
					"destination": [
						"old",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"old",
						0
					],
					"destination": [
						"jp",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"jp",
						0
					],
					"destination": [
						"cs",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"old",
						1
					],
					"destination": [
						"cs",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"cs",
						0
					],
					"destination": [
						"codec",
						0
					],
					"midpoints": [
						929.5,
						550.0,
						746.0,
						550.0,
						746.0,
						372.0,
						769.5,
						372.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"quality",
						1
					],
					"destination": [
						"rq",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"rq",
						1
					],
					"destination": [
						"qs",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"qs",
						0
					],
					"destination": [
						"quality",
						0
					],
					"midpoints": [
						1149.5,
						510.0,
						1126.0,
						510.0,
						1126.0,
						352.0,
						1149.5,
						352.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"in",
						0
					],
					"destination": [
						"view",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"view",
						0
					],
					"destination": [
						"out",
						0
					]
				}
			}
		],
		"autosave": 0
	}
}
