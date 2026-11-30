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
        "rect": [ 80.0, 100.0, 1083.0, 939.0 ],
        "boxes": [
            {
                "box": {
                    "id": "i",
                    "maxclass": "j.inspector",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 591.0, 109.0, 420.0, 717.0 ]
                }
            },
            {
                "box": {
                    "border": 0,
                    "filename": "helpdetails.js",
                    "id": "head",
                    "ignoreclick": 1,
                    "jsarguments": [ "j.inspector" ],
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 0.0, 0.0, 558.0, 108.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "c0",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 138.0, 240.0, 20.0 ],
                    "text": "A model with something to look at:"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "model",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 30.0, 163.0, 140.0, 22.0 ],
                    "text": "j.model inspector_help"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "p",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 30.0, 193.0, 472.0, 22.0 ],
                    "text": "j.parameter level @type decimal @range 0 1 @clipmode both @description \"How loud\""
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "g",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 30.0, 223.0, 334.0, 22.0 ],
                    "text": "j.message start @type none @description \"Starts something\""
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "n",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 30.0, 293.0, 60.0, 22.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "nc",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 100.0, 294.0, 220.0, 20.0 ],
                    "text": "change the value and watch the row"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 30.0, 325.0, 165.0, 22.0 ],
                    "text": "j.send /inspector_help/level"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "lb",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 30.0, 441.0, 225.0, 22.0 ],
                    "text": "loadmess address /inspector_help/level"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "a1",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 30.0, 471.0, 175.0, 22.0 ],
                    "text": "address /inspector_help/level"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "a2",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 215.0, 471.0, 175.0, 22.0 ],
                    "text": "address /inspector_help/start"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "ac",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 496.0, 160.0, 20.0 ],
                    "text": "which node to show"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "t",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 30.0, 548.0, 60.0, 22.0 ],
                    "text": "get title"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "h",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 100.0, 548.0, 65.0, 22.0 ],
                    "text": "get height"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "c",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 175.0, 548.0, 130.0, 22.0 ],
                    "text": "get clipmode/choices"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "gc",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 573.0, 320.0, 20.0 ],
                    "text": "ask what is shown; the answers are in the Max console"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "to",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 608.0, 125.0, 22.0 ],
                    "text": "s inspector_help_in"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "print",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 591.0, 876.0, 90.0, 22.0 ],
                    "text": "print inspector"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "from",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 591.0, 53.0, 125.0, 22.0 ],
                    "text": "r inspector_help_in"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "note",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 396.0, 360.0, 33.0 ],
                    "text": "The inspector only shows: nothing can be changed in it. It takes the height of its rows."
                }
            },
            {
                "box": {
                    "background": 1,
                    "id": "obj-1",
                    "maxclass": "panel",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 570.0, 91.0, 465.0, 746.0 ]
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "to", 0 ],
                    "source": [ "a1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "to", 0 ],
                    "source": [ "a2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "to", 0 ],
                    "source": [ "c", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "i", 0 ],
                    "source": [ "from", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "to", 0 ],
                    "source": [ "h", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "print", 0 ],
                    "source": [ "i", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "to", 0 ],
                    "source": [ "lb", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "send", 0 ],
                    "source": [ "n", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "to", 0 ],
                    "source": [ "t", 0 ]
                }
            }
        ],
        "autosave": 0
    }
}