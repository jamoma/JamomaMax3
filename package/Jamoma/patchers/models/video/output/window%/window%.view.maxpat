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
			655.0,
			418.0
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
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-56",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						190.5,
						556.2035,
						39.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						261.0,
						21.0,
						39.0,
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
						301.500061,
						597.2035,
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
						301.500061,
						556.2035,
						100.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						153.979446,
						21.0,
						115.0,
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
						301.500061,
						476.237771,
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
						3.0,
						105.380104,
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
						589.500061,
						545.049722,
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
						590.500061,
						461.72178,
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
						591.500061,
						419.647134,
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
						592.500061,
						377.572457,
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
						593.500061,
						303.384591,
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
						594.500061,
						261.309929,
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
						594.500061,
						180.298706,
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
						594.500061,
						138.22403,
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
						594.500061,
						96.149353,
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
						594.500061,
						54.074669,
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
						594.500061,
						12.0,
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
					"fontsize": 12.0,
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
						94.5,
						420.552224,
						50.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						180.0,
						83.909088,
						32.0,
						19.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-50",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						495.500061,
						12.0,
						39.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						15.0,
						84.909088,
						39.0,
						19.0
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
						555.500061,
						302.936562,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						72.0,
						74.727264,
						15.0,
						15.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-43",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						507.500061,
						304.063424,
						33.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						85.0,
						72.545441,
						33.0,
						19.0
					],
					"text": "sync"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-42",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						496.500061,
						261.875618,
						45.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						85.0,
						59.363632,
						45.0,
						19.0
					],
					"text": "shared"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-40",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						505.500061,
						546.1811,
						35.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						15.0,
						58.545456,
						35.0,
						19.0
					],
					"text": "grow"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 8.0,
					"frgb": 0.0,
					"id": "obj-38",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						7.5,
						420.552224,
						73.0,
						16.0
					],
					"presentation": 1,
					"presentation_rect": [
						214.0,
						86.909088,
						73.0,
						16.0
					],
					"text": "fullscreen/shortcut"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-37",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						481.500061,
						144.380104,
						60.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						15.0,
						45.36364,
						60.0,
						19.0
					],
					"text": "fullscreen"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-36",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						476.500061,
						420.552224,
						65.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						15.0,
						71.727272,
						65.0,
						19.0
					],
					"text": "fsmenubar"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-35",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						509.500061,
						462.740029,
						31.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						85.0,
						21.0,
						31.0,
						19.0
					],
					"text": "fsaa"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-33",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						492.500061,
						96.375626,
						47.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						15.0,
						32.181816,
						47.0,
						19.0
					],
					"text": "floating"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-32",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						466.500061,
						378.364419,
						75.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						85.0,
						47.363632,
						75.0,
						19.0
					],
					"text": "doublebuffer"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-31",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						471.500061,
						185.380104,
						69.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						85.0,
						34.181808,
						69.0,
						19.0
					],
					"text": "depthbuffer"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-30",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						496.500061,
						54.187805,
						43.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						15.0,
						19.0,
						43.0,
						19.0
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
						555.500061,
						260.936562,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						72.0,
						61.727264,
						15.0,
						15.0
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
						555.500061,
						377.049722,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						72.0,
						47.909088,
						15.0,
						15.0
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
						555.500061,
						180.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						72.0,
						34.909088,
						15.0,
						15.0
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
						555.500061,
						461.049722,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						72.0,
						21.909088,
						15.0,
						15.0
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
						555.500061,
						12.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						2.0,
						86.0,
						15.0,
						15.0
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
						555.500061,
						419.049722,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						2.0,
						73.0,
						15.0,
						15.0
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
						555.500061,
						503.049722,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						2.0,
						60.0,
						15.0,
						15.0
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
						555.500061,
						138.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						2.0,
						47.0,
						15.0,
						15.0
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
						555.500061,
						96.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						2.0,
						34.0,
						15.0,
						15.0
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
						555.500061,
						54.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						2.0,
						21.0,
						15.0,
						15.0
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
						115.500061,
						234.886803,
						154.0,
						19.0
					],
					"text": "j.list2parameter 2"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-2",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						396.500061,
						192.886803,
						50.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						250.0,
						65.363632,
						50.0,
						19.0
					],
					"text": "position"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 8.0,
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
						182.5,
						154.886803,
						47.0,
						16.0
					],
					"presentation": 1,
					"presentation_rect": [
						202.0,
						65.363632,
						47.0,
						16.0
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
						283.500061,
						192.886803,
						99.0,
						20.0
					],
					"text": "j.remote position"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 8.0,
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
						115.500061,
						154.886803,
						47.0,
						16.0
					],
					"presentation": 1,
					"presentation_rect": [
						153.979446,
						65.363632,
						47.0,
						16.0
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
						115.500061,
						370.380074,
						154.0,
						19.0
					],
					"text": "j.list2parameter 2"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-52",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						374.500061,
						328.380074,
						30.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						250.0,
						43.363632,
						30.0,
						19.0
					],
					"text": "size"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 8.0,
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
						182.5,
						290.380074,
						47.0,
						16.0
					],
					"presentation": 1,
					"presentation_rect": [
						202.0,
						43.363632,
						47.0,
						16.0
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
						283.500061,
						328.380074,
						77.0,
						20.0
					],
					"text": "j.remote size"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 8.0,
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
						115.500061,
						290.380074,
						47.0,
						16.0
					],
					"presentation": 1,
					"presentation_rect": [
						153.979446,
						43.363632,
						47.0,
						16.0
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
						3.0,
						144.380104,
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
						158.5,
						420.552224,
						155.0,
						20.0
					],
					"text": "j.remote fullscreen/shortcut"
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
					],
					"midpoints": [
						311.000061,
						621.2035,
						292.500061,
						621.2035,
						292.500061,
						471.260171,
						311.000061,
						471.260171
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
