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
			114.0,
			44.0,
			825.0,
			462.0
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
					"id": "obj-45",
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
						105.0
					],
					"presentation": 1,
					"presentation_rect": [
						0.0,
						0.0,
						300.0,
						105.0
					],
					"text": "/no_model_address",
					"background": 1
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-5",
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
						215.0,
						369.0,
						154.0,
						19.0
					],
					"presentation_rect": [
						106.0,
						225.0,
						0.0,
						0.0
					],
					"text": "j.list2parameter 2"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-4",
					"maxclass": "flonum",
					"minimum": 0.0,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						275.0,
						325.0,
						35.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						111.0,
						43.0,
						45.0,
						19.0
					],
					"triscale": 0.9,
					"varname": "zoom[2]"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-3",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						605.0,
						325.0,
						50.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						111.0,
						23.0,
						45.0,
						19.0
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
						545.0,
						369.0,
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
					"id": "obj-23",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						490.0,
						214.0,
						74.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						138.0,
						83.0,
						74.0,
						19.0
					],
					"text": "Bound mode"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-14",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						243.0,
						214.0,
						53.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						163.0,
						23.0,
						80.0,
						19.0
					],
					"text": "Swap axes"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-2",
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
						415.0,
						244.0,
						116.0,
						19.0
					],
					"text": "j.remote boundmode"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-12",
					"items": [
						"ignore",
						",",
						"clear",
						",",
						"wrap",
						",",
						"clip",
						",",
						"fold"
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
						415.0,
						213.0,
						67.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						213.0,
						83.0,
						75.0,
						19.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-10",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						643.0,
						130.0,
						53.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						163.0,
						43.0,
						80.0,
						19.0
					],
					"text": "Flip vertical"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-7",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						545.0,
						325.0,
						50.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						63.0,
						23.0,
						45.0,
						19.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-11",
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
						160.0,
						84.0,
						19.0
					],
					"text": "j.remote angle",
					"varname": "angle[1]"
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
						615.0,
						161.0,
						94.0,
						19.0
					],
					"text": "j.remote rotate2",
					"varname": "rotate2[1]"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-16",
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						215.0,
						129.0,
						30.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						63.0,
						63.0,
						45.0,
						19.0
					],
					"triscale": 0.9,
					"varname": "angle"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-17",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						253.0,
						130.0,
						38.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						3.0,
						63.0,
						38.0,
						19.0
					],
					"text": "Angle"
				}
			},
			{
				"box": {
					"id": "obj-18",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						415.0,
						129.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						245.0,
						63.0,
						20.0,
						20.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"frgb": 0.0,
					"id": "obj-19",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						443.0,
						130.0,
						42.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						163.0,
						63.0,
						80.0,
						19.0
					],
					"text": "Mirror"
				}
			},
			{
				"box": {
					"id": "obj-20",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						615.0,
						129.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						245.0,
						43.0,
						20.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "obj-21",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						215.0,
						213.0,
						20.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						245.0,
						23.0,
						20.0,
						20.0
					]
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-25",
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
						680.0,
						403.0,
						85.0,
						19.0
					],
					"text": "j.remote offset",
					"varname": "offset_x"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-28",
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
						415.0,
						161.0,
						88.0,
						19.0
					],
					"text": "j.remote mirror",
					"varname": "mirror[1]"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-30",
					"maxclass": "flonum",
					"minimum": 0.0,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						215.0,
						325.0,
						35.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						63.0,
						43.0,
						45.0,
						19.0
					],
					"triscale": 0.9,
					"varname": "zoom"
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
						545.0,
						297.0,
						65.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						3.0,
						23.0,
						65.0,
						19.0
					],
					"text": "Offset (xy)"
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
						215.0,
						297.0,
						63.0,
						19.0
					],
					"presentation": 1,
					"presentation_rect": [
						3.0,
						43.0,
						63.0,
						19.0
					],
					"text": "Zoom (xy)"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-35",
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
						245.0,
						94.0,
						19.0
					],
					"text": "j.remote rotate1",
					"varname": "rotate1[1]"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-36",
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
						350.0,
						403.0,
						84.0,
						19.0
					],
					"text": "j.remote zoom",
					"varname": "zoom[1]"
				}
			},
			{
				"box": {
					"fontname": "Arial",
					"fontsize": 12.0,
					"id": "obj-42",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						25.0,
						173.0,
						40.0,
						19.0
					],
					"text": "j.view",
					"varname": "j.model"
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-43",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						25.0,
						217.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"comment": "",
					"id": "obj-44",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						25.0,
						129.0,
						25.0,
						25.0
					]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"destination": [
						"obj-25",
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
						568.0,
						394.0,
						667,
						394.0,
						667,
						321.0,
						614.5,
						321.0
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
						"obj-1",
						0
					],
					"midpoints": [
						554.5,
						394.0,
						520,
						394.0,
						520,
						321.0,
						554.5,
						321.0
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
						"obj-11",
						0
					],
					"midpoints": [
						224.5,
						185.0,
						199,
						185.0,
						199,
						123.0,
						224.5,
						123.0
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
						"obj-12",
						1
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
						"obj-15",
						0
					],
					"midpoints": [
						624.5,
						186.0,
						599,
						186.0,
						599,
						123.0,
						624.5,
						123.0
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
						"obj-16",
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
						"obj-18",
						0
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
						"obj-2",
						0
					],
					"midpoints": [
						424.5,
						269.0,
						399,
						269.0,
						399,
						207.0,
						424.5,
						207.0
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
						"obj-20",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-35",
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
						"obj-1",
						10
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-25",
						0
					],
					"midpoints": [
						689.5,
						428.0,
						800,
						428.0,
						800,
						363.0,
						689.5,
						363.0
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
						"obj-28",
						0
					],
					"midpoints": [
						424.5,
						186.0,
						399,
						186.0,
						399,
						123.0,
						424.5,
						123.0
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
						"obj-5",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-30",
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
						"obj-35",
						0
					],
					"midpoints": [
						224.5,
						270.0,
						199,
						270.0,
						199,
						207.0,
						224.5,
						207.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-5",
						10
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-36",
						0
					],
					"midpoints": [
						359.5,
						428.0,
						470,
						428.0,
						470,
						363.0,
						359.5,
						363.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-5",
						1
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
						"obj-43",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-42",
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
						"obj-44",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-30",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-5",
						0
					],
					"midpoints": [
						224.5,
						394.0,
						190,
						394.0,
						190,
						321.0,
						224.5,
						321.0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-36",
						0
					],
					"disabled": 0,
					"hidden": 0,
					"source": [
						"obj-5",
						10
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
						"obj-5",
						1
					],
					"midpoints": [
						238.0,
						394.0,
						337,
						394.0,
						337,
						321.0,
						284.5,
						321.0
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
						"obj-7",
						0
					]
				}
			}
		],
		"dependency_cache": [
			{
				"name": "j.list2parameter.maxpat",
				"bootpath": "/Users/reno/Documents/GITs/Jamoma/Implementations/Max/Jamoma/patchers/components/data/list2parameter",
				"patcherrelativepath": "../../../../components/data/list2parameter",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "j.ui.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.view.mxo",
				"type": "iLaX"
			},
			{
				"name": "j.remote.mxo",
				"type": "iLaX"
			}
		]
	}
}
