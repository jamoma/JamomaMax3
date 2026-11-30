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
            100.0,
            100.0,
            420.0,
            540.0
        ],
        "openinpresentation": 1,
        "default_fontname": "Arial",
        "default_fontsize": 12.0,
        "boxes": [
            {
                "box": {
                    "id": "obj-1",
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        20.0,
                        20.0,
                        30.0,
                        30.0
                    ],
                    "comment": "address <a>, get <attribute>"
                }
            },
            {
                "box": {
                    "id": "obj-2",
                    "maxclass": "j.inspector",
                    "varname": "inspector",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        20.0,
                        70.0,
                        420.0,
                        540.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        0.0,
                        0.0,
                        420.0,
                        540.0
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-3",
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        460.0,
                        70.0,
                        30.0,
                        30.0
                    ],
                    "comment": "the answers to get"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "source": [
                        "obj-1",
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
                        "obj-2",
                        0
                    ],
                    "destination": [
                        "obj-3",
                        0
                    ]
                }
            }
        ]
    }
}
