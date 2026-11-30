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
            760.0,
            620.0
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
                        "j.namespace_menu"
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
                    "text": "A model with something to choose:"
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
                        120.0,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "j.model menu_help"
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
                        380.0,
                        22.0
                    ],
                    "outlettype": [
                        "",
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "j.parameter level @type decimal @range 0 1 @description \"A parameter\""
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
                        300.0,
                        22.0
                    ],
                    "outlettype": [
                        "",
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "j.message start @type none @description \"A message\""
                }
            },
            {
                "box": {
                    "id": "r",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "patching_rect": [
                        20.0,
                        235.0,
                        290.0,
                        22.0
                    ],
                    "outlettype": [
                        "",
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "j.return meter @type decimal @description \"A return\""
                }
            },
            {
                "box": {
                    "id": "c_in",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        20.0,
                        275.0,
                        270.0,
                        20.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "For an input: parameters and returns"
                }
            },
            {
                "box": {
                    "id": "b_in",
                    "maxclass": "button",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        20.0,
                        300.0,
                        28.0,
                        28.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "parameter_enable": 0
                }
            },
            {
                "box": {
                    "id": "bc_in",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        56.0,
                        304.0,
                        170.0,
                        20.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "open the menu at the mouse"
                }
            },
            {
                "box": {
                    "id": "set_in",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [
                        150.0,
                        340.0,
                        130.0,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "set /menu_help/level"
                }
            },
            {
                "box": {
                    "id": "sc_in",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        285.0,
                        340.0,
                        100.0,
                        20.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "tick an address"
                }
            },
            {
                "box": {
                    "id": "m_in",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "patching_rect": [
                        20.0,
                        380.0,
                        160.0,
                        22.0
                    ],
                    "outlettype": [
                        "",
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "j.namespace_menu input"
                }
            },
            {
                "box": {
                    "id": "ps_in",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        20.0,
                        420.0,
                        75.0,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "prepend set"
                }
            },
            {
                "box": {
                    "id": "shown_in",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [
                        20.0,
                        455.0,
                        240.0,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": ""
                }
            },
            {
                "box": {
                    "id": "shc_in",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        20.0,
                        478.0,
                        140.0,
                        20.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "the chosen address"
                }
            },
            {
                "box": {
                    "id": "c_out",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        390.0,
                        275.0,
                        270.0,
                        20.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "For an output: parameters and messages"
                }
            },
            {
                "box": {
                    "id": "b_out",
                    "maxclass": "button",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        390.0,
                        300.0,
                        28.0,
                        28.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "parameter_enable": 0
                }
            },
            {
                "box": {
                    "id": "bc_out",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        426.0,
                        304.0,
                        170.0,
                        20.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "open the menu at the mouse"
                }
            },
            {
                "box": {
                    "id": "set_out",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [
                        520.0,
                        340.0,
                        130.0,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "set /menu_help/level"
                }
            },
            {
                "box": {
                    "id": "sc_out",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        655.0,
                        340.0,
                        100.0,
                        20.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "tick an address"
                }
            },
            {
                "box": {
                    "id": "m_out",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "patching_rect": [
                        390.0,
                        380.0,
                        160.0,
                        22.0
                    ],
                    "outlettype": [
                        "",
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "j.namespace_menu output"
                }
            },
            {
                "box": {
                    "id": "ps_out",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        390.0,
                        420.0,
                        75.0,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "prepend set"
                }
            },
            {
                "box": {
                    "id": "shown_out",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [
                        390.0,
                        455.0,
                        240.0,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": ""
                }
            },
            {
                "box": {
                    "id": "shc_out",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        390.0,
                        478.0,
                        140.0,
                        20.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "the chosen address"
                }
            },
            {
                "box": {
                    "id": "pc",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        20.0,
                        510.0,
                        240.0,
                        20.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "For patches, without the menu:"
                }
            },
            {
                "box": {
                    "id": "list",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [
                        20.0,
                        535.0,
                        70.0,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "menu:list"
                }
            },
            {
                "box": {
                    "id": "lc",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        100.0,
                        535.0,
                        220.0,
                        20.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "report the items in the Max console"
                }
            },
            {
                "box": {
                    "id": "choose",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [
                        20.0,
                        565.0,
                        180.0,
                        22.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "menu:choose /menu_help/level"
                }
            },
            {
                "box": {
                    "id": "chc",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        210.0,
                        565.0,
                        150.0,
                        20.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "choose an item"
                }
            },
            {
                "box": {
                    "id": "print",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        390.0,
                        540.0,
                        70.0,
                        22.0
                    ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "text": "print items"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "source": [
                        "b_in",
                        0
                    ],
                    "destination": [
                        "m_in",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "set_in",
                        0
                    ],
                    "destination": [
                        "m_in",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "m_in",
                        0
                    ],
                    "destination": [
                        "ps_in",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "ps_in",
                        0
                    ],
                    "destination": [
                        "shown_in",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "b_out",
                        0
                    ],
                    "destination": [
                        "m_out",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "set_out",
                        0
                    ],
                    "destination": [
                        "m_out",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "m_out",
                        0
                    ],
                    "destination": [
                        "ps_out",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "ps_out",
                        0
                    ],
                    "destination": [
                        "shown_out",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "list",
                        0
                    ],
                    "destination": [
                        "m_in",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "choose",
                        0
                    ],
                    "destination": [
                        "m_in",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "m_in",
                        1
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
