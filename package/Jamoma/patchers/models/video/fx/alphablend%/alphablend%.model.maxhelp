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
			760.0,
			726.0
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
						"alphablend%.model"
					],
					"maxclass": "jsui",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						2.0,
						2.0,
						700.0,
						122.0
					]
				}
			},
			{
				"box": {
					"id": "obj-1",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						30.0,
						140.0,
						640.0,
						20.0
					],
					"text": "Start the toggle to send a picture through."
				}
			},
			{
				"box": {
					"id": "obj-2",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						30.0,
						186.0,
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
					"id": "obj-3",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						30.0,
						226.0,
						63.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "qmetro 40"
				}
			},
			{
				"box": {
					"id": "obj-4",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						30.0,
						266.0,
						119.0,
						22.0
					],
					"outlettype": [
						"",
						""
					],
					"text": "jit.noise 4 char 16 12"
				}
			},
			{
				"box": {
					"id": "obj-5",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						30.0,
						306.0,
						49.0,
						22.0
					],
					"outlettype": [
						"",
						""
					],
					"text": "jit.gl.pix"
				}
			},
			{
				"box": {
					"id": "obj-6",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						110.0,
						306.0,
						220.0,
						20.0
					],
					"text": "a texture to try the model with"
				}
			},
			{
				"box": {
					"id": "obj-7",
					"maxclass": "bpatcher",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						30.0,
						356.0,
						300.0,
						70.0
					],
					"name": "alphablend%.module.maxpat",
					"args": [
						"alphablendhelp"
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
						30.0,
						456.0,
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
						210.0,
						456.0,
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
						30.0,
						496.0,
						240.0,
						180.0
					],
					"outlettype": [
						"",
						""
					]
				}
			}
		],
		"lines": [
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
						"obj-10",
						0
					]
				}
			}
		]
	}
}