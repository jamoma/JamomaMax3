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
			746.0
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
						"preview%.module"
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
						34.0
					],
					"text": "Start the toggle, and set the parameter monitoredModel to the address of the model: click the message /previewsource."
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
						196.0,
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
						236.0,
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
						276.0,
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
						316.0,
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
					"maxclass": "bpatcher",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						30.0,
						366.0,
						300.0,
						70.0
					],
					"name": "brcosa%.module.maxpat",
					"args": [
						"previewsource"
					],
					"outlettype": [
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-7",
					"maxclass": "bpatcher",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						30.0,
						476.0,
						300.0,
						140.0
					],
					"name": "preview%.module.maxpat",
					"args": [
						"previewhelp"
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-8",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						360.0,
						486.0,
						89.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "/previewsource"
				}
			},
			{
				"box": {
					"id": "obj-9",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						360.0,
						526.0,
						201.0,
						22.0
					],
					"outlettype": [
						""
					],
					"text": "j.send /previewhelp/monitoredModel"
				}
			},
			{
				"box": {
					"id": "obj-10",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						360.0,
						456.0,
						240.0,
						20.0
					],
					"text": "click to look at the model above"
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
						"obj-6",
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
						"obj-9",
						0
					]
				}
			}
		]
	}
}