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
			760.0,
			560.0
		],
		"autosave": 0,
		"boxes": [
			{
				"box": {
					"id": "obj-header",
					"maxclass": "jsui",
					"filename": "helpdetails.js",
					"jsarguments": [
						"j.video_size"
					],
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						10.0,
						10.0,
						700.0,
						105.0
					]
				}
			},
			{
				"box": {
					"id": "c1",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						25.0,
						133.0,
						640.0,
						34
					],
					"text": "Start the toggle to send two pictures of different sizes. The size is the largest width and the largest height of the pictures, also when they come from different ones.",
					"linecount": 2
				}
			},
			{
				"box": {
					"id": "tg",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"patching_rect": [
						25.0,
						185.0,
						24.0,
						24
					]
				}
			},
			{
				"box": {
					"id": "qm",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						25.0,
						229.0,
						64.0,
						22
					],
					"text": "qmetro 40"
				}
			},
			{
				"box": {
					"id": "n1",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"jit_matrix"
					],
					"patching_rect": [
						25.0,
						273.0,
						133.0,
						22
					],
					"text": "jit.noise 4 char 160 12"
				}
			},
			{
				"box": {
					"id": "n2",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"jit_matrix"
					],
					"patching_rect": [
						190.0,
						273.0,
						133.0,
						22
					],
					"text": "jit.noise 4 char 16 120"
				}
			},
			{
				"box": {
					"id": "w1",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"jit_gl_texture",
						""
					],
					"patching_rect": [
						25.0,
						317.0,
						56.0,
						22
					],
					"text": "jit.gl.pix"
				}
			},
			{
				"box": {
					"id": "w2",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"jit_gl_texture",
						""
					],
					"patching_rect": [
						190.0,
						317.0,
						56.0,
						22
					],
					"text": "jit.gl.pix"
				}
			},
			{
				"box": {
					"id": "jw",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						400.0,
						273.0,
						178.0,
						22.0
					],
					"text": "jit.world @visible 0 @enable 1"
				}
			},
			{
				"box": {
					"id": "jwc",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						400.0,
						317.0,
						260.0,
						20
					],
					"text": "the OpenGL context that GPU objects need"
				}
			},
			{
				"box": {
					"id": "vs",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						25.0,
						383.0,
						78.0,
						22
					],
					"text": "j.video_size"
				}
			},
			{
				"box": {
					"id": "pr",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						25.0,
						471.0,
						62.0,
						22.0
					],
					"text": "print size"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"tg",
						0
					],
					"destination": [
						"qm",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"qm",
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
						"qm",
						0
					],
					"destination": [
						"n2",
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
						"w1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"n2",
						0
					],
					"destination": [
						"w2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"w1",
						0
					],
					"destination": [
						"vs",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"w2",
						0
					],
					"destination": [
						"vs",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"vs",
						0
					],
					"destination": [
						"pr",
						0
					]
				}
			}
		]
	}
}