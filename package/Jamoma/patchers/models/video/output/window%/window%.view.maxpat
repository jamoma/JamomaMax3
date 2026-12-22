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
			272.0,
			578.0,
			1180.0,
			560.0
		],
		"bglocked": 0,
		"openinpresentation": 1,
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
					"id": "obj-34",
					"background": 1,
					"maxclass": "j.ui",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"presentation": 1,
					"presentation_rect": [
						0.0,
						0.0,
						300.0,
						105.0
					],
					"text": "/window%"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"frgb": 0.0,
					"id": "obj-56",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						323.0,
						330.0,
						39.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						266.0,
						22.0,
						31.0,
						19.0
					],
					"text": "name"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-51",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						215.0,
						374.0,
						100.0,
						19.0
					],
					"text": "route text"
				}
			},
			{
				"box": {
					"annotation": "The name of the window. Jitter OpenGL objects attach to a rendering context through the window's name.",
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-47",
					"keymode": 1,
					"lines": 1,
					"maxclass": "textedit",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						215.0,
						330.0,
						100.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						174.0,
						22.0,
						90.0,
						19.0
					],
					"text": "my_context"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-46",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						215.0,
						418.0,
						94.0,
						20.0
					],
					"text": "j.remote name"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-45",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						25.0,
						34.0,
						145.0,
						17.0
					],
					"text": "model:address /window%"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-39",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						595.0,
						234.0,
						94.0,
						20.0
					],
					"text": "j.remote grow"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-29",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						405.0,
						234.0,
						94.0,
						20.0
					],
					"text": "j.remote fsaa"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-18",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						215.0,
						234.0,
						115.0,
						20.0
					],
					"text": "j.remote fsmenubar"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-17",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						785.0,
						150.0,
						125.0,
						20.0
					],
					"text": "j.remote doublebuffer"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-15",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						595.0,
						150.0,
						94.0,
						20.0
					],
					"text": "j.remote sync"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-14",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						405.0,
						150.0,
						94.0,
						20.0
					],
					"text": "j.remote shared"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-13",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						215.0,
						150.0,
						118.0,
						20.0
					],
					"text": "j.remote depthbuffer"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-9",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						785.0,
						66.0,
						110.0,
						20.0
					],
					"text": "j.remote fullscreen"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-8",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						595.0,
						66.0,
						97.0,
						20.0
					],
					"text": "j.remote floating"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-7",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						405.0,
						66.0,
						92.0,
						20.0
					],
					"text": "j.remote border"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-6",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						215.0,
						66.0,
						87.0,
						20.0
					],
					"text": "j.remote interp"
				}
			},
			{
				"box": {
					"annotation": "ascii reference of the key that toggle fullscreen on/off",
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-53",
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						785.0,
						202.0,
						50.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						174.0,
						83.0,
						28.0,
						18.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"frgb": 0.0,
					"id": "obj-50",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						243.0,
						35.0,
						39.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						19.0,
						86.0,
						64.0,
						18.0
					],
					"text": "interp"
				}
			},
			{
				"box": {
					"annotation": "window sync with screen",
					"id": "obj-44",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						595.0,
						118.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						86.0,
						75.0,
						13.0,
						13.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"frgb": 0.0,
					"id": "obj-43",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						623.0,
						119.0,
						33.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						101.0,
						72.5,
						72.0,
						18.0
					],
					"text": "sync"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"frgb": 0.0,
					"id": "obj-42",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						433.0,
						119.0,
						45.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						101.0,
						59.0,
						72.0,
						18.0
					],
					"text": "shared"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"frgb": 0.0,
					"id": "obj-40",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						623.0,
						203.0,
						35.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						19.0,
						59.0,
						64.0,
						18.0
					],
					"text": "grow"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"frgb": 0.0,
					"id": "obj-38",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						843.0,
						203.0,
						73.0,
						16.0
					],
					"presentation": 1,
					"presentation_rect": [
						203.0,
						83.0,
						94.0,
						18.0
					],
					"text": "fullscreen/shortcut"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"frgb": 0.0,
					"id": "obj-37",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						813.0,
						35.0,
						60.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						19.0,
						45.5,
						64.0,
						18.0
					],
					"text": "fullscreen"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"frgb": 0.0,
					"id": "obj-36",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						243.0,
						203.0,
						65.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						19.0,
						72.5,
						64.0,
						18.0
					],
					"text": "fsmenubar"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"frgb": 0.0,
					"id": "obj-35",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						433.0,
						203.0,
						31.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						101.0,
						18.5,
						72.0,
						18.0
					],
					"text": "fsaa"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"frgb": 0.0,
					"id": "obj-33",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						623.0,
						35.0,
						47.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						19.0,
						32.0,
						64.0,
						18.0
					],
					"text": "floating"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"frgb": 0.0,
					"id": "obj-32",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						813.0,
						119.0,
						75.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						101.0,
						45.5,
						72.0,
						18.0
					],
					"text": "doublebuffer"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"frgb": 0.0,
					"id": "obj-31",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						243.0,
						119.0,
						69.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						101.0,
						32.0,
						72.0,
						18.0
					],
					"text": "depthbuffer"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"frgb": 0.0,
					"id": "obj-30",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						433.0,
						35.0,
						43.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						19.0,
						18.5,
						64.0,
						18.0
					],
					"text": "border"
				}
			},
			{
				"box": {
					"annotation": "window context shared",
					"id": "obj-28",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						405.0,
						118.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						86.0,
						61.5,
						13.0,
						13.0
					]
				}
			},
			{
				"box": {
					"annotation": "window double buffer",
					"id": "obj-27",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						785.0,
						118.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						86.0,
						48.0,
						13.0,
						13.0
					]
				}
			},
			{
				"box": {
					"annotation": "depth buffer",
					"id": "obj-26",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						215.0,
						118.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						86.0,
						34.5,
						13.0,
						13.0
					]
				}
			},
			{
				"box": {
					"annotation": "window fullscreen anti-aliasing",
					"id": "obj-25",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						405.0,
						202.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						86.0,
						21.0,
						13.0,
						13.0
					]
				}
			},
			{
				"box": {
					"id": "obj-24",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						215.0,
						34.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						4.0,
						88.5,
						13.0,
						13.0
					]
				}
			},
			{
				"box": {
					"annotation": "show menu bar at fullscreen",
					"id": "obj-23",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						215.0,
						202.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						4.0,
						75.0,
						13.0,
						13.0
					]
				}
			},
			{
				"box": {
					"annotation": "allow to resize the window from the bottom right",
					"id": "obj-22",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						595.0,
						202.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						4.0,
						61.5,
						13.0,
						13.0
					]
				}
			},
			{
				"box": {
					"annotation": "Toggle fullscreen - can be turned on and off with the ESC key.",
					"id": "obj-21",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						785.0,
						34.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						4.0,
						48.0,
						13.0,
						13.0
					]
				}
			},
			{
				"box": {
					"annotation": "keep the window always in front of other apps",
					"id": "obj-20",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						595.0,
						34.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						4.0,
						34.5,
						13.0,
						13.0
					]
				}
			},
			{
				"box": {
					"annotation": "enable or disable window's border",
					"id": "obj-19",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						405.0,
						34.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						4.0,
						21.0,
						13.0,
						13.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-1",
					"maxclass": "newobj",
					"numinlets": 11,
					"numoutlets": 11,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						455.0,
						402.0,
						154.0,
						19.0
					],
					"text": "j.list2parameter 2"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"frgb": 0.0,
					"id": "obj-2",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						455.0,
						330.0,
						50.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						257.0,
						63.0,
						42.0,
						18.0
					],
					"text": "position"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-3",
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						515.0,
						358.0,
						47.0,
						16.0
					],
					"presentation": 1,
					"presentation_rect": [
						216.0,
						63.0,
						40.0,
						18.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-5",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						590.0,
						436.0,
						99.0,
						20.0
					],
					"text": "j.remote position"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-10",
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						455.0,
						358.0,
						47.0,
						16.0
					],
					"presentation": 1,
					"presentation_rect": [
						174.0,
						63.0,
						40.0,
						18.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-4",
					"maxclass": "newobj",
					"numinlets": 11,
					"numoutlets": 11,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						785.0,
						402.0,
						154.0,
						19.0
					],
					"text": "j.list2parameter 2"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"frgb": 0.0,
					"id": "obj-52",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						785.0,
						330.0,
						30.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						257.0,
						43.0,
						42.0,
						18.0
					],
					"text": "size"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-11",
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						845.0,
						358.0,
						47.0,
						16.0
					],
					"presentation": 1,
					"presentation_rect": [
						216.0,
						43.0,
						40.0,
						18.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-12",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						920.0,
						436.0,
						77.0,
						20.0
					],
					"text": "j.remote size"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 10.0,
					"id": "obj-62",
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						785.0,
						358.0,
						47.0,
						16.0
					],
					"presentation": 1,
					"presentation_rect": [
						174.0,
						43.0,
						40.0,
						18.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-16",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						25.0,
						78.0,
						40.0,
						19.0
					],
					"text": "j.view",
					"varname": "j.model"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-54",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						785.0,
						233.0,
						155.0,
						20.0
					],
					"text": "j.remote fullscreen/shortcut"
				}
			},
			{
				"box": {
					"id": "obj-scr-m",
					"maxclass": "umenu",
					"items": [
						"left",
						",",
						"right",
						",",
						1,
						",",
						2,
						",",
						3,
						",",
						4
					],
					"fontname": "Arial",
					"fontsize": 10.0,
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						1000.0,
						66.0,
						70.0,
						18.0
					],
					"presentation": 1,
					"presentation_rect": [
						86.0,
						86.0,
						45.0,
						18.0
					],
					"hint": "Screen of the window: left, right, or a number counted from the left.",
					"annotation": "Screen of the window: left, right, or a number counted from the left."
				}
			},
			{
				"box": {
					"id": "obj-scr-r",
					"maxclass": "newobj",
					"text": "j.remote screen",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1000.0,
						118.0,
						95.0,
						20.0
					],
					"fontname": "Arial",
					"fontsize": 12.0
				}
			},
			{
				"box": {
					"id": "obj-scr-s",
					"maxclass": "newobj",
					"text": "prepend setsymbol",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1000.0,
						180.0,
						105.0,
						20.0
					],
					"fontname": "Arial",
					"fontsize": 12.0
				}
			},
			{
				"box": {
					"id": "obj-scr-c",
					"maxclass": "comment",
					"text": "screen",
					"numinlets": 1,
					"numoutlets": 0,
					"fontname": "Arial",
					"fontsize": 10.0,
					"patching_rect": [
						1080.0,
						66.0,
						42.0,
						18.0
					],
					"presentation": 1,
					"presentation_rect": [
						132.0,
						86.0,
						40.0,
						18.0
					]
				}
			},
			{
				"box": {
					"id": "obj-scr-t",
					"maxclass": "newobj",
					"text": "route set",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1000.0,
						148.0,
						62.0,
						20.0
					],
					"fontname": "Arial",
					"fontsize": 12.0
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"destination": [
						"obj-10",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-1",
						0
					],
					"midpoints": [
						464.5,
						427.0,
						430,
						427.0,
						430,
						354,
						464.5,
						354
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
						"obj-1",
						1
					],
					"midpoints": [
						478.0,
						427.0,
						577,
						427.0,
						577,
						354,
						524.5,
						354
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
						"obj-1",
						10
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
						"obj-10",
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
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-11",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-4",
						10
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-12",
						0
					],
					"midpoints": [
						929.5,
						462.0,
						1040,
						462.0,
						1040,
						396,
						929.5,
						396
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
						"obj-13",
						0
					],
					"midpoints": [
						224.5,
						176.0,
						199,
						176.0,
						199,
						112,
						224.5,
						112
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-28",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-14",
						0
					],
					"midpoints": [
						414.5,
						176.0,
						389,
						176.0,
						389,
						112,
						414.5,
						112
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-44",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-15",
						0
					],
					"midpoints": [
						604.5,
						176.0,
						579,
						176.0,
						579,
						112,
						604.5,
						112
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-27",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-17",
						0
					],
					"midpoints": [
						794.5,
						176.0,
						769,
						176.0,
						769,
						112,
						794.5,
						112
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-23",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-18",
						0
					],
					"midpoints": [
						224.5,
						260.0,
						199,
						260.0,
						199,
						196,
						224.5,
						196
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-7",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-8",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-20",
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
						"obj-21",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-39",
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
						"obj-18",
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
						"obj-6",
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
						"obj-29",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-25",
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
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-26",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-17",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-27",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-14",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-28",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-25",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-29",
						0
					],
					"midpoints": [
						414.5,
						260.0,
						389,
						260.0,
						389,
						196,
						414.5,
						196
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-1",
						1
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
						"obj-22",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-39",
						0
					],
					"midpoints": [
						604.5,
						260.0,
						579,
						260.0,
						579,
						196,
						604.5,
						196
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-11",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-4",
						1
					],
					"midpoints": [
						808.0,
						427.0,
						907,
						427.0,
						907,
						354,
						854.5,
						354
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-12",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-4",
						10
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-62",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-4",
						0
					],
					"midpoints": [
						794.5,
						427.0,
						760,
						427.0,
						760,
						354,
						794.5,
						354
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-15",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-44",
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
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-45",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-47",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-46",
						0
					],
					"midpoints": [
						224.5,
						444.0,
						199,
						444.0,
						199,
						324,
						224.5,
						324
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-51",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-47",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-1",
						10
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-5",
						0
					],
					"midpoints": [
						599.5,
						462.0,
						710,
						462.0,
						710,
						396,
						599.5,
						396
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-46",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-51",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-54",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-53",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-53",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-54",
						0
					],
					"midpoints": [
						794.5,
						259.0,
						769,
						259.0,
						769,
						196,
						794.5,
						196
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
						"obj-6",
						0
					],
					"midpoints": [
						224.5,
						92.0,
						199,
						92.0,
						199,
						28,
						224.5,
						28
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-4",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-62",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-19",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-7",
						0
					],
					"midpoints": [
						414.5,
						92.0,
						389,
						92.0,
						389,
						28,
						414.5,
						28
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-20",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-8",
						0
					],
					"midpoints": [
						604.5,
						92.0,
						579,
						92.0,
						579,
						28,
						604.5,
						28
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-21",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-9",
						0
					],
					"midpoints": [
						794.5,
						92.0,
						769,
						92.0,
						769,
						28,
						794.5,
						28
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-scr-m",
						1
					],
					"destination": [
						"obj-scr-r",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-scr-r",
						0
					],
					"destination": [
						"obj-scr-t",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-scr-s",
						0
					],
					"destination": [
						"obj-scr-m",
						0
					],
					"midpoints": [
						1009.5,
						215.0,
						1140.0,
						215.0,
						1140.0,
						50.0,
						1009.5,
						50.0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-scr-t",
						0
					],
					"destination": [
						"obj-scr-s",
						0
					]
				}
			}
		],
		"dependency_cache": [
			{
				"name": "j.list2parameter.maxpat",
				"bootpath": "/Users/mathieuchamagne/Documents/GITHUB/Jamoma/Implementations/Max/Jamoma/patchers/components/data/list2parameter",
				"patcherrelativepath": "../../../../components/data/list2parameter",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "j.remote.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.ui.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.view.mxo",
				"type": "iLaX"
			}
		]
	}
}
