{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 7,
			"minor": 1,
			"revision": 0,
			"architecture": "x86",
			"modernui": 1
		},
		"rect": [
			322.0,
			327.0,
			1613.0,
			140.0
		],
		"bglocked": 0,
		"openinpresentation": 1,
		"default_fontsize": 12.0,
		"default_fontface": 0,
		"default_fontname": "Arial",
		"gridonopen": 1,
		"gridsize": [
			5.0,
			5.0
		],
		"gridsnaponopen": 1,
		"objectsnaponopen": 1,
		"statusbarvisible": 2,
		"toolbarvisible": 1,
		"lefttoolbarpinned": 0,
		"toptoolbarpinned": 0,
		"righttoolbarpinned": 0,
		"bottomtoolbarpinned": 0,
		"toolbars_unpinned_last_save": 0,
		"tallnewobj": 0,
		"boxanimatetime": 200,
		"enablehscroll": 1,
		"enablevscroll": 1,
		"devicewidth": 0.0,
		"description": "",
		"digest": "",
		"tags": "",
		"style": "",
		"subpatcher_template": "",
		"boxes": [
			{
				"box": {
					"id": "obj-11",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						513.681824,
						413.0,
						68.0,
						22.0
					],
					"style": "",
					"text": "route none"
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
					"patching_rect": [
						328.5,
						781.227264,
						100.0,
						22.0
					],
					"style": "",
					"text": "prepend symbol"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-13",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						766.181824,
						587.0,
						100.0,
						35.0
					],
					"style": "",
					"text": "substitute set setsymbol"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-7",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						""
					],
					"patching_rect": [
						739.181824,
						499.0,
						46.0,
						22.0
					],
					"style": "",
					"text": "t 0 l"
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
						"bang",
						""
					],
					"patching_rect": [
						535.295471,
						514.0,
						71.386353,
						22.0
					],
					"style": "",
					"text": "t b l"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-3",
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
						766.181824,
						543.0,
						86.0,
						22.0
					],
					"style": "",
					"text": "j.remote in|out"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-82",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						""
					],
					"patching_rect": [
						565.181824,
						268.0,
						48.0,
						22.0
					],
					"style": "",
					"text": "t 0 l"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-81",
					"linecount": 3,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						128.636353,
						1048.727264,
						215.454529,
						49.0
					],
					"style": "",
					"text": "j.parameter window @type boolean @description \"display preview in a floating window\""
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-68",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						902.227356,
						1265.318146,
						115.0,
						22.0
					],
					"style": "",
					"text": "prepend colormode"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-67",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						769.636353,
						1221.318146,
						65.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						33.181816,
						115.227234,
						65.0,
						20.0
					],
					"style": "",
					"text": "colormode"
				}
			},
			{
				"box": {
					"annotation": "none",
					"id": "obj-65",
					"maxclass": "tab",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						848.636353,
						1221.318146,
						112.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						100.181816,
						115.227234,
						73.818184,
						20.0
					],
					"style": "",
					"tabs": [
						"argb",
						"uyvy"
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-64",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1034.045471,
						1221.318146,
						192.0,
						22.0
					],
					"style": "",
					"text": "j.parameter colormode"
				}
			},
			{
				"box": {
					"hidden": 1,
					"id": "obj-38",
					"maxclass": "jit.pwindow",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						470.227295,
						1287.318146,
						80.0,
						60.0
					],
					"presentation": 1,
					"presentation_rect": [
						185.272736,
						57.772724,
						105.727264,
						75.454544
					],
					"varname": "pwindow"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-63",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1301.727356,
						911.227264,
						93.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						185.272736,
						95.227234,
						93.0,
						20.0
					],
					"style": "",
					"text": "window position"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-61",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						890.227356,
						911.227264,
						73.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						185.272736,
						54.227234,
						73.0,
						20.0
					],
					"style": "",
					"text": "window size"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-44",
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1365.727356,
						997.227264,
						50.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						235.272736,
						112.227234,
						50.0,
						22.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-45",
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1301.727356,
						997.227264,
						50.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						185.272736,
						112.227234,
						50.0,
						22.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-46",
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
						1301.727356,
						1041.227264,
						154.0,
						22.0
					],
					"style": "",
					"text": "j.list2parameter 2"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-49",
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
						1436.727356,
						997.227264,
						145.0,
						22.0
					],
					"style": "",
					"text": "j.remote window_position"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-51",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1301.727356,
						1144.239227,
						100.0,
						22.0
					],
					"style": "",
					"text": "prepend pos"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-52",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1301.727356,
						1087.239227,
						189.0,
						35.0
					],
					"style": "",
					"text": "j.parameter window_position @type array"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-40",
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						954.227356,
						997.227264,
						50.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						235.272736,
						71.227234,
						50.0,
						22.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-41",
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						890.227356,
						997.227264,
						50.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						185.272736,
						71.227234,
						50.0,
						22.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-39",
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
						890.227356,
						1041.227264,
						154.0,
						22.0
					],
					"style": "",
					"text": "j.list2parameter 2"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-32",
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
						1145.727356,
						997.227264,
						142.0,
						22.0
					],
					"style": "",
					"text": "j.remote window_size"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-9",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						890.227356,
						1144.239227,
						100.0,
						22.0
					],
					"style": "",
					"text": "prepend size"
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
						890.227356,
						1087.239227,
						177.0,
						35.0
					],
					"style": "",
					"text": "j.parameter window_size @type array"
				}
			},
			{
				"box": {
					"id": "obj-130",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						128.636353,
						1005.50003,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						152.0,
						93.227234,
						20.0,
						20.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"fontface": 0,
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-128",
					"maxclass": "jit.fpsgui",
					"mode": 2,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						799.181824,
						1099.057342,
						46.0,
						35.0
					],
					"presentation": 1,
					"presentation_rect": [
						127.54541,
						54.227234,
						46.0,
						35.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"fontface": 0,
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-127",
					"maxclass": "jit.fpsgui",
					"mode": 3,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						721.181824,
						1099.057342,
						64.0,
						35.0
					],
					"presentation": 1,
					"presentation_rect": [
						63.090881,
						54.227234,
						64.0,
						35.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-126",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 3,
					"outlettype": [
						"bang",
						"bang",
						""
					],
					"patching_rect": [
						128.636353,
						1119.727264,
						100.0,
						22.0
					],
					"style": "",
					"text": "sel 0 1"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-125",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						128.636353,
						1169.318146,
						121.0,
						22.0
					],
					"style": "",
					"text": "script show pwindow"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-124",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						263.636353,
						1213.318146,
						115.0,
						22.0
					],
					"style": "",
					"text": "script hide pwindow"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-123",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						128.636353,
						1257.318146,
						86.136383,
						22.0
					],
					"save": [
						"#N",
						"thispatcher",
						";",
						"#Q",
						"end",
						";"
					],
					"style": "",
					"text": "thispatcher"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-122",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						395.227295,
						1144.239227,
						61.0,
						22.0
					],
					"style": "",
					"text": "visible $1"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-120",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"patching_rect": [
						470.227295,
						1119.727264,
						28.0,
						22.0
					],
					"style": "",
					"text": "+ 1"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-118",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						470.227295,
						1163.727264,
						76.954559,
						22.0
					],
					"style": "",
					"text": "gate 2 1"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-117",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"jit_matrix",
						""
					],
					"patching_rect": [
						528.181824,
						1099.057342,
						111.0,
						22.0
					],
					"style": "",
					"text": "jit.matrix @adapt 1",
					"varname": "picture"
				}
			},
			{
				"box": {
					"id": "obj-111",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						688.181824,
						837.54544,
						20.0,
						20.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"id": "obj-110",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1224.727356,
						781.227264,
						20.0,
						20.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-108",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"patching_rect": [
						688.181824,
						928.727264,
						44.0,
						22.0
					],
					"style": "",
					"text": "&&"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-107",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						688.181824,
						879.54544,
						44.0,
						22.0
					],
					"style": "",
					"text": "bondo"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-105",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						821.750061,
						737.227264,
						32.5,
						22.0
					],
					"style": "",
					"text": "0"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-103",
					"linecount": 2,
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						868.954529,
						737.227264,
						196.0,
						33.0
					],
					"style": "",
					"text": "if no instance or if module active 0 : disable receive"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-89",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						528.181824,
						837.54544,
						108.909096,
						22.0
					],
					"style": "",
					"text": "sprintf %s:signal"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-85",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"int"
					],
					"patching_rect": [
						528.181824,
						751.363647,
						172.181824,
						22.0
					],
					"style": "",
					"text": "t s 1"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-74",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						528.181824,
						881.54544,
						125.0,
						22.0
					],
					"style": "",
					"text": "prepend address"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-70",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						328.5,
						707.363647,
						164.772705,
						35.0
					],
					"style": "",
					"text": "j.parameter in|out_instance @type string @priority 3 @default 1"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-57",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"bang",
						""
					],
					"patching_rect": [
						821.750061,
						693.227264,
						46.0,
						22.0
					],
					"style": "",
					"text": "sel 0"
				}
			},
			{
				"box": {
					"allowdrag": 0,
					"annotation": "none",
					"hint": "instance",
					"id": "obj-58",
					"items": "1",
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
						512.181824,
						707.363647,
						51.000015,
						22.0
					],
					"prefix": "/brcosa%/data/out.",
					"presentation": 1,
					"presentation_rect": [
						256.0,
						26.363636,
						35.0,
						22.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-59",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						512.181824,
						649.227264,
						579.0,
						22.0
					],
					"style": "",
					"text": "j.namespace @output brothers @format umenu_prefix"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-29",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						162.636353,
						1005.50003,
						91.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						63.090881,
						93.227234,
						91.0,
						20.0
					],
					"style": "",
					"text": "floating window"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-10",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						535.295471,
						457.0,
						183.681793,
						35.0
					],
					"style": "",
					"text": "j.parameter in|out @type string @priority 1 @default out"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-60",
					"linecount": 2,
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						49.5,
						517.318176,
						74.0,
						35.0
					],
					"style": "",
					"text": "colormode 0"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-56",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						1224.727356,
						737.227264,
						115.0,
						22.0
					],
					"style": "",
					"text": "j.receive data/active"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-27",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						688.181824,
						1008.318206,
						59.0,
						22.0
					],
					"style": "",
					"text": "active $1"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-47",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						471.909119,
						1055.057342,
						35.0,
						22.0
					],
					"style": "",
					"text": "j.in"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-50",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						513.681824,
						356.0,
						309.318176,
						35.0
					],
					"style": "",
					"text": "j.parameter monitoredModel @type string @description \"Name of the model that is to be monitored.\" @priority 2"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-53",
					"linecount": 3,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						18.0,
						371.0,
						310.0,
						49.0
					],
					"style": "",
					"text": "j.model @description \"An oscilloscope emulator for viewing waverforms or analyzing phase relationships.\" @presets preview%.model.presets.txt",
					"varname": "j.model[1]"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-54",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						18.0,
						543.0,
						26.0,
						26.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"fontface": 0,
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-43",
					"maxclass": "jit.fpsgui",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						653.181824,
						1099.057342,
						54.0,
						35.0
					],
					"presentation": 1,
					"presentation_rect": [
						8.0,
						54.227234,
						54.0,
						35.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-31",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						6.0,
						230.0,
						117.0,
						22.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"annotation": "none",
					"id": "obj-42",
					"maxclass": "tab",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						747.136353,
						457.0,
						112.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						172.545456,
						26.363636,
						73.818184,
						20.0
					],
					"style": "",
					"tabs": [
						"in",
						"out"
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-33",
					"linecount": 2,
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"bang",
						""
					],
					"patching_rect": [
						528.181854,
						1221.318146,
						149.0,
						35.0
					],
					"style": "",
					"text": "jit.window #1 @visible 0"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-8",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						513.681824,
						605.227264,
						133.5,
						22.0
					],
					"style": "",
					"text": "sprintf %s/data/%s"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-2",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						528.181824,
						1055.057342,
						100.0,
						22.0
					],
					"style": "",
					"text": "j.receive"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-21",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						513.681824,
						560.318176,
						40.0,
						22.0
					],
					"style": "",
					"text": "zl reg"
				}
			},
			{
				"box": {
					"annotation": "Refresh the list of models",
					"hint": "Refresh the list of models",
					"id": "obj-17",
					"maxclass": "textbutton",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						524.681824,
						7.0,
						158.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						172.545456,
						0.0,
						78.0,
						19.0
					],
					"style": "",
					"text": "Refresh list"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-19",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						524.681824,
						92.0,
						56.0,
						22.0
					],
					"style": "",
					"text": "deferlow"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-20",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						524.681824,
						48.0,
						69.0,
						22.0
					],
					"style": "",
					"text": "loadmess /"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-83",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 7,
							"minor": 1,
							"revision": 0,
							"architecture": "x86",
							"modernui": 1
						},
						"rect": [
							25.0,
							69.0,
							574.0,
							319.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 12.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							15.0,
							15.0
						],
						"gridsnaponopen": 1,
						"objectsnaponopen": 1,
						"statusbarvisible": 2,
						"toolbarvisible": 1,
						"lefttoolbarpinned": 0,
						"toptoolbarpinned": 0,
						"righttoolbarpinned": 0,
						"bottomtoolbarpinned": 0,
						"toolbars_unpinned_last_save": 0,
						"tallnewobj": 0,
						"boxanimatetime": 200,
						"enablehscroll": 1,
						"enablevscroll": 1,
						"devicewidth": 0.0,
						"description": "",
						"digest": "",
						"tags": "",
						"style": "",
						"subpatcher_template": "",
						"boxes": [
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-71",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										172.0,
										199.0,
										40.0,
										20.0
									],
									"style": "",
									"text": "zl reg"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-72",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"bang",
										""
									],
									"patching_rect": [
										172.0,
										79.0,
										40.0,
										20.0
									],
									"style": "",
									"text": "t b s"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-77",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										193.0,
										155.0,
										73.0,
										20.0
									],
									"style": "",
									"text": "fromsymbol"
								}
							},
							{
								"box": {
									"bubble": 1,
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-79",
									"linecount": 4,
									"maxclass": "comment",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										366.0,
										113.0,
										162.0,
										64.0
									],
									"style": "",
									"text": "because when prefix is set as \"/\" there is automatically a \"Mac:\" added before"
								}
							},
							{
								"box": {
									"fontname": "Arial",
									"fontsize": 12.0,
									"id": "obj-80",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 5,
									"outlettype": [
										"",
										"",
										"",
										"",
										""
									],
									"patching_rect": [
										193.0,
										113.0,
										141.0,
										20.0
									],
									"style": "",
									"text": "regexp .+:/ @substitute /"
								}
							},
							{
								"box": {
									"comment": "",
									"id": "obj-81",
									"maxclass": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										172.0,
										36.0,
										25.0,
										25.0
									],
									"style": ""
								}
							},
							{
								"box": {
									"comment": "",
									"id": "obj-82",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										172.0,
										252.0,
										25.0,
										25.0
									],
									"style": ""
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"destination": [
										"obj-82",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-71",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-71",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-72",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-80",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-72",
										1
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-71",
										1
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-77",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-77",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-80",
										3
									],
									"midpoints": [
										294.0,
										146.0,
										202.5,
										146.0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-77",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-80",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-72",
										0
									],
									"disabled": 0,
									"hidden": 0,
									"source": [
										"obj-81",
										0
									]
								}
							}
						]
					},
					"patching_rect": [
						565.181824,
						224.0,
						107.0,
						22.0
					],
					"saved_object_attributes": {
						"description": "",
						"digest": "",
						"globalpatchername": "",
						"style": "",
						"tags": ""
					},
					"style": "",
					"text": "p filter_harddrive:/"
				}
			},
			{
				"box": {
					"allowdrag": 0,
					"annotation": "Name of the model that is to be monitored.",
					"hint": "Choose what model to monitor",
					"id": "obj-5",
					"items": [
						"brcosa%",
						",",
						"echo~",
						",",
						"echo~.1",
						",",
						"echo~.1/filter",
						",",
						"echo~.1/limiter",
						",",
						"echo~/filter",
						",",
						"echo~/limiter",
						",",
						"foo",
						",",
						"foo/filter",
						",",
						"foo/limiter",
						",",
						"noise%",
						",",
						"preview%_help"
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
						524.681824,
						180.0,
						100.0,
						22.0
					],
					"prefix": "Macintosh HD:/",
					"presentation": 1,
					"presentation_rect": [
						8.0,
						26.363636,
						156.545456,
						22.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-24",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						524.681824,
						136.0,
						296.0,
						22.0
					],
					"style": "",
					"text": "j.namespace @filter/list model @format umenu_prefix"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-1",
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
						594.181824,
						312.0,
						150.0,
						22.0
					],
					"style": "",
					"text": "j.remote monitoredModel"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-23",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						18.0,
						320.0,
						26.0,
						26.0
					],
					"style": ""
				}
			},
			{
				"box": {
					"fontface": 0,
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-25",
					"maxclass": "j.ui",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						0.0,
						0.0,
						300.0,
						140.0
					],
					"presentation": 1,
					"presentation_rect": [
						0.0,
						0.0,
						300.0,
						140.0
					],
					"text": "/preview%_help"
				}
			},
			{
				"box": {
					"id": "obj-m11-1",
					"maxclass": "newobj",
					"numinlets": 5,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						827.727356,
						823.227264,
						282.5,
						22.0
					],
					"text": "combine /none /data/ out . 1 @triggers -1"
				}
			},
			{
				"box": {
					"id": "obj-m11-2",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						827.727356,
						867.227264,
						48.5,
						22.0
					],
					"text": "t b s"
				}
			},
			{
				"box": {
					"id": "obj-m11-3",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1018.227356,
						953.227264,
						113.5,
						22.0
					],
					"text": "prepend address"
				}
			},
			{
				"box": {
					"id": "obj-m11-4",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						827.727356,
						953.227264,
						48.5,
						22.0
					],
					"text": "t 1 1"
				}
			}
		],
		"lines": [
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
						0
					],
					"midpoints": [
						603.681824,
						339.409088,
						501.681824,
						339.409088,
						501.681824,
						161.0,
						534.181824,
						161.0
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
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-111",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-105",
						0
					],
					"midpoints": [
						831.250061,
						829.818145,
						697.681824,
						829.818145
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-108",
						1
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-107",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-108",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-107",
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
						"obj-108",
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
						"obj-11",
						1
					],
					"midpoints": [
						572.181824,
						439.681824,
						523.181824,
						439.681824
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-107",
						1
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-110",
						0
					],
					"midpoints": [
						1234.227356,
						848.636383,
						735.590943,
						848.636383
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-107",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-111",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-118",
						1
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-117",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-33",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-118",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-38",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-118",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-118",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-120",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-33",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-122",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-123",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-124",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-123",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-125",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-124",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-126",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-125",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-126",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-42",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-13",
						0
					],
					"midpoints": [
						775.681824,
						629.0,
						908.204529,
						629.0,
						908.204529,
						434.0,
						756.636353,
						434.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-81",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-130",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-58",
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
						"obj-20",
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
						"obj-24",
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
						"obj-117",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-2",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-127",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-2",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-128",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-2",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-43",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-2",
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
						"obj-20",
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
						"obj-21",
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
						"obj-23",
						0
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
						"obj-24",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-31",
						1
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
						"obj-2",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-27",
						0
					],
					"midpoints": [
						697.681824,
						1044.080108,
						537.681824,
						1044.080108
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
						"obj-3",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-39",
						10
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-32",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-32",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-39",
						10
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-40",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-39",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-41",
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
						"obj-21",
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
						"obj-8",
						1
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
						"obj-39",
						1
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-40",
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
						"obj-41",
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
						"obj-42",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-46",
						1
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
						"obj-46",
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
						"obj-44",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-46",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-45",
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
						"obj-49",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-46",
						10
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-117",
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
						"obj-46",
						10
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-49",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-83",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-5",
						1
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
						"obj-50",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-33",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-51",
						0
					],
					"midpoints": [
						1311.227356,
						1185.380401,
						537.681854,
						1185.380401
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
						"obj-52",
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
						"obj-60",
						1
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
						"obj-110",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-70",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-58",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-85",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-58",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-57",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-59",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-58",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-59",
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
						"obj-6",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-65",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-64",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-64",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-65",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-68",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-65",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-33",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-68",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-38",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-68",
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
						"obj-7",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-58",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-7",
						0
					],
					"midpoints": [
						748.681824,
						631.0,
						489.45459,
						631.0,
						489.45459,
						674.318176,
						521.681824,
						674.318176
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
						"obj-70",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-59",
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
						"obj-120",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-81",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-122",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-81",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-126",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-81",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-130",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-81",
						0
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
						"obj-82",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-58",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-82",
						0
					],
					"midpoints": [
						574.681824,
						318.5,
						471.45459,
						318.5,
						471.45459,
						674.318176,
						521.681824,
						674.318176
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-82",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-83",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-111",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-85",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-89",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-85",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-33",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-9",
						0
					],
					"midpoints": [
						899.727356,
						1185.380401,
						537.681854,
						1185.380401
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-50",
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
						"obj-10",
						0
					],
					"destination": [
						"obj-m11-1",
						2
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-70",
						0
					],
					"destination": [
						"obj-m11-1",
						4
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
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-2",
						1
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
						"obj-2",
						0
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
						"obj-110",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-m11-4",
						1
					],
					"destination": [
						"obj-130",
						0
					]
				}
			}
		]
	}
}