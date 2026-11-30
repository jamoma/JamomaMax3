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
            80.0,
            100.0,
            970.0,
            640.0
        ],
        "default_fontname": "Arial",
        "default_fontsize": 12.0,
        "boxes": [
            {
                "box": {
                    "id": "head",
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        0.0,
                        0.0,
                        640.0,
                        110.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "filename": "helpdetails.js",
                    "jsarguments": [
                        "j.inspector"
                    ],
                    "ignoreclick": 1,
                    "border": 0,
                    "parameter_enable": 0
                }
            },
            {
                "box": {
                    "id": "c0",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        20.0,
                        120.0,
                        240.0,
                        20.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "A model with something to look at:"
                }
            },
            {
                "box": {
                    "id": "model",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        20.0,
                        145.0,
                        140.0,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "j.model inspector_help"
                }
            },
            {
                "box": {
                    "id": "p",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "patching_rect": [
                        20.0,
                        175.0,
                        430.0,
                        22.0
                    ],
                    "outlettype": [
                        "",
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "j.parameter level @type decimal @range 0 1 @clipmode both @description \"How loud\""
                }
            },
            {
                "box": {
                    "id": "g",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "patching_rect": [
                        20.0,
                        205.0,
                        330.0,
                        22.0
                    ],
                    "outlettype": [
                        "",
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "j.message start @type none @description \"Starts something\""
                }
            },
            {
                "box": {
                    "id": "n",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "patching_rect": [
                        20.0,
                        240.0,
                        60.0,
                        22.0
                    ],
                    "outlettype": [
                        "",
                        ""
                    ],
                    "parameter_enable": 0
                }
            },
            {
                "box": {
                    "id": "nc",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        90.0,
                        240.0,
                        220.0,
                        20.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "change the value and watch the row"
                }
            },
            {
                "box": {
                    "id": "send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        20.0,
                        285.0,
                        165.0,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "j.send /inspector_help/level"
                }
            },
            {
                "box": {
                    "id": "lb",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        20.0,
                        375.0,
                        225.0,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "loadmess address /inspector_help/level"
                }
            },
            {
                "box": {
                    "id": "a1",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [
                        20.0,
                        405.0,
                        175.0,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "address /inspector_help/level"
                }
            },
            {
                "box": {
                    "id": "a2",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [
                        205.0,
                        405.0,
                        175.0,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "address /inspector_help/start"
                }
            },
            {
                "box": {
                    "id": "ac",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        20.0,
                        430.0,
                        160.0,
                        20.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "which node to show"
                }
            },
            {
                "box": {
                    "id": "t",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [
                        20.0,
                        460.0,
                        60.0,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "get title"
                }
            },
            {
                "box": {
                    "id": "h",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [
                        90.0,
                        460.0,
                        65.0,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "get height"
                }
            },
            {
                "box": {
                    "id": "c",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [
                        165.0,
                        460.0,
                        130.0,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "get clipmode/choices"
                }
            },
            {
                "box": {
                    "id": "gc",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        20.0,
                        485.0,
                        320.0,
                        20.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "ask what is shown; the answers are in the Max console"
                }
            },
            {
                "box": {
                    "id": "to",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        20.0,
                        520.0,
                        125.0,
                        22.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "s inspector_help_in"
                }
            },
            {
                "box": {
                    "id": "print",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        20.0,
                        590.0,
                        90.0,
                        22.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "print inspector"
                }
            },
            {
                "box": {
                    "id": "from",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "patching_rect": [
                        520.0,
                        115.0,
                        125.0,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "r inspector_help_in"
                }
            },
            {
                "box": {
                    "id": "i",
                    "maxclass": "j.inspector",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        520.0,
                        150.0,
                        420.0,
                        420.0
                    ],
                    "outlettype": [
                        ""
                    ]
                }
            },
            {
                "box": {
                    "id": "note",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        20.0,
                        330.0,
                        400.0,
                        35.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "The inspector only shows: nothing can be changed in it. It takes the height of its rows.",
                    "linecount": 2
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "source": [
                        "n",
                        0
                    ],
                    "destination": [
                        "send",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "lb",
                        0
                    ],
                    "destination": [
                        "to",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "a1",
                        0
                    ],
                    "destination": [
                        "to",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "a2",
                        0
                    ],
                    "destination": [
                        "to",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "t",
                        0
                    ],
                    "destination": [
                        "to",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "h",
                        0
                    ],
                    "destination": [
                        "to",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "c",
                        0
                    ],
                    "destination": [
                        "to",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "from",
                        0
                    ],
                    "destination": [
                        "i",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "i",
                        0
                    ],
                    "destination": [
                        "print",
                        0
                    ]
                }
            }
        ]
    }
}
