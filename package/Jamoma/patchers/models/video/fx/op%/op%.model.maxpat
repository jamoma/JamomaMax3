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
			100.0,
			1220.0,
			940.0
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
					"id": "obj-9",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						40.0,
						70.0,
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
					"id": "obj-13",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						500.0,
						810.0,
						480.0,
						35.0
					],
					"text": "j.model @description \"Perform mathematical operations using two video inputs as the operands\" @amenities none",
					"varname": "j.model"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-22",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						500.0,
						860.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-3",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						180.0,
						20.0,
						25.0,
						25.0
					]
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
						40.0,
						20.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-7",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						40.0,
						860.0,
						25.0,
						25.0
					]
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
						40.0,
						810.0,
						130.0,
						22.0
					],
					"text": "j.out 1 @tags video"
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
						180.0,
						70.0,
						104.0,
						22.0
					],
					"text": "j.in 2 @tags video"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-1007",
					"linecount": 3,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						500.0,
						110.0,
						300.0,
						62.0
					],
					"text": "j.parameter opValue @type decimal @ramp/drive max @repetitions/filter 1 @description \"Number to associate with operation.\"",
					"varname": "op_value"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-1016",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						860.0,
						110.0,
						330.0,
						62.0
					],
					"text": "j.parameter op @type string @description \"Chooses the type of operation to perform on the two video inputs to the module.\" @default pass",
					"varname": "op"
				}
			},
			{
				"box": {
					"id": "obj-m11-1",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						40.0,
						190.0,
						100.0,
						22.0
					],
					"text": "t l l"
				}
			},
			{
				"box": {
					"id": "obj-m11-2",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						40.0,
						640.0,
						100.0,
						22.0
					],
					"text": "gate 1 1"
				}
			},
			{
				"box": {
					"id": "obj-m11-3",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						40.0,
						710.0,
						150.0,
						22.0
					],
					"text": "jit.gl.pix",
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 0,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "jit.gen",
						"rect": [
							0.0,
							0.0,
							520.0,
							340.0
						],
						"boxes": [
							{
								"box": {
									"id": "obj-1",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										30.0,
										30.0,
										42.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "in 1"
								}
							},
							{
								"box": {
									"id": "obj-2",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										230.0,
										30.0,
										42.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "in 2"
								}
							},
							{
								"box": {
									"id": "obj-3",
									"maxclass": "codebox",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										30.0,
										90.0,
										440.0,
										150.0
									],
									"code": "Param opnum(0.);\nParam val(0.);\nParam usetex(0.);\na = floor(sample(in1, norm) * 255. + 0.5);\nb = switch(usetex > 0.5, floor(sample(in2, norm) * 255. + 0.5), vec(1., 1., 1., 1.) * floor(clamp(val * 255., 0., 255.) + 0.001));\nboth = vec(0., 0., 0., 0.);\neither = vec(0., 0., 0., 0.);\none = vec(0., 0., 0., 0.);\np = 1.;\nfor (i = 0; i < 8; i += 1) {\n    abit = mod(floor(a / p), 2.);\n    bbit = mod(floor(b / p), 2.);\n    both += abit * bbit * p;\n    either += max(abit, bbit) * p;\n    one += abs(abit - bbit) * p;\n    p *= 2.;\n}\nshift = switch(b > 127.5, b - 256., b);\nfar = abs(shift) > 7.5;\nfactor = exp2(min(abs(shift), 8.));\nshrunk = floor((a + 0.5) / factor);\ngrown = mod(floor(a * factor + 0.5), 256.);\ndown = switch(far, 0., switch(shift > -0.5, shrunk, grown));\nup = switch(far, 0., switch(shift > -0.5, grown, shrunk));\nr = a;\nif (opnum == 1.) { r = floor(a * b / 256.); }\nelse if (opnum == 2.) { r = switch(b < 0.5, 0., floor((a + 0.5) / max(b, 1.))); }\nelse if (opnum == 3.) { r = min(a + b, 255.); }\nelse if (opnum == 4.) { r = max(a - b, 0.); }\nelse if (opnum == 5.) { r = mod(a + b, 256.); }\nelse if (opnum == 6.) { r = mod(a - b + 256., 256.); }\nelse if (opnum == 7.) { r = switch(b < 0.5, a, a - b * floor((a + 0.5) / max(b, 1.))); }\nelse if (opnum == 8.) { r = min(a, b); }\nelse if (opnum == 9.) { r = max(a, b); }\nelse if (opnum == 11.) { r = floor((a + b) / 2.); }\nelse if (opnum == 12.) { r = abs(a - b); }\nelse if (opnum == 13.) { r = b; }\nelse if (opnum == 14.) { r = switch(a < 0.5, 0., floor((b + 0.5) / max(a, 1.))); }\nelse if (opnum == 15.) { r = max(b - a, 0.); }\nelse if (opnum == 16.) { r = switch(a < 0.5, b, b - a * floor((b + 0.5) / max(a, 1.))); }\nelse if (opnum == 17.) { r = both; }\nelse if (opnum == 18.) { r = either; }\nelse if (opnum == 19.) { r = one; }\nelse if (opnum == 20.) { r = 255. - a; }\nelse if (opnum == 21.) { r = down; }\nelse if (opnum == 22.) { r = up; }\nelse if (opnum == 23.) { r = (a > 0.5) * (b > 0.5) * 255.; }\nelse if (opnum == 24.) { r = max(a > 0.5, b > 0.5) * 255.; }\nelse if (opnum == 25.) { r = (a < 0.5) * 255.; }\nelse if (opnum == 26.) { r = (a > b) * 255.; }\nelse if (opnum == 32.) { r = (a > b) * a; }\nelse if (opnum == 27.) { r = (a < b) * 255.; }\nelse if (opnum == 33.) { r = (a < b) * a; }\nelse if (opnum == 28.) { r = (a >= b) * 255.; }\nelse if (opnum == 34.) { r = (a >= b) * a; }\nelse if (opnum == 29.) { r = (a <= b) * 255.; }\nelse if (opnum == 35.) { r = (a <= b) * a; }\nelse if (opnum == 30.) { r = (a == b) * 255.; }\nelse if (opnum == 36.) { r = (a == b) * a; }\nelse if (opnum == 31.) { r = (a != b) * 255.; }\nelse if (opnum == 37.) { r = (a != b) * a; }\nout1 = vec(r.x / 255., r.y / 255., r.z / 255., 1.);",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "obj-4",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										30.0,
										280.0,
										48.5,
										22.0
									],
									"text": "out 1"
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
										"obj-2",
										0
									],
									"destination": [
										"obj-3",
										1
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
							}
						]
					}
				}
			},
			{
				"box": {
					"id": "obj-m11-4",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						40.0,
						760.0,
						100.0,
						22.0
					],
					"text": "j.video_controls"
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
						180.0,
						190.0,
						100.0,
						22.0
					],
					"text": "t l b"
				}
			},
			{
				"box": {
					"id": "obj-m11-6",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						430.0,
						300.0,
						450.0,
						22.0
					],
					"text": "p operator",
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
							1100.0,
							720.0
						],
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
									]
								}
							},
							{
								"box": {
									"id": "obj-2",
									"maxclass": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										200.0,
										20.0,
										25.0,
										25.0
									],
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "obj-3",
									"maxclass": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										470.0,
										20.0,
										25.0,
										25.0
									],
									"outlettype": [
										""
									]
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
										640.0,
										25.0,
										25.0
									]
								}
							},
							{
								"box": {
									"id": "obj-5",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										610.0,
										640.0,
										25.0,
										25.0
									]
								}
							},
							{
								"box": {
									"id": "obj-6",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										70.0,
										110.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "param usetex 1"
								}
							},
							{
								"box": {
									"id": "obj-7",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [
										200.0,
										70.0,
										80.0,
										22.0
									],
									"outlettype": [
										"",
										""
									],
									"text": "t f b"
								}
							},
							{
								"box": {
									"id": "obj-8",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										340.0,
										120.0,
										100.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "param usetex 0"
								}
							},
							{
								"box": {
									"id": "obj-9",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										172.0,
										170.0,
										130.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "prepend param val"
								}
							},
							{
								"box": {
									"id": "obj-10",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [
										470.0,
										70.0,
										420.0,
										22.0
									],
									"outlettype": [
										"",
										""
									],
									"text": "t b s"
								}
							},
							{
								"box": {
									"id": "obj-11",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										470.0,
										120.0,
										300.0,
										92.0
									],
									"outlettype": [
										""
									],
									"text": "pass * / + - +m -m % min max abs avg absdiff !pass !/ !- !% & | ^ ~ >> << && || ! > < >= <= == != >p <p >=p <=p ==p !=p sin cos tan asin acos atan atan2 sinh cosh tanh asinh acosh atanh exp exp2 ln log2 log10 hypot pow sqrt ceil floor round trunc ignore"
								}
							},
							{
								"box": {
									"id": "obj-12",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [
										470.0,
										250.0,
										420.0,
										22.0
									],
									"outlettype": [
										"",
										""
									],
									"text": "zl.sub"
								}
							},
							{
								"box": {
									"id": "obj-13",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [
										950.0,
										370.0,
										60.0,
										22.0
									],
									"outlettype": [
										"",
										""
									],
									"text": "zl.reg"
								}
							},
							{
								"box": {
									"id": "obj-14",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 2,
									"patching_rect": [
										871.0,
										290.0,
										48.0,
										22.0
									],
									"outlettype": [
										"",
										""
									],
									"text": "sel 0"
								}
							},
							{
								"box": {
									"id": "obj-15",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [
										871.0,
										330.0,
										79.0,
										22.0
									],
									"outlettype": [
										"",
										""
									],
									"text": "t b b"
								}
							},
							{
								"box": {
									"id": "obj-16",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										950.0,
										410.0,
										172.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "prepend unknown operator"
								}
							},
							{
								"box": {
									"id": "obj-17",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										950.0,
										450.0,
										74.0,
										22.0
									],
									"text": "print op%"
								}
							},
							{
								"box": {
									"id": "obj-18",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										770.0,
										370.0,
										30.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "1"
								}
							},
							{
								"box": {
									"id": "obj-19",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"patching_rect": [
										470.0,
										420.0,
										150.0,
										22.0
									],
									"outlettype": [
										"",
										""
									],
									"text": "t i i"
								}
							},
							{
								"box": {
									"id": "obj-20",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										600.0,
										480.0,
										48.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "!= 64"
								}
							},
							{
								"box": {
									"id": "obj-21",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										470.0,
										480.0,
										35.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "- 1"
								}
							},
							{
								"box": {
									"id": "obj-22",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										470.0,
										530.0,
										140.0,
										22.0
									],
									"outlettype": [
										""
									],
									"text": "prepend param opnum"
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
										"obj-6",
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
										"obj-4",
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
										"obj-7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										1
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
										"obj-4",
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
										"obj-4",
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
										"obj-10",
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
										1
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
										"obj-10",
										1
									],
									"destination": [
										"obj-13",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-12",
										1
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
										"obj-14",
										0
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
										"obj-16",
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
										"obj-17",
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
										"obj-18",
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
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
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
										"obj-19",
										1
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
										"obj-20",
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
										"obj-19",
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
										"obj-4",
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
					"id": "obj-h1",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						80.0,
						20.0,
						51.0,
						20.0
					],
					"text": "Inputs",
					"fontname": "Arial",
					"fontsize": 12.0
				}
			},
			{
				"box": {
					"id": "obj-h2",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						540.0,
						20.0,
						77.0,
						20.0
					],
					"text": "Parameters",
					"fontname": "Arial",
					"fontsize": 12.0
				}
			},
			{
				"box": {
					"id": "obj-h3",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						900.0,
						20.0,
						64.0,
						20.0
					],
					"text": "Operator",
					"fontname": "Arial",
					"fontsize": 12.0
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"destination": [
						"obj-7",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-1001",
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
						"obj-13",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-1002",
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
						"obj-4",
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
						"obj-m11-1",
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
						"obj-m11-4",
						1
					],
					"midpoints": [
						130.5,
						232.0,
						16.5,
						232.0,
						16.5,
						750.0,
						130.5,
						750.0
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
						1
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
						"obj-m11-3",
						0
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
						"obj-m11-4",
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
						"obj-1001",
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
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-5",
						1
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
						"obj-1007",
						0
					],
					"destination": [
						"obj-m11-6",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1016",
						0
					],
					"destination": [
						"obj-m11-6",
						2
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
						"obj-m11-3",
						0
					],
					"midpoints": [
						439.5,
						690.0,
						49.5,
						690.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-6",
						1
					],
					"destination": [
						"obj-m11-2",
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