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
			60.0,
			100.0,
			940.0,
			700.0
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
					"comment": "",
					"id": "obj-15",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						40.0,
						40.0,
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
					"id": "obj-1005",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						40.0,
						90.0,
						104.0,
						22.0
					],
					"style": "",
					"text": "j.in 1 @tags video"
				}
			},
			{
				"box": {
					"id": "split",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"patching_rect": [
						40.0,
						140.0,
						340.0,
						22.0
					],
					"text": "t l l l",
					"outlettype": [
						"",
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "size",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 1,
					"patching_rect": [
						361.0,
						200.0,
						85.0,
						22.0
					],
					"text": "j.video_size",
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "rr",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 1,
					"patching_rect": [
						150.0,
						200.0,
						65.0,
						22.0
					],
					"text": "r #0_rec",
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "gate",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						200.0,
						250.0,
						30.0,
						22.0
					],
					"text": "gate",
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "read",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						211.0,
						320.0,
						115.0,
						22.0
					],
					"text": "j.texture_readback",
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "rs",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 1,
					"patching_rect": [
						100.0,
						345.0,
						75.0,
						22.0
					],
					"text": "r #0_scale",
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "scale",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						211.0,
						390.0,
						160.0,
						22.0
					],
					"text": "jit.matrix 4 char 640 480",
					"outlettype": [
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "rm",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 1,
					"patching_rect": [
						390.0,
						390.0,
						85.0,
						22.0
					],
					"text": "r #0_record",
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-19",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"jit_matrix",
						""
					],
					"patching_rect": [
						211.0,
						460.0,
						65.0,
						22.0
					],
					"style": "",
					"text": "jit.record"
				}
			},
			{
				"box": {
					"id": "controls",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						40.0,
						520.0,
						110.0,
						22.0
					],
					"text": "j.video_controls",
					"outlettype": [
						""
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
						40.0,
						570.0,
						130.0,
						22.0
					],
					"style": "",
					"text": "j.out 1 @tags video"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-18",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						40.0,
						620.0,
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
					"id": "obj-21",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						600.0,
						570.0,
						270.0,
						36.0
					],
					"style": "",
					"text": "j.model @description \"Record video to QuickTime movie.\" @amenities none"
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
						600.0,
						620.0,
						25.0,
						25.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"id": "picture",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 0,
					"patching_rect": [
						520.0,
						250.0,
						110.0,
						22.0
					],
					"text": "p picture_settings",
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
							100.0,
							100.0,
							960.0,
							420.0
						],
						"gridsize": [
							5.0,
							5.0
						],
						"boxes": [
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-60",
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
										400.0,
										35.0
									],
									"style": "",
									"text": "j.parameter dim @type array @repetitions/filter 0 @description \"Resolution of captured image\"",
									"varname": "camera/size"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-25",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20.0,
										110.0,
										85.0,
										22.0
									],
									"style": "",
									"text": "prepend dim"
								}
							},
							{
								"box": {
									"id": "s1",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20.0,
										160.0,
										75.0,
										22.0
									],
									"text": "s #0_scale"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-1018",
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
										20.0,
										400.0,
										35.0
									],
									"style": "",
									"text": "j.parameter interp @type boolean @default 0 @description \"Interpolate (flag).\"",
									"varname": "interp"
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
										460.0,
										75.0,
										95.0,
										22.0
									],
									"style": "",
									"text": "prepend interp"
								}
							},
							{
								"box": {
									"id": "t1",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [
										460.0,
										120.0,
										95.0,
										22.0
									],
									"text": "t l l",
									"outlettype": [
										"",
										""
									]
								}
							},
							{
								"box": {
									"id": "s2",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										460.0,
										170.0,
										85.0,
										22.0
									],
									"text": "s #0_record"
								}
							},
							{
								"box": {
									"id": "s3",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										600.0,
										220.0,
										75.0,
										22.0
									],
									"text": "s #0_scale"
								}
							},
							{
								"box": {
									"id": "td",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [
										20.0,
										68.0,
										85.0,
										22.0
									],
									"outlettype": [
										"",
										""
									],
									"text": "t l l"
								}
							},
							{
								"box": {
									"id": "both",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										130.0,
										110.0,
										200.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "if $f1 > 0. && $f2 > 0. then bang"
								}
							},
							{
								"box": {
									"id": "sd",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										130.0,
										150.0,
										90.0,
										22.0
									],
									"text": "s #0_dimset"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-60",
										0
									],
									"destination": [
										"td",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-25",
										0
									],
									"destination": [
										"s1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1018",
										0
									],
									"destination": [
										"obj-22",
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
										"t1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t1",
										0
									],
									"destination": [
										"s2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t1",
										1
									],
									"destination": [
										"s3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"td",
										0
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"td",
										1
									],
									"destination": [
										"both",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"both",
										0
									],
									"destination": [
										"sd",
										0
									]
								}
							}
						]
					}
				}
			},
			{
				"box": {
					"id": "recording",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 0,
					"patching_rect": [
						520.0,
						290.0,
						125.0,
						22.0
					],
					"text": "p recording_settings",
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
							100.0,
							100.0,
							960.0,
							420.0
						],
						"gridsize": [
							5.0,
							5.0
						],
						"boxes": [
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-1021",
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
										290.0,
										50.0
									],
									"style": "",
									"text": "j.parameter framerate @type decimal @default 25 @repetitions/filter 1 @description Framerate",
									"varname": "framerate"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-1023",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										330.0,
										20.0,
										290.0,
										35.0
									],
									"style": "",
									"text": "j.parameter codec @type string @default photojpeg @description \"Codec type.\"",
									"varname": "codec"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-1022",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										640.0,
										20.0,
										290.0,
										35.0
									],
									"style": "",
									"text": "j.parameter quality @type string @default high @description \"Codec quality.\"",
									"varname": "quality"
								}
							},
							{
								"box": {
									"id": "jp",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [
										330.0,
										80.0,
										95.0,
										22.0
									],
									"text": "route photojpeg",
									"outlettype": [
										"",
										""
									]
								}
							},
							{
								"box": {
									"id": "m1",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										330.0,
										125.0,
										40.0,
										22.0
									],
									"text": "jpeg",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-10",
									"maxclass": "newobj",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20.0,
										180.0,
										630.0,
										22.0
									],
									"style": "",
									"text": "pak 30. jpeg high"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-1020",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20.0,
										240.0,
										330.0,
										35.0
									],
									"style": "",
									"text": "j.message write @description \"Start recording QuickTime movie.\""
								}
							},
							{
								"box": {
									"id": "t2",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 3,
									"patching_rect": [
										20.0,
										300.0,
										200.0,
										22.0
									],
									"text": "t b l b",
									"outlettype": [
										"",
										"",
										""
									]
								}
							},
							{
								"box": {
									"id": "c1",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										100.0,
										340.0,
										85.0,
										22.0
									],
									"text": "s #0_check"
								}
							},
							{
								"box": {
									"id": "m2",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										201.0,
										340.0,
										30.0,
										22.0
									],
									"text": "1",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-4",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"write"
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
											40.0,
											104.0,
											208.0,
											174.0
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
													"fontname": "Arial",
													"fontsize": 12.0,
													"id": "obj-1",
													"maxclass": "newobj",
													"numinlets": 1,
													"numoutlets": 1,
													"outlettype": [
														""
													],
													"patching_rect": [
														113.0,
														74.0,
														79.0,
														21.0
													],
													"style": "",
													"text": "prepend write"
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
														"write"
													],
													"patching_rect": [
														50.0,
														74.0,
														43.0,
														21.0
													],
													"style": "",
													"text": "t write"
												}
											},
											{
												"box": {
													"fontname": "Arial",
													"fontsize": 12.0,
													"id": "obj-3",
													"maxclass": "newobj",
													"numinlets": 4,
													"numoutlets": 4,
													"outlettype": [
														"bang",
														"bang",
														"bang",
														""
													],
													"patching_rect": [
														50.0,
														44.0,
														83.0,
														21.0
													],
													"style": "",
													"text": "sel bang 0. 0"
												}
											},
											{
												"box": {
													"comment": "",
													"id": "obj-4",
													"maxclass": "inlet",
													"numinlets": 0,
													"numoutlets": 1,
													"outlettype": [
														""
													],
													"patching_rect": [
														50.0,
														12.0,
														25.0,
														25.0
													],
													"style": ""
												}
											},
											{
												"box": {
													"comment": "",
													"id": "obj-5",
													"maxclass": "outlet",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [
														50.0,
														110.0,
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
														"obj-5",
														0
													],
													"disabled": 0,
													"hidden": 0,
													"midpoints": [
														122.5,
														100.5,
														59.5,
														100.5
													],
													"source": [
														"obj-1",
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
														"obj-3",
														3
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
														"obj-3",
														2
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
														"obj-3",
														1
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
														"obj-3",
														0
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
											}
										]
									},
									"patching_rect": [
										20.0,
										340.0,
										65.0,
										22.0
									],
									"saved_object_attributes": {
										"description": "",
										"digest": "",
										"fontname": "Verdana",
										"fontsize": 10.0,
										"globalpatchername": "",
										"style": "",
										"tags": ""
									},
									"style": "",
									"text": "p format"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-8",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20.0,
										400.0,
										50.0,
										22.0
									],
									"style": "",
									"text": "zl join"
								}
							},
							{
								"box": {
									"id": "s4",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20.0,
										450.0,
										85.0,
										22.0
									],
									"text": "s #0_record"
								}
							},
							{
								"box": {
									"id": "s5",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										201.0,
										390.0,
										65.0,
										22.0
									],
									"text": "s #0_rec"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-1019",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										430.0,
										240.0,
										330.0,
										35.0
									],
									"style": "",
									"text": "j.message stop @description \"Stop recording QuickTime movie.\""
								}
							},
							{
								"box": {
									"id": "t3",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 3,
									"patching_rect": [
										430.0,
										300.0,
										200.0,
										22.0
									],
									"text": "t b b b",
									"outlettype": [
										"",
										"",
										""
									]
								}
							},
							{
								"box": {
									"id": "c2",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										500.0,
										340.0,
										85.0,
										22.0
									],
									"text": "s #0_check"
								}
							},
							{
								"box": {
									"id": "m3",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										611.0,
										340.0,
										30.0,
										22.0
									],
									"text": "0",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-34",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										430.0,
										340.0,
										40.0,
										22.0
									],
									"style": "",
									"text": "stop"
								}
							},
							{
								"box": {
									"id": "s6",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										430.0,
										400.0,
										85.0,
										22.0
									],
									"text": "s #0_record"
								}
							},
							{
								"box": {
									"id": "s7",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										611.0,
										400.0,
										65.0,
										22.0
									],
									"text": "s #0_rec"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-1017",
									"linecount": 2,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										700.0,
										80.0,
										330.0,
										35.0
									],
									"style": "",
									"text": "j.parameter realtime @type boolean @default 0 @description \"Realtime (flag). When enabled internal clock is used.\"",
									"varname": "realtime"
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
										700.0,
										135.0,
										105.0,
										22.0
									],
									"style": "",
									"text": "prepend realtime"
								}
							},
							{
								"box": {
									"id": "s8",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										700.0,
										180.0,
										85.0,
										22.0
									],
									"text": "s #0_record"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-1021",
										0
									],
									"destination": [
										"obj-10",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1023",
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
										"m1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m1",
										0
									],
									"destination": [
										"obj-10",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"jp",
										1
									],
									"destination": [
										"obj-10",
										1
									],
									"midpoints": [
										415.5,
										165.0,
										335.0,
										165.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1022",
										0
									],
									"destination": [
										"obj-10",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										0
									],
									"destination": [
										"obj-8",
										1
									],
									"midpoints": [
										29.5,
										215.0,
										10.0,
										215.0,
										10.0,
										390.0,
										60.5,
										390.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1020",
										0
									],
									"destination": [
										"t2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t2",
										2
									],
									"destination": [
										"m2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t2",
										0
									],
									"destination": [
										"c1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m2",
										0
									],
									"destination": [
										"s5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t2",
										1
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
										"obj-4",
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
										"s4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1019",
										0
									],
									"destination": [
										"t3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t3",
										2
									],
									"destination": [
										"m3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t3",
										0
									],
									"destination": [
										"c2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m3",
										0
									],
									"destination": [
										"s7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"t3",
										1
									],
									"destination": [
										"obj-34",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-34",
										0
									],
									"destination": [
										"s6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1017",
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
										"obj-7",
										0
									],
									"destination": [
										"s8",
										0
									]
								}
							}
						]
					}
				}
			},
			{
				"box": {
					"id": "answers",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						257.0,
						520.0,
						110.0,
						22.0
					],
					"text": "p recorder_answers",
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
							100.0,
							100.0,
							960.0,
							420.0
						],
						"gridsize": [
							5.0,
							5.0
						],
						"boxes": [
							{
								"box": {
									"id": "in",
									"maxclass": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										20.0,
										30.0,
										30.0
									],
									"outlettype": [
										""
									],
									"comment": "from the recorder",
									"index": 1
								}
							},
							{
								"box": {
									"id": "rt",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 4,
									"patching_rect": [
										20.0,
										90.0,
										200.0,
										22.0
									],
									"text": "route codeclist engine time",
									"outlettype": [
										"",
										"",
										"",
										""
									]
								}
							},
							{
								"box": {
									"id": "st",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										800.0,
										135.0,
										75.0,
										22.0
									],
									"text": "s #0_time"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-11",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20.0,
										150.0,
										180.0,
										22.0
									],
									"style": "",
									"text": "j.return codeclist @type generic"
								}
							},
							{
								"box": {
									"id": "av",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [
										260.0,
										190.0,
										55.0,
										22.0
									],
									"text": "sel avf",
									"outlettype": [
										"",
										""
									]
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-5",
									"linecount": 2,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										360.0,
										150.0,
										420.0,
										35.0
									],
									"style": "",
									"text": "j.return dump @description \"Messages dumped from jit.record.\""
								}
							},
							{
								"box": {
									"id": "m4",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										260.0,
										240.0,
										190.0,
										22.0
									],
									"text": "jpeg h264 prores4444 prores422",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-13",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										550.0,
										240.0,
										95.0,
										22.0
									],
									"style": "",
									"text": "getcodeclist"
								}
							},
							{
								"box": {
									"id": "s9",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										550.0,
										290.0,
										85.0,
										22.0
									],
									"text": "s #0_record"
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
										"bang",
										"bang"
									],
									"patching_rect": [
										700.0,
										190.0,
										45.0,
										22.0
									],
									"style": "",
									"text": "j.init"
								}
							},
							{
								"box": {
									"id": "m5",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										700.0,
										240.0,
										65.0,
										22.0
									],
									"text": "getengine",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "s10",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										700.0,
										290.0,
										85.0,
										22.0
									],
									"text": "s #0_record"
								}
							},
							{
								"box": {
									"id": "sc",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										260.0,
										340.0,
										85.0,
										22.0
									],
									"text": "s #0_codecs"
								}
							},
							{
								"box": {
									"id": "rcl",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										250.0,
										90.0,
										85.0,
										22.0
									],
									"text": "r #0_codecs",
									"outlettype": [
										""
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"in",
										0
									],
									"destination": [
										"rt",
										0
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
										"obj-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"rt",
										1
									],
									"destination": [
										"av",
										0
									],
									"midpoints": [
										90.5,
										135.0,
										269.5,
										135.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"rt",
										3
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"rt",
										2
									],
									"destination": [
										"st",
										0
									],
									"midpoints": [
										150.5,
										118.0,
										809.5,
										118.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"av",
										0
									],
									"destination": [
										"m4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"av",
										1
									],
									"destination": [
										"obj-13",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"s9",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-6",
										0
									],
									"destination": [
										"m5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m5",
										0
									],
									"destination": [
										"s10",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m4",
										0
									],
									"destination": [
										"sc",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"rcl",
										0
									],
									"destination": [
										"obj-11",
										0
									]
								}
							}
						]
					}
				}
			},
			{
				"box": {
					"id": "h0",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						90.0,
						40.0,
						55.0,
						20.0
					],
					"text": "Inputs",
					"fontsize": 12.0
				}
			},
			{
				"box": {
					"id": "h1",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						520.0,
						222.0,
						60.0,
						20.0
					],
					"text": "Settings",
					"fontsize": 12.0
				}
			},
			{
				"box": {
					"id": "h2",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						130.0,
						460.0,
						65.0,
						20.0
					],
					"text": "Recorder",
					"fontsize": 12.0
				}
			},
			{
				"box": {
					"id": "h3",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						90.0,
						620.0,
						55.0,
						20.0
					],
					"text": "Output",
					"fontsize": 12.0
				}
			},
			{
				"box": {
					"id": "progress",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 0,
					"patching_rect": [
						520.0,
						330.0,
						80.0,
						22.0
					],
					"text": "p progress",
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
							100.0,
							100.0,
							960.0,
							420.0
						],
						"gridsize": [
							5.0,
							5.0
						],
						"boxes": [
							{
								"box": {
									"id": "r1",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										20.0,
										75.0,
										22.0
									],
									"text": "r #0_time",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "none",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [
										20.0,
										70.0,
										150.0,
										22.0
									],
									"text": "route bang",
									"outlettype": [
										"",
										""
									]
								}
							},
							{
								"box": {
									"id": "n0",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										120.0,
										30.0,
										22.0
									],
									"text": "0",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "tf",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [
										150.0,
										120.0,
										120.0,
										22.0
									],
									"text": "t b f",
									"outlettype": [
										"",
										""
									]
								}
							},
							{
								"box": {
									"id": "div",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										260.0,
										170.0,
										50.0,
										22.0
									],
									"text": "/ 600.",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "rt1",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										260.0,
										220.0,
										330.0,
										50.0
									],
									"text": "j.return file/time @type decimal @dataspace time @unit s @description \"Elapsed time for current recording, expressed in seconds.\"",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "n1",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										150.0,
										170.0,
										30.0,
										22.0
									],
									"text": "1",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "ch",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 3,
									"patching_rect": [
										20.0,
										290.0,
										55.0,
										22.0
									],
									"text": "change",
									"outlettype": [
										"",
										"",
										""
									]
								}
							},
							{
								"box": {
									"id": "tri",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 3,
									"patching_rect": [
										20.0,
										340.0,
										200.0,
										22.0
									],
									"text": "t i i i",
									"outlettype": [
										"",
										"",
										""
									]
								}
							},
							{
								"box": {
									"id": "s5",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										201.0,
										400.0,
										65.0,
										22.0
									],
									"text": "s #0_rec"
								}
							},
							{
								"box": {
									"id": "rt2",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										110.0,
										450.0,
										300.0,
										35.0
									],
									"text": "j.return file/recording @type boolean @description \"1 while a movie is being written.\"",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "met",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										500.0,
										65.0,
										22.0
									],
									"text": "metro 200",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "g1",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										550.0,
										55.0,
										22.0
									],
									"text": "gettime",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "s6",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20.0,
										600.0,
										85.0,
										22.0
									],
									"text": "s #0_record"
								}
							},
							{
								"box": {
									"id": "r2",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										640.0,
										20.0,
										80.0,
										22.0
									],
									"text": "r #0_check",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "tc",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [
										640.0,
										70.0,
										100.0,
										22.0
									],
									"text": "t b b",
									"outlettype": [
										"",
										""
									]
								}
							},
							{
								"box": {
									"id": "reset",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										721.0,
										120.0,
										45.0,
										22.0
									],
									"text": "set -1",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "g2",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										640.0,
										550.0,
										55.0,
										22.0
									],
									"text": "gettime",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "s7",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										640.0,
										600.0,
										85.0,
										22.0
									],
									"text": "s #0_record"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"r1",
										0
									],
									"destination": [
										"none",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"none",
										0
									],
									"destination": [
										"n0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"none",
										1
									],
									"destination": [
										"tf",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"tf",
										1
									],
									"destination": [
										"div",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"div",
										0
									],
									"destination": [
										"rt1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"tf",
										0
									],
									"destination": [
										"n1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"n0",
										0
									],
									"destination": [
										"ch",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"n1",
										0
									],
									"destination": [
										"ch",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ch",
										0
									],
									"destination": [
										"tri",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"tri",
										2
									],
									"destination": [
										"s5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"tri",
										1
									],
									"destination": [
										"rt2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"tri",
										0
									],
									"destination": [
										"met",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"met",
										0
									],
									"destination": [
										"g1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"g1",
										0
									],
									"destination": [
										"s6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"r2",
										0
									],
									"destination": [
										"tc",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"tc",
										1
									],
									"destination": [
										"reset",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"reset",
										0
									],
									"destination": [
										"ch",
										0
									],
									"midpoints": [
										730.5,
										280.0,
										29.5,
										280.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"tc",
										0
									],
									"destination": [
										"g2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"g2",
										0
									],
									"destination": [
										"s7",
										0
									]
								}
							}
						]
					}
				}
			},
			{
				"box": {
					"id": "once",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						361.0,
						250.0,
						85.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "p size_once",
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
							120.0,
							120.0,
							520.0,
							380.0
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
									"id": "in",
									"maxclass": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										40.0,
										30.0,
										25.0,
										22.0
									],
									"outlettype": [
										""
									],
									"comment": "dim from the size of the input"
								}
							},
							{
								"box": {
									"id": "ds",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										260.0,
										30.0,
										90.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "r #0_dimset"
								}
							},
							{
								"box": {
									"id": "rd",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [
										40.0,
										58.0,
										65.0,
										22.0
									],
									"outlettype": [
										"",
										""
									],
									"text": "route dim"
								}
							},
							{
								"box": {
									"id": "ok",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										40.0,
										86.0,
										210.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "if $i1 > 0 && $i2 > 0 then $i1 $i2"
								}
							},
							{
								"box": {
									"id": "pd",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										40.0,
										114.0,
										80.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "prepend dim"
								}
							},
							{
								"box": {
									"id": "tr",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [
										40.0,
										142.0,
										90.0,
										22.0
									],
									"outlettype": [
										"",
										""
									],
									"text": "t b l"
								}
							},
							{
								"box": {
									"id": "g2",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										260.0,
										225.0,
										55.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "gate 1 1"
								}
							},
							{
								"box": {
									"id": "g1",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										111.0,
										315.0,
										55.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "gate 1 1"
								}
							},
							{
								"box": {
									"id": "z",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										260.0,
										265.0,
										30.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "0"
								}
							},
							{
								"box": {
									"id": "tt",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [
										40.0,
										180.0,
										40.0,
										22.0
									],
									"outlettype": [
										"",
										""
									],
									"text": "t 0 1"
								}
							},
							{
								"box": {
									"id": "out",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										147.0,
										355.0,
										25.0,
										22.0
									],
									"comment": "dim to use"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"in",
										0
									],
									"destination": [
										"rd",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"rd",
										0
									],
									"destination": [
										"ok",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ok",
										0
									],
									"destination": [
										"pd",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pd",
										0
									],
									"destination": [
										"tr",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"tr",
										1
									],
									"destination": [
										"g1",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"tr",
										0
									],
									"destination": [
										"tt",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"tt",
										1
									],
									"destination": [
										"g1",
										0
									],
									"midpoints": [
										70.5,
										215.0,
										120.5,
										215.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"tt",
										0
									],
									"destination": [
										"g2",
										0
									],
									"midpoints": [
										49.5,
										210.0,
										269.5,
										210.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ds",
										0
									],
									"destination": [
										"g2",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"g2",
										0
									],
									"destination": [
										"z",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"z",
										0
									],
									"destination": [
										"g1",
										0
									],
									"midpoints": [
										269.5,
										300.0,
										120.5,
										300.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"g1",
										0
									],
									"destination": [
										"out",
										0
									]
								}
							}
						]
					}
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"obj-15",
						0
					],
					"destination": [
						"obj-1005",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1005",
						0
					],
					"destination": [
						"split",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"split",
						2
					],
					"destination": [
						"size",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"split",
						1
					],
					"destination": [
						"gate",
						1
					],
					"midpoints": [
						210.5,
						180.0,
						220.5,
						180.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"split",
						0
					],
					"destination": [
						"controls",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"rr",
						0
					],
					"destination": [
						"gate",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"gate",
						0
					],
					"destination": [
						"read",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"read",
						0
					],
					"destination": [
						"scale",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"once",
						0
					],
					"destination": [
						"scale",
						0
					],
					"midpoints": [
						370.5,
						370.0,
						220.5,
						370.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"rs",
						0
					],
					"destination": [
						"scale",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"scale",
						0
					],
					"destination": [
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"rm",
						0
					],
					"destination": [
						"obj-19",
						0
					],
					"midpoints": [
						399.5,
						440.0,
						220.5,
						440.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-19",
						1
					],
					"destination": [
						"answers",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"controls",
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
						"obj-1002",
						0
					],
					"destination": [
						"obj-18",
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
						"obj-20",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"size",
						0
					],
					"destination": [
						"once",
						0
					]
				}
			}
		]
	}
}
