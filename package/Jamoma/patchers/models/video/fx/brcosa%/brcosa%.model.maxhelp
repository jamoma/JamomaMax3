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
			595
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
						"brcosa%.model"
					],
					"maxclass": "jsui",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"parameter_enable": 0,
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
					"id": "obj-n",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						25.0,
						141.0,
						126.1,
						22.0
					],
					"text": "noise%.model noise%",
					"outlettype": [
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-p1",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						351.0,
						213.0,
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
					"id": "obj-p2",
					"maxclass": "jit.pwindow",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						351.0,
						261.0,
						80.0,
						60.0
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
					"numoutlets": 2,
					"patching_rect": [
						25.0,
						213.0,
						300.0,
						70.0
					],
					"name": "brcosa%.module.maxpat",
					"args": [
						"brcosahelp"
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
						25.0,
						347.0,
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
						164.0,
						348.0,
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
						25.0,
						395.0,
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
			},
			{
				"patchline": {
					"source": [
						"obj-n",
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
						"obj-n",
						0
					],
					"destination": [
						"obj-p1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-p1",
						0
					],
					"destination": [
						"obj-p2",
						0
					]
				}
			}
		]
	}
}