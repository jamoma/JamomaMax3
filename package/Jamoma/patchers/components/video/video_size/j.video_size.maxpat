{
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
			545.0,
			640.0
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
		"toolbarvisible": 1,
		"autosave": 0,
		"boxes": [
			{
				"box": {
					"id": "ai",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20.0,
						20.0,
						25.0,
						25
					],
					"index": 1,
					"comment": "picture 1 (jit_gl_texture); leave unconnected if there is no such picture"
				}
			},
			{
				"box": {
					"id": "at",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						64.0,
						31.0,
						22
					],
					"text": "t b l"
				}
			},
			{
				"box": {
					"id": "ag",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20.0,
						108.0,
						47.0,
						22
					],
					"text": "getdim"
				}
			},
			{
				"box": {
					"id": "ax",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"jit_gl_texture",
						""
					],
					"patching_rect": [
						20.0,
						152.0,
						79.0,
						22
					],
					"text": "jit.gl.texture"
				}
			},
			{
				"box": {
					"id": "ar",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						196.0,
						61.0,
						22
					],
					"text": "route dim"
				}
			},
			{
				"box": {
					"id": "au",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						20.0,
						240.0,
						79.0,
						22
					],
					"text": "unpack 0 0 0"
				}
			},
			{
				"box": {
					"id": "bi",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						260.0,
						20.0,
						25.0,
						25
					],
					"index": 2,
					"comment": "picture 2 (jit_gl_texture); leave unconnected if there is no such picture"
				}
			},
			{
				"box": {
					"id": "bt",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						260.0,
						64.0,
						31.0,
						22
					],
					"text": "t b l"
				}
			},
			{
				"box": {
					"id": "bg",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						260.0,
						108.0,
						47.0,
						22
					],
					"text": "getdim"
				}
			},
			{
				"box": {
					"id": "bx",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"jit_gl_texture",
						""
					],
					"patching_rect": [
						260.0,
						152.0,
						79.0,
						22
					],
					"text": "jit.gl.texture"
				}
			},
			{
				"box": {
					"id": "br",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						260.0,
						196.0,
						61.0,
						22
					],
					"text": "route dim"
				}
			},
			{
				"box": {
					"id": "bu",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						260.0,
						240.0,
						79.0,
						22
					],
					"text": "unpack 0 0 0"
				}
			},
			{
				"box": {
					"id": "ci",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						500.0,
						20.0,
						25.0,
						25
					],
					"index": 3,
					"comment": "picture 3 (jit_gl_texture); leave unconnected if there is no such picture"
				}
			},
			{
				"box": {
					"id": "ct",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						500.0,
						64.0,
						31.0,
						22
					],
					"text": "t b l"
				}
			},
			{
				"box": {
					"id": "cg",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						500.0,
						108.0,
						47.0,
						22
					],
					"text": "getdim"
				}
			},
			{
				"box": {
					"id": "cx",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"jit_gl_texture",
						""
					],
					"patching_rect": [
						500.0,
						152.0,
						79.0,
						22
					],
					"text": "jit.gl.texture"
				}
			},
			{
				"box": {
					"id": "cr",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						500.0,
						196.0,
						61.0,
						22
					],
					"text": "route dim"
				}
			},
			{
				"box": {
					"id": "cu",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						500.0,
						240.0,
						79.0,
						22
					],
					"text": "unpack 0 0 0"
				}
			},
			{
				"box": {
					"id": "pk",
					"maxclass": "newobj",
					"numinlets": 6,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20.0,
						284.0,
						505.0,
						22
					],
					"text": "pak 0 0 0 0 0 0"
				}
			},
			{
				"box": {
					"id": "ex",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20.0,
						328.0,
						339.0,
						22.0
					],
					"text": "expr max(max($i1,$i3),$i5)*65536+max(max($i2,$i4),$i6)"
				}
			},
			{
				"box": {
					"id": "ch",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						20.0,
						372.0,
						48.0,
						22
					],
					"text": "change"
				}
			},
			{
				"box": {
					"id": "ti",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						416.0,
						28.0,
						22
					],
					"text": "t i i"
				}
			},
			{
				"box": {
					"id": "dw",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20.0,
						460.0,
						50.0,
						22
					],
					"text": "/ 65536"
				}
			},
			{
				"box": {
					"id": "dh",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						110.0,
						460.0,
						55.0,
						22
					],
					"text": "% 65536"
				}
			},
			{
				"box": {
					"id": "pc",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20.0,
						504.0,
						55.0,
						22
					],
					"text": "pack 0 0"
				}
			},
			{
				"box": {
					"id": "pp",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20.0,
						548.0,
						77.0,
						22.0
					],
					"text": "prepend dim"
				}
			},
			{
				"box": {
					"id": "o",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						20.0,
						592.0,
						25.0,
						25
					],
					"index": 1,
					"comment": "dim w h: the largest width and the largest height of the pictures; sent only when it changes"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"ai",
						0
					],
					"destination": [
						"at",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"at",
						1
					],
					"destination": [
						"ax",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"at",
						0
					],
					"destination": [
						"ag",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ag",
						0
					],
					"destination": [
						"ax",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ax",
						1
					],
					"destination": [
						"ar",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ar",
						0
					],
					"destination": [
						"au",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"au",
						0
					],
					"destination": [
						"pk",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"au",
						1
					],
					"destination": [
						"pk",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bi",
						0
					],
					"destination": [
						"bt",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bt",
						1
					],
					"destination": [
						"bx",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bt",
						0
					],
					"destination": [
						"bg",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bg",
						0
					],
					"destination": [
						"bx",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bx",
						1
					],
					"destination": [
						"br",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"br",
						0
					],
					"destination": [
						"bu",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bu",
						0
					],
					"destination": [
						"pk",
						2
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bu",
						1
					],
					"destination": [
						"pk",
						3
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ci",
						0
					],
					"destination": [
						"ct",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ct",
						1
					],
					"destination": [
						"cx",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ct",
						0
					],
					"destination": [
						"cg",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"cg",
						0
					],
					"destination": [
						"cx",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"cx",
						1
					],
					"destination": [
						"cr",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"cr",
						0
					],
					"destination": [
						"cu",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"cu",
						0
					],
					"destination": [
						"pk",
						4
					]
				}
			},
			{
				"patchline": {
					"source": [
						"cu",
						1
					],
					"destination": [
						"pk",
						5
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pk",
						0
					],
					"destination": [
						"ex",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ex",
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
						"ti",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ti",
						0
					],
					"destination": [
						"dw",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ti",
						1
					],
					"destination": [
						"dh",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"dw",
						0
					],
					"destination": [
						"pc",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"dh",
						0
					],
					"destination": [
						"pc",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pc",
						0
					],
					"destination": [
						"pp",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pp",
						0
					],
					"destination": [
						"o",
						0
					]
				}
			}
		]
	}
}