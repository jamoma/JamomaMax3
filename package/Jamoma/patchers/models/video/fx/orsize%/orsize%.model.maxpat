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
			274.0,
			52.0,
			740.0,
			613.0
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
					"comment": "Video in",
					"id": "obj-15",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						104.0,
						50.0,
						25.0,
						25.0
					]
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
						104.0,
						98.0,
						104.0,
						22.0
					],
					"text": "j.in 1 @tags video"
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
						104.0,
						494.0,
						111.0,
						22.0
					],
					"text": "j.out 1 @tags video"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-42",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						400.0,
						494.0,
						300.0,
						35.5
					],
					"text": "j.model @description \"Orientation and size of video\" @amenities none",
					"varname": "j.model"
				}
			},
			{
				"box": {
					"comment": "Zoom-rotation output",
					"id": "obj-6",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						400.0,
						548.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "Zoom-rotation output",
					"id": "obj-10",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						104.0,
						548.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"id": "obj-m13-1",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						104.0,
						142.0,
						270.0,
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
					"id": "obj-m13-2",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						104.0,
						450.0,
						270.0,
						22.0
					],
					"outlettype": [
						"jit_gl_texture"
					],
					"text": "j.video_controls"
				}
			},
			{
				"box": {
					"id": "obj-m13-3",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						104.0,
						186.0,
						61.0,
						22.0
					],
					"outlettype": [
						"",
						""
					],
					"text": "j.fx_ready"
				}
			},
			{
				"box": {
					"id": "obj-m13-4",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						104.0,
						274.0,
						76.0,
						22.0
					],
					"outlettype": [
						"jit_gl_texture",
						""
					],
					"text": "jit.fx.dimmap"
				}
			},
			{
				"box": {
					"id": "obj-m13-5",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						104.0,
						318.0,
						61.0,
						22.0
					],
					"outlettype": [
						"",
						""
					],
					"text": "j.fx_ready"
				}
			},
			{
				"box": {
					"id": "obj-m13-6",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						104.0,
						406.0,
						54.0,
						22.0
					],
					"outlettype": [
						"jit_gl_texture",
						""
					],
					"text": "jit.fx.rota"
				}
			},
			{
				"box": {
					"id": "obj-m13-7",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						228.0,
						230.0,
						101.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "p flip_parameters",
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 6,
							"minor": 1,
							"revision": 7,
							"architecture": "x86"
						},
						"classnamespace": "box",
						"rect": [
							100.0,
							100.0,
							960.0,
							363.0
						],
						"default_fontsize": 12.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 0,
						"gridsize": [
							5.0,
							5.0
						],
						"gridsnaponopen": 0,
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
									"outlettype": [
										""
									],
									"comment": "bang: send every value"
								}
							},
							{
								"box": {
									"id": "obj-2",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20.0,
										298.0,
										25.0,
										25.0
									],
									"comment": "messages for the effect"
								}
							},
							{
								"box": {
									"id": "obj-3",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 3,
									"patching_rect": [
										20.0,
										64.0,
										700.0,
										22.0
									],
									"outlettype": [
										"",
										"",
										""
									],
									"text": "t b b b"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-4",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20.0,
										108.0,
										280.0,
										36.0
									],
									"text": "j.parameter mirror @type boolean @description \"Mirror image\"",
									"varname": "mirror[1]",
									"linecount": 2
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
										330.0,
										108.0,
										280.0,
										36.0
									],
									"text": "j.parameter rotate2 @type boolean @description \"Flip vertical\"",
									"varname": "rotate2[1]"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-6",
									"linecount": 2,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										640.0,
										108.0,
										280.0,
										36.0
									],
									"text": "j.parameter rotate1 @type boolean @description \"Swap the x and y axes\"",
									"varname": "rotate1[1]"
								}
							},
							{
								"box": {
									"id": "obj-7",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										210.0,
										48.0,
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
									"id": "obj-8",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										254.0,
										85.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "prepend invert"
								}
							},
							{
								"box": {
									"id": "obj-9",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [
										330.0,
										166.0,
										28.0,
										22.0
									],
									"outlettype": [
										"",
										""
									],
									"text": "t b i"
								}
							},
							{
								"box": {
									"id": "obj-10",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 3,
									"patching_rect": [
										640.0,
										166.0,
										44.0,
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
									"id": "obj-11",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										640.0,
										210.0,
										52.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "map 1 0"
								}
							},
							{
								"box": {
									"id": "obj-12",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										760.0,
										210.0,
										52.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "map 0 1"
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
										"obj-4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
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
										"obj-3",
										2
									],
									"destination": [
										"obj-6",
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
										"obj-7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										0
									],
									"destination": [
										"obj-9",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										1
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
										"obj-9",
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
										"obj-2",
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
										"obj-10",
										0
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
										"obj-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										1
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
										"obj-11",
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
										"obj-12",
										0
									],
									"destination": [
										"obj-2",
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
					"id": "obj-m13-8",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						228.0,
						362.0,
						126.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "p rotation_parameters",
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 6,
							"minor": 1,
							"revision": 7,
							"architecture": "x86"
						},
						"classnamespace": "box",
						"rect": [
							100.0,
							100.0,
							1155.0,
							477.0
						],
						"default_fontsize": 12.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 0,
						"gridsize": [
							5.0,
							5.0
						],
						"gridsnaponopen": 0,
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
									"outlettype": [
										""
									],
									"comment": "bang: send every value"
								}
							},
							{
								"box": {
									"id": "obj-2",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20.0,
										412.0,
										25.0,
										25.0
									],
									"comment": "messages for the effect"
								}
							},
							{
								"box": {
									"id": "obj-3",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 5,
									"patching_rect": [
										20.0,
										64.0,
										1028.0,
										22.0
									],
									"outlettype": [
										"",
										"",
										"",
										"",
										""
									],
									"text": "t b b b b b"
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
										20.0,
										108.0,
										230.0,
										62.0
									],
									"text": "j.parameter angle @type decimal @ramp/drive max @repetitions/filter 1 @range 0. 360. @clipmode none @description \"Rotate image - in degrees\"",
									"varname": "angle[1]"
								}
							},
							{
								"box": {
									"id": "obj-5",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										192.0,
										159.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "expr ($f1 / 360.) * -6.283185"
								}
							},
							{
								"box": {
									"id": "obj-6",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										236.0,
										83.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "prepend theta"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-7",
									"linecount": 4,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										270.0,
										108.0,
										230.0,
										62.0
									],
									"text": "j.parameter zoom @type array @repetitions/filter 1 @range 0. 10. @clipmode none @description \"Zoom image in XY direction.\"",
									"varname": "zoom[1]"
								}
							},
							{
								"box": {
									"id": "obj-8",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										270.0,
										192.0,
										85.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "prepend zoom"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-9",
									"linecount": 4,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										520.0,
										108.0,
										230.0,
										62.0
									],
									"text": "j.parameter offset @type array @repetitions/filter 1 @range -1. 1. @clipmode none @description \"Offset image in XY direction\"",
									"varname": "offset_x"
								}
							},
							{
								"box": {
									"id": "obj-10",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [
										520.0,
										192.0,
										74.0,
										22.0
									],
									"outlettype": [
										"",
										""
									],
									"text": "unpack 0. 0."
								}
							},
							{
								"box": {
									"id": "obj-11",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										520.0,
										280.0,
										55.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "pak 0. 0."
								}
							},
							{
								"box": {
									"id": "obj-12",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										520.0,
										324.0,
										85.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "prepend offset"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-13",
									"linecount": 14,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										770.0,
										108.0,
										230.0,
										192.0
									],
									"text": "j.parameter boundmode @type string @repetitions/filter 0 @description \"Boundary mode for values outside the range (0, width) (0, height). <br /> 0 = ignore: Values that exceed the limits are ignored.<br /> 1 = clear: Values that exceed the limits are set to 0.<br /> 2 = wrap: Values that exceed the limits are wrapped around to the opposite limit with a modulo operation.<br /> 3 = clip: Values are limited not to exceed width or height.<br /> 4 = fold: Values that exceed the limits are folded back in the opposite.\""
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-14",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patcher": {
										"fileversion": 1,
										"appversion": {
											"major": 6,
											"minor": 1,
											"revision": 7,
											"architecture": "x86"
										},
										"rect": [
											25.0,
											69.0,
											265.0,
											304.0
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
														50.0,
														100.0,
														91.0,
														19.0
													],
													"text": "prepend symbol"
												}
											},
											{
												"box": {
													"fontname": "Arial",
													"fontsize": 12.0,
													"id": "obj-22",
													"items": [
														"ignore",
														",",
														"clear",
														",",
														"wrap",
														",",
														"clip",
														",",
														"fold"
													],
													"maxclass": "umenu",
													"numinlets": 1,
													"numoutlets": 3,
													"outlettype": [
														"int",
														"",
														""
													],
													"parameter_enable": 0,
													"patching_rect": [
														50.0,
														125.0,
														67.0,
														19.0
													]
												}
											},
											{
												"box": {
													"fontname": "Arial",
													"fontsize": 12.0,
													"id": "obj-23",
													"maxclass": "message",
													"numinlets": 2,
													"numoutlets": 1,
													"outlettype": [
														""
													],
													"patching_rect": [
														50.0,
														150.0,
														84.0,
														17.0
													],
													"text": "boundmode $1"
												}
											},
											{
												"box": {
													"comment": "",
													"id": "obj-25",
													"maxclass": "inlet",
													"numinlets": 0,
													"numoutlets": 1,
													"outlettype": [
														""
													],
													"patching_rect": [
														50.0,
														40.0,
														25.0,
														25.0
													]
												}
											},
											{
												"box": {
													"comment": "",
													"id": "obj-26",
													"maxclass": "outlet",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [
														50.0,
														227.0,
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
														"obj-23",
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
														"obj-26",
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
														"obj-22",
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
											}
										]
									},
									"patching_rect": [
										770.0,
										322.0,
										82.0,
										22.0
									],
									"saved_object_attributes": {
										"default_fontface": 0,
										"default_fontname": "Verdana",
										"default_fontsize": 10.0,
										"description": "",
										"digest": "",
										"fontface": 0,
										"fontname": "Verdana",
										"fontsize": 10.0,
										"globalpatchername": "",
										"tags": ""
									},
									"text": "p boundmode"
								}
							},
							{
								"box": {
									"id": "obj-15",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										610.0,
										236.0,
										31.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "* -1."
								}
							},
							{
								"box": {
									"id": "obj-16",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										1030.0,
										368.0,
										85.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "anchor 0.5 0.5"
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
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										0
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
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
										"obj-8",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										2
									],
									"destination": [
										"obj-9",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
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
										"obj-10",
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
										"obj-11",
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
										"obj-3",
										3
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
										"obj-14",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										1
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-15",
										0
									],
									"destination": [
										"obj-11",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										4
									],
									"destination": [
										"obj-16",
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
										"obj-2",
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
										"obj-2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-12",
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
										"obj-14",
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
										"obj-16",
										0
									],
									"destination": [
										"obj-2",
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
					"id": "obj-m13-9",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						104.0,
						20.0,
						41.0,
						22.0
					],
					"text": "Inputs"
				}
			},
			{
				"box": {
					"id": "obj-m13-10",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						142.0,
						68.0,
						22.0
					],
					"text": "Processing"
				}
			},
			{
				"box": {
					"id": "obj-m13-11",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						494.0,
						45.0,
						22.0
					],
					"text": "Output"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"obj-42",
						0
					],
					"destination": [
						"obj-6",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-15",
						0
					],
					"destination": [
						"obj-1006",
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
						"obj-10",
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
						"obj-m13-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-1",
						1
					],
					"destination": [
						"obj-m13-2",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-2",
						0
					],
					"destination": [
						"obj-1003",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-1",
						0
					],
					"destination": [
						"obj-m13-3",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-3",
						0
					],
					"destination": [
						"obj-m13-4",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-3",
						1
					],
					"destination": [
						"obj-m13-7",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-7",
						0
					],
					"destination": [
						"obj-m13-4",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-4",
						0
					],
					"destination": [
						"obj-m13-5",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-5",
						0
					],
					"destination": [
						"obj-m13-6",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-5",
						1
					],
					"destination": [
						"obj-m13-8",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-8",
						0
					],
					"destination": [
						"obj-m13-6",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m13-6",
						0
					],
					"destination": [
						"obj-m13-2",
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
