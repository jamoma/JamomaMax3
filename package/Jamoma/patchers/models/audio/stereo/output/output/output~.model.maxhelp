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
        "rect": [ 134.0, 168.0, 729.0, 613.0 ],
        "showrootpatcherontab": 0,
        "showontab": 0,
        "boxes": [
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-31",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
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
                        "rect": [ 0.0, 26.0, 729.0, 587.0 ],
                        "gridsize": [ 5.0, 5.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "border": 0,
                                    "filename": "helpname.js",
                                    "id": "obj-900",
                                    "ignoreclick": 1,
                                    "jsarguments": [ "output~.model" ],
                                    "maxclass": "jsui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 10.0, 10.0, 299.0, 58.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-13",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 65.0, 224.0, 318.0, 20.0 ],
                                    "text": "Automatically assign file name to recorded sound file:"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-12",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 65.0, 75.0, 156.0, 20.0 ],
                                    "text": "Record to a specified file:"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 0,
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 39.0, 295.0, 129.0, 22.0 ],
                                    "text": "j.send output_help"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-3",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 65.0, 252.0, 125.0, 22.0 ],
                                    "text": "record/file/path auto"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-11",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 65.0, 139.0, 189.0, 22.0 ],
                                    "text": "record/file/path mydrumloop.aif"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-7",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 65.0, 105.0, 306.0, 22.0 ],
                                    "text": "record/file/path ~/Desktop/myJamomaRecording.aif"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "midpoints": [ 74.5, 169.0, 48.5, 169.0 ],
                                    "source": [ "obj-11", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "midpoints": [ 74.5, 281.0, 48.5, 281.0 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "midpoints": [ 74.5, 134.0, 48.5, 134.0 ],
                                    "source": [ "obj-7", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 47.5, 140.0, 48.0, 22.0 ],
                    "text": "p more"
                }
            },
            {
                "box": {
                    "border": 0,
                    "filename": "helpname.js",
                    "id": "obj-4",
                    "ignoreclick": 1,
                    "jsarguments": [ "output~.model" ],
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 10.0, 10.0, 316.499725, 57.567627 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-2",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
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
                        "rect": [ 134.0, 194.0, 729.0, 587.0 ],
                        "default_fontsize": 13.0,
                        "gridsize": [ 5.0, 5.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "clipheight": 29.2,
                                    "data": {
                                        "clips": [
                                            {
                                                "absolutepath": "duduk.aif",
                                                "filename": "duduk.aif",
                                                "filekind": "audiofile",
                                                "id": "u655000960",
                                                "loop": 1,
                                                "content_state": {
                                                    "followglobaltempo": [ 0 ],
                                                    "timestretch": [ 0 ],
                                                    "pitchshift": [ 1.0 ],
                                                    "play": [ 0 ],
                                                    "quality": [ "basic" ],
                                                    "formantcorrection": [ 0 ],
                                                    "formant": [ 1.0 ],
                                                    "originallength": [ 0.0, "ticks" ],
                                                    "originallengthms": [ 0.0 ],
                                                    "slurtime": [ 0.0 ],
                                                    "mode": [ "basic" ],
                                                    "originaltempo": [ 120.0 ],
                                                    "speed": [ 1.0 ],
                                                    "basictuning": [ 440 ],
                                                    "pitchcorrection": [ 0 ],
                                                    "pitchshiftcent": [ 0 ]
                                                }
                                            },
                                            {
                                                "absolutepath": "cherokee.aif",
                                                "filename": "cherokee.aif",
                                                "filekind": "audiofile",
                                                "id": "u448004191",
                                                "loop": 1,
                                                "content_state": {
                                                    "loop": 1
                                                }
                                            },
                                            {
                                                "absolutepath": "drumLoop.aif",
                                                "filename": "drumLoop.aif",
                                                "filekind": "audiofile",
                                                "id": "u764003841",
                                                "loop": 1,
                                                "content_state": {
                                                    "loop": 1
                                                }
                                            },
                                            {
                                                "absolutepath": "brushes.aif",
                                                "filename": "brushes.aif",
                                                "filekind": "audiofile",
                                                "id": "u618001613",
                                                "loop": 1,
                                                "content_state": {
                                                    "loop": 1
                                                }
                                            },
                                            {
                                                "absolutepath": "sho0630.aif",
                                                "filename": "sho0630.aif",
                                                "filekind": "audiofile",
                                                "id": "u846004322",
                                                "loop": 1,
                                                "content_state": {
                                                    "loop": 1
                                                }
                                            }
                                        ]
                                    },
                                    "id": "obj-2",
                                    "maxclass": "playlist~",
                                    "mode": "basic",
                                    "numinlets": 1,
                                    "numoutlets": 5,
                                    "outlettype": [ "signal", "signal", "signal", "", "dictionary" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 35.0, 153.0, 314.0, 151.0 ],
                                    "quality": "basic",
                                    "saved_attribute_attributes": {
                                        "candicane2": {
                                            "expression": ""
                                        },
                                        "candicane3": {
                                            "expression": ""
                                        },
                                        "candicane4": {
                                            "expression": ""
                                        },
                                        "candicane5": {
                                            "expression": ""
                                        },
                                        "candicane6": {
                                            "expression": ""
                                        },
                                        "candicane7": {
                                            "expression": ""
                                        },
                                        "candicane8": {
                                            "expression": ""
                                        }
                                    }
                                }
                            },
                            {
                                "box": {
                                    "annotation": "none",
                                    "args": [ "output_help" ],
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-10",
                                    "lockeddragscroll": 0,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "output~.view.maxpat",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 298.0, 348.0, 300.0, 175.0 ],
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "annotation": "A generic audio output model with built in master saturation, limiter, and recording abilities.",
                                    "fontsize": 12.0,
                                    "id": "obj-8",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 35.0, 348.0, 165.0, 22.0 ],
                                    "text": "output~.model output_help"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "filename": "helpdetails.js",
                                    "id": "obj-1",
                                    "ignoreclick": 1,
                                    "jsarguments": [ "output~.model" ],
                                    "maxclass": "jsui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 10.0, 9.0, 675.0, 92.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-9",
                                    "maxclass": "newobj",
                                    "numinlets": 4,
                                    "numoutlets": 4,
                                    "outlettype": [ "", "", "", "" ],
                                    "patching_rect": [ 35.0, 397.0, 202.0, 22.0 ],
                                    "text": "route file/time cpu record/file/time"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-42",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 34.0, 441.0, 203.0, 22.0 ],
                                    "text": "saturation/active 1"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 1 ],
                                    "source": [ "obj-2", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 0 ],
                                    "source": [ "obj-2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 0 ],
                                    "source": [ "obj-8", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-42", 1 ],
                                    "source": [ "obj-9", 3 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 10.0, 85.0, 50.0, 22.0 ],
                    "saved_object_attributes": {
                        "fontsize": 13.0
                    },
                    "text": "p basic",
                    "varname": "basic_tab"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-3",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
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
                        "rect": [ 0.0, 26.0, 729.0, 587.0 ],
                        "showontab": 1,
                        "boxes": [],
                        "lines": []
                    },
                    "patching_rect": [ 169.0, 317.0, 50.0, 22.0 ],
                    "text": "p ?",
                    "varname": "q_tab"
                }
            }
        ],
        "lines": [],
        "parameters": {
            "obj-2::obj-10::obj-100": [ "live.text[7]", "live.text[1]", 0 ],
            "obj-2::obj-10::obj-102": [ "live.text[3]", "live.text", 0 ],
            "obj-2::obj-10::obj-103": [ "live.text[5]", "live.text", 0 ],
            "obj-2::obj-10::obj-104": [ "live.dial[1]", "Depth", 0 ],
            "obj-2::obj-10::obj-106": [ "live.dial[3]", "Release", 0 ],
            "obj-2::obj-10::obj-107": [ "live.dial[4]", "Preamp", 0 ],
            "obj-2::obj-10::obj-108": [ "live.text[6]", "live.text[4]", 0 ],
            "obj-2::obj-10::obj-110": [ "live.numbox[1]", "live.numbox[1]", 0 ],
            "obj-2::obj-10::obj-111": [ "live.numbox[2]", "live.numbox[2]", 0 ],
            "obj-2::obj-10::obj-12::obj-12": [ "Lookahead", "Lookahead", 0 ],
            "obj-2::obj-10::obj-12::obj-13": [ "Release", "Release", 0 ],
            "obj-2::obj-10::obj-12::obj-15": [ "Postamp", "Postamp", 0 ],
            "obj-2::obj-10::obj-12::obj-27": [ "Threshold", "Threshold", 0 ],
            "obj-2::obj-10::obj-12::obj-30": [ "live.menu", "live.menu", 0 ],
            "obj-2::obj-10::obj-12::obj-42": [ "live.text[1]", "live.text", 0 ],
            "obj-2::obj-10::obj-12::obj-45": [ "live.text[2]", "live.text", 0 ],
            "obj-2::obj-10::obj-12::obj-5": [ "Preamp", "Preamp", 0 ],
            "obj-2::obj-10::obj-12::obj-6": [ "live.text", "live.text", 0 ],
            "obj-2::obj-10::obj-17": [ "Master Gain[1]", "Master Gain", 0 ],
            "obj-2::obj-10::obj-6": [ "live.dial[5]", "Preamp", 0 ],
            "obj-2::obj-10::obj-82": [ "pan", "Pan", 0 ],
            "obj-2::obj-10::obj-90": [ "live.text[4]", "live.text[1]", 0 ],
            "obj-2::obj-10::obj-97": [ "live.numbox", "CPU", 0 ],
            "obj-2::obj-10::obj-98": [ "live.menu[1]", "live.menu", 0 ],
            "obj-2::obj-10::obj-99": [ "live.menu[2]", "live.menu[2]", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0
    }
}