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
			980.0,
			760.0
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
		"description": "Bad-TV effect",
		"digest": "",
		"tags": "",
		"boxes": [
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
						40.0,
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
					"id": "obj-1004",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						40.0,
						98.0,
						104.0,
						22.0
					],
					"text": "j.in 1 @tags video"
				}
			},
			{
				"box": {
					"id": "split",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"patching_rect": [
						40.0,
						148.0,
						640.0,
						22.0
					],
					"text": "t l l b l",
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
					"id": "warp_settings",
					"maxclass": "newobj",
					"text": "p warp_settings",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						260.0,
						214.0,
						110.0,
						22.0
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
									"id": "stab",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 3,
									"patching_rect": [
										20.0,
										20.0,
										420.0,
										35.0
									],
									"text": "j.parameter stability @type integer @ramp/drive max @repetitions/filter 1 @range 1 100 @clipmode none @default 100 @description \"stability of the picture in horizontal and vertical dimension\"",
									"outlettype": [
										"",
										"",
										""
									]
								}
							},
							{
								"box": {
									"id": "prob",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 3,
									"patching_rect": [
										470.0,
										20.0,
										420.0,
										35.0
									],
									"text": "j.parameter noise/probability @type decimal @ramp/drive max @repetitions/filter 1 @range 0. 1. @clipmode both @default 0.1 @description \"Set the amount of 'snow' on the TV \"",
									"outlettype": [
										"",
										"",
										""
									]
								}
							},
							{
								"box": {
									"id": "gx",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 3,
									"patching_rect": [
										20.0,
										120.0,
										420.0,
										35.0
									],
									"text": "j.parameter noise/granularity.x @type integer @ramp/drive max @repetitions/filter 1 @range 0 100 @clipmode low @default 5 @description \"Size of the noise particles in x dimension\"",
									"outlettype": [
										"",
										"",
										""
									]
								}
							},
							{
								"box": {
									"id": "gy",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 3,
									"patching_rect": [
										470.0,
										120.0,
										420.0,
										35.0
									],
									"text": "j.parameter noise/granularity.y @type integer @ramp/drive max @repetitions/filter 1 @range 0 100 @clipmode low @default 5 @description \"Size of the noise particles in y dimension\"",
									"outlettype": [
										"",
										"",
										""
									]
								}
							},
							{
								"box": {
									"id": "p1",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										70.0,
										135.0,
										22.0
									],
									"text": "prepend param stability",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "p2",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										470.0,
										70.0,
										115.0,
										22.0
									],
									"text": "prepend param prob",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "p3",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										170.0,
										105.0,
										22.0
									],
									"text": "prepend param gx",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "p4",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										470.0,
										170.0,
										105.0,
										22.0
									],
									"text": "prepend param gy",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "wo",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20.0,
										260.0,
										30.0,
										30.0
									],
									"comment": "to the picture of the set",
									"index": 1
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"stab",
										0
									],
									"destination": [
										"p1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"prob",
										0
									],
									"destination": [
										"p2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"gx",
										0
									],
									"destination": [
										"p3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"gy",
										0
									],
									"destination": [
										"p4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"p1",
										0
									],
									"destination": [
										"wo",
										0
									],
									"midpoints": [
										29.5,
										105.0,
										7.0,
										105.0,
										7.0,
										235.0,
										29.5,
										235.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"p3",
										0
									],
									"destination": [
										"wo",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"p2",
										0
									],
									"destination": [
										"wo",
										0
									],
									"midpoints": [
										479.5,
										105.0,
										455.0,
										105.0,
										455.0,
										235.0,
										29.5,
										235.0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"p4",
										0
									],
									"destination": [
										"wo",
										0
									],
									"midpoints": [
										479.5,
										235.0,
										29.5,
										235.0
									]
								}
							}
						]
					}
				}
			},
			{
				"box": {
					"id": "clock",
					"maxclass": "newobj",
					"text": "p clock",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						390.0,
						214.0,
						60.0,
						22.0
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
									"id": "rate",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 3,
									"patching_rect": [
										130.0,
										20.0,
										420.0,
										35.0
									],
									"text": "j.parameter updaterate @type integer @ramp/drive max @repetitions/filter 1 @range 1 100 @clipmode low @default 33 @description \"update rate for changes in the effect\"",
									"outlettype": [
										"",
										"",
										""
									]
								}
							},
							{
								"box": {
									"id": "lb",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										40.0,
										60.0,
										22.0
									],
									"text": "loadbang",
									"outlettype": [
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
										130.0,
										75.0,
										55.0,
										22.0
									],
									"text": "!/ 1000.",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "m",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										120.0,
										130.0,
										22.0
									],
									"text": "metro 30 @active 1",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "c",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										160.0,
										60.0,
										22.0
									],
									"text": "cpuclock",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "sec",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										200.0,
										50.0,
										22.0
									],
									"text": "* 0.001",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "pt",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										240.0,
										115.0,
										22.0
									],
									"text": "prepend param time",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "co",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20.0,
										290.0,
										30.0,
										30.0
									],
									"comment": "to the picture of the set",
									"index": 1
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"rate",
										0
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
										"lb",
										0
									],
									"destination": [
										"m",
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
										"m",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"m",
										0
									],
									"destination": [
										"c",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"c",
										0
									],
									"destination": [
										"sec",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"sec",
										0
									],
									"destination": [
										"pt",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pt",
										0
									],
									"destination": [
										"co",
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
					"id": "count",
					"maxclass": "newobj",
					"numinlets": 5,
					"numoutlets": 4,
					"patching_rect": [
						500.0,
						184.0,
						100.0,
						22.0
					],
					"text": "counter 0 99999",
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
					"id": "pf",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						500.0,
						214.0,
						125.0,
						22.0
					],
					"text": "prepend param frame",
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "warp",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						249.0,
						290.0,
						260.0,
						22.0
					],
					"text": "jit.gl.pix @adapt 0 @dim 320 240 @type char",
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
							100.0,
							100.0,
							760.0,
							720.0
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
									"maxclass": "codebox",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										30.0,
										90.0,
										700.0,
										540.0
									],
									"code": "Param time(0.);\nParam frame(0.);\nParam stability(100.);\nParam prob(0.1);\nParam gx(5.);\nParam gy(5.);\n// The picture as a bad set shows it, on the 320 x 240 grid the old matrix chain worked on.\n// Snow: some cells take the value of a cell up to gx, gy away (jit.sprinkle).\nsize = vec(320., 240.);\nspot = floor(norm * size);\nh1 = fract(sin(dot(spot + frame * 0.137, vec(12.9898, 78.233))) * 43758.5453);\nh2 = fract(sin(dot(spot + frame * 0.291, vec(39.3468, 11.135))) * 24634.6345);\nh3 = fract(sin(dot(spot + frame * 0.573, vec(73.156, 52.235))) * 51741.7187);\nspread = vec((h2 * 2. - 1.) * gx, (h3 * 2. - 1.) * gy);\nmoved = spot + switch(h1 < prob, sign(spread) * floor(abs(spread)), vec(0., 0.));\np = clamp(moved, vec(0., 0.), size - 1.);\n// Each row is pushed sideways, and the whole picture rolls; both grow with \"stability\" (jit.poke~ into jit.repos, whole cells, wrapping).\ntick = floor(time * 30.);\nenvelope = fract(sin(floor(time * 9.) * 91.345) * 47453.5453) * 2. - 1.;\nr = p.y / 10.;\nn0 = fract(sin(floor(r) * 12.9898 + tick * 4.1414) * 43758.5453) * 2. - 1.;\nn1 = fract(sin((floor(r) + 1.) * 12.9898 + tick * 4.1414) * 43758.5453) * 2. - 1.;\nwobble = 0.18 * stability * envelope * mix(n0, n1, fract(r));\nroll = fract(-0.03 * time) * 10. * stability;\noffset = vec(sign(wobble) * floor(abs(wobble)), floor(roll));\nq = mod(p + offset + size, size);\n// Every third row is black (jit.altern), as is the frame of 4 cells round the picture (the old 320 x 240 matrix).\nlo = vec(4., 4.);\nhi = vec(316., 236.);\nlit = (mod(q.y, 3.) < 2.) * (q.x >= lo.x) * (q.x < hi.x) * (q.y >= lo.y) * (q.y < hi.y);\nc = sample(in1, (q + 0.5 - lo) / (hi - lo), boundmode=\"clamp\");\nout1 = vec(c.x * lit, c.y * lit, c.z * lit, 1.);",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "obj-3",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										30.0,
										660.0,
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
										"obj-3",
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
					"id": "mix_settings",
					"maxclass": "newobj",
					"text": "p mix_settings",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						520.0,
						290.0,
						100.0,
						22.0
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
									"id": "fd",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 3,
									"patching_rect": [
										20.0,
										20.0,
										420.0,
										35.0
									],
									"text": "j.parameter fade @type decimal @ramp/drive max @repetitions/filter 1 @range 0. 1. @clipmode both @default 0.35 @description \"over saturation effect\"",
									"outlettype": [
										"",
										"",
										""
									]
								}
							},
							{
								"box": {
									"id": "p5",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										20.0,
										80.0,
										118.0,
										22.0
									],
									"text": "prepend param fade",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "mo",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20.0,
										140.0,
										30.0,
										30.0
									],
									"comment": "to the mix",
									"index": 1
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"fd",
										0
									],
									"destination": [
										"p5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"p5",
										0
									],
									"destination": [
										"mo",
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
					"id": "mix",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						249.0,
						350.0,
						200.0,
						22.0
					],
					"text": "jit.gl.pix @type char",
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
							100.0,
							100.0,
							760.0,
							720.0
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
									"maxclass": "codebox",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										30.0,
										90.0,
										700.0,
										540.0
									],
									"code": "Param fade(0.35);\n// in1: the new picture; in2: what was shown for the frame before. The two are mixed (jit.xfade), over-saturated (jit.brcosa @saturation 1.4)\n// and added over 3 x 3 cells with a weight of 0.17 each (jit.convolve). What comes out is brighter than what went in, and goes round again.\nt = vec(1. / 320., 1. / 240.);\ns = vec(0., 0., 0.);\nfor (j = -1; j < 2; j += 1) {\n\tfor (i = -1; i < 2; i += 1) {\n\t\tuv = clamp(norm + vec(i, j) * t, 0.5 * t, 1. - 0.5 * t);\n\t\ta = sample(in1, uv);\n\t\tb = sample(in2, uv, boundmode=\"clamp\");\n\t\tm = mix(vec(a.x, a.y, a.z), vec(b.x, b.y, b.z), fade);\n\t\tl = dot(m, vec(0.299, 0.587, 0.114));\n\t\ts += clamp(mix(vec(l, l, l), m, 1.4), 0., 1.) * 0.17;\n\t}\n}\ns = clamp(s, 0., 1.);\nout1 = vec(s.x, s.y, s.z, 1.);",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "obj-3",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										30.0,
										660.0,
										48.5,
										22.0
									],
									"text": "out 1"
								}
							},
							{
								"box": {
									"id": "in2",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										230.0,
										30.0,
										42.0,
										22.0
									],
									"text": "in 2",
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
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"in2",
										0
									],
									"destination": [
										"obj-2",
										1
									]
								}
							}
						]
					}
				}
			},
			{
				"box": {
					"id": "again",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						249.0,
						400.0,
						200.0,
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
					"id": "state",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						430.0,
						450.0,
						140.0,
						22.0
					],
					"text": "jit.gl.pix @type char",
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
							100.0,
							100.0,
							760.0,
							720.0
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
									"maxclass": "codebox",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										30.0,
										90.0,
										700.0,
										540.0
									],
									"code": "out1 = sample(in1, norm);",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "obj-3",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										30.0,
										660.0,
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
										"obj-3",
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
					"id": "sized",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						40.0,
						520.0,
						219.0,
						22.0
					],
					"text": "jit.gl.pix @type char",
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
							100.0,
							100.0,
							760.0,
							720.0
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
									"maxclass": "codebox",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										30.0,
										90.0,
										700.0,
										540.0
									],
									"code": "// in1: the incoming picture, which gives the size; in2: the 320 x 240 picture of the set.\nout1 = sample(in2, norm, boundmode=\"clamp\");",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"id": "obj-3",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										30.0,
										660.0,
										48.5,
										22.0
									],
									"text": "out 1"
								}
							},
							{
								"box": {
									"id": "in2",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										230.0,
										30.0,
										42.0,
										22.0
									],
									"text": "in 2",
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
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"in2",
										0
									],
									"destination": [
										"obj-2",
										1
									]
								}
							}
						]
					}
				}
			},
			{
				"box": {
					"id": "obj-m11-6",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						40.0,
						580.0,
						632.0,
						22.0
					],
					"text": "j.video_controls"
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
						630.0,
						130.0,
						22.0
					],
					"text": "j.out 1 @tags video"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-9",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						40.0,
						680.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-14",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						700.0,
						680.0,
						25.0,
						25.0
					]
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
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						700.0,
						590.0,
						250.0,
						36.0
					],
					"text": "j.model @description \"Bad-TV effect\" @amenities none"
				}
			},
			{
				"box": {
					"id": "head-0",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						40.0,
						20.0,
						55.0,
						20.0
					],
					"text": "Inputs",
					"fontsize": 12.0
				}
			},
			{
				"box": {
					"id": "head-1",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						260.0,
						184.0,
						120.0,
						20.0
					],
					"text": "Settings and clock",
					"fontsize": 12.0
				}
			},
			{
				"box": {
					"id": "head-2",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						120.0,
						290.0,
						60.0,
						20.0
					],
					"text": "The set",
					"fontsize": 12.0
				}
			},
			{
				"box": {
					"id": "head-3",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						86.0,
						680.0,
						55.0,
						20.0
					],
					"text": "Output",
					"fontsize": 12.0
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
						"obj-1004",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1004",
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
						3
					],
					"destination": [
						"obj-m11-6",
						1
					],
					"midpoints": [
						670.5,
						176.0,
						662.5,
						176.0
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
						"count",
						0
					],
					"midpoints": [
						462.5,
						176.0,
						509.5,
						176.0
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
						"warp",
						0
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
						"sized",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"count",
						0
					],
					"destination": [
						"pf",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pf",
						0
					],
					"destination": [
						"warp",
						0
					],
					"midpoints": [
						509.5,
						262.0,
						258.5,
						262.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"warp_settings",
						0
					],
					"destination": [
						"warp",
						0
					],
					"midpoints": [
						269.5,
						262.0,
						258.5,
						262.0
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
						"warp",
						0
					],
					"midpoints": [
						399.5,
						262.0,
						258.5,
						262.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"warp",
						0
					],
					"destination": [
						"mix",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"mix_settings",
						0
					],
					"destination": [
						"mix",
						0
					],
					"midpoints": [
						529.5,
						330.0,
						258.5,
						330.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"mix",
						0
					],
					"destination": [
						"again",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"again",
						1
					],
					"destination": [
						"state",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"state",
						0
					],
					"destination": [
						"mix",
						1
					],
					"midpoints": [
						439.5,
						486.0,
						590.0,
						486.0,
						590.0,
						338.0,
						439.5,
						338.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"again",
						0
					],
					"destination": [
						"sized",
						1
					],
					"midpoints": [
						258.5,
						490.0,
						249.5,
						490.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"sized",
						0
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
						"obj-m11-6",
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
						"obj-1001",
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
						"obj-1",
						0
					],
					"destination": [
						"obj-14",
						0
					]
				}
			}
		]
	}
}