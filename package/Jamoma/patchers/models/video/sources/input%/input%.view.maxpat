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
        "rect": [ 134.0, 168.0, 919.0, 531.0 ],
        "openinpresentation": 1,
        "gridsize": [ 5.0, 5.0 ],
        "boxes": [
            {
                "box": {
                    "background": 1,
                    "id": "obj-34",
                    "maxclass": "j.ui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 0.0, 0.0, 300.0, 70.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 0.0, 0.0, 300.0, 70.0 ]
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
                    "outlettype": [ "", "", "", "", "", "", "", "", "", "", "" ],
                    "patching_rect": [ 571.0, 107.5, 154.0, 22.0 ],
                    "text": "j.list2parameter 2"
                }
            },
            {
                "box": {
                    "annotation": "none",
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-11",
                    "maxclass": "number",
                    "minimum": 0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 638.0, 65.5, 53.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 256.0, 45.0, 41.0, 22.0 ],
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
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 745.0, 107.5, 77.0, 22.0 ],
                    "text": "j.remote dim"
                }
            },
            {
                "box": {
                    "annotation": "none",
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-62",
                    "maxclass": "number",
                    "minimum": 0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 571.0, 65.5, 53.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 212.0, 45.0, 41.0, 22.0 ],
                    "triangle": 0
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
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 327.0, 303.5, 117.0, 22.0 ],
                    "text": "j.remote framemotor",
                    "varname": "source_mode[3]"
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 259.0, 303.5, 20.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 282.0, 24.0, 16.0, 16.0 ],
                    "hint": "framemotor: output frames continuously"
                }
            },
            {
                "box": {
                    "annotation": "none",
                    "fontname": "Arial",
                    "fontsize": 10.0,
                    "id": "obj-58",
                    "maxclass": "number",
                    "minimum": 0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 259.0, 262.0, 54.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 256.0, 23.0, 25.0, 19.0 ],
                    "triangle": 0,
                    "hint": "Frames per second"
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
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 327.0, 262.5, 137.0, 22.0 ],
                    "text": "j.remote framemotor/fps",
                    "varname": "source_mode[2]"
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
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 355.5, 66.5, 91.0, 22.0 ],
                    "text": "j.remote source",
                    "varname": "source_mode[1]"
                }
            },
            {
                "box": {
                    "allowdrag": 0,
                    "annotation": "Choose between 'cam', 'file' , 'noise' as input",
                    "autopopulate": 1,
                    "fontname": "Arial",
                    "fontsize": 10.0,
                    "hint": "",
                    "id": "obj-8",
                    "items": [ "file", ",", "cam", ",", "noise" ],
                    "labelclick": 1,
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 327.0, 25.5, 76.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 186.0, 23.0, 48.0, 18.0 ],
                    "varname": "source_mode"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-17",
                    "linecount": 2,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 16.0, 209.0, 300.0, 35.0 ],
                    "text": "j.view @description \"Input from either a camera - video file - noise synthesis - or a real time screen capture.\"",
                    "varname": "j.model"
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-18",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 16.0, 123.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-19",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 16.0, 272.5, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "annotation": "none",
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-3",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "input%.ui.maxpat",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "offset": [ 0.0, 0.0 ],
                    "patching_rect": [ 379.166656, 107.5, 72.0, 34.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 4.0, 21.0, 178.0, 48.0 ],
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "id": "obj-lbl-fps",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 900.0, 20.0, 24.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 234.0, 23.0, 23.0, 18.0 ],
                    "fontsize": 10.0,
                    "text": "fps"
                }
            },
            {
                "box": {
                    "id": "obj-lbl-dim",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 940.0, 20.0, 28.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 186.0, 47.0, 26.0, 18.0 ],
                    "fontsize": 10.0,
                    "text": "dim"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-58", 0 ],
                    "source": [ "obj-1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-4", 1 ],
                    "source": [ "obj-11", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-4", 10 ],
                    "source": [ "obj-12", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-19", 0 ],
                    "source": [ "obj-17", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-17", 0 ],
                    "source": [ "obj-18", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "source": [ "obj-2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "source": [ "obj-4", 1 ],
                    "midpoints": [ 594.0, 146.19140625, 550.182312, 146.19140625, 550.182312, 46.58984375, 647.5, 46.58984375 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-12", 0 ],
                    "source": [ "obj-4", 10 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-62", 0 ],
                    "source": [ "obj-4", 0 ],
                    "midpoints": [ 580.5, 139.5, 560.6744995, 139.5, 560.6744995, 55.0, 580.5, 55.0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-3", 0 ],
                    "source": [ "obj-5", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-8", 0 ],
                    "source": [ "obj-5", 0 ],
                    "midpoints": [ 365.0, 114.0, 312.0, 114.0, 312.0, 14.0, 336.5, 14.0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-58", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-4", 0 ],
                    "source": [ "obj-62", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-5", 0 ],
                    "source": [ "obj-8", 1 ]
                }
            }
        ],
        "autosave": 0
    }
}