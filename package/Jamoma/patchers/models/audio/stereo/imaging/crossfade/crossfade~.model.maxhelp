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
        "rect": [ 134.0, 168.0, 674.0, 609.0 ],
        "showrootpatcherontab": 0,
        "showontab": 0,
        "boxes": [
            {
                "box": {
                    "border": 0,
                    "filename": "helpname.js",
                    "id": "obj-4",
                    "ignoreclick": 1,
                    "jsarguments": [ "crossfade~.model" ],
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 10.0, 10.0, 375.545013, 57.567627 ]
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
                        "rect": [ 134.0, 194.0, 674.0, 583.0 ],
                        "default_fontsize": 13.0,
                        "gridsize": [ 5.0, 5.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "border": 0,
                                    "filename": "helpdetails.js",
                                    "id": "obj-2",
                                    "ignoreclick": 1,
                                    "jsarguments": [ "crossfade~.model" ],
                                    "maxclass": "jsui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 10.0, 10.0, 515.0, 100.0 ]
                                }
                            },
                            {
                                "box": {
                                    "dontreplace": 1,
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-4",
                                    "linecount": 3,
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 150.0, 304.0, 100.0, 49.0 ],
                                    "text": "shape EqualPowerFade"
                                }
                            },
                            {
                                "box": {
                                    "annotation": "none",
                                    "args": [ "crossfade" ],
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-7",
                                    "lockeddragscroll": 0,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "crossfade~.view.maxpat",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 308.0, 257.0, 150.0, 70.0 ],
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "annotation": "Allows crossfades between 2 stereo sources. The first two inputs are the first source while the second 2 inputs are the second source",
                                    "id": "obj-6",
                                    "maxclass": "newobj",
                                    "numinlets": 4,
                                    "numoutlets": 3,
                                    "outlettype": [ "signal", "signal", "" ],
                                    "patching_rect": [ 45.0, 257.0, 205.0, 23.0 ],
                                    "text": "crossfade~.model crossfade"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "lastchannelcount": 0,
                                    "maxclass": "live.gain~",
                                    "numinlets": 2,
                                    "numoutlets": 5,
                                    "outlettype": [ "signal", "signal", "", "float", "list" ],
                                    "parameter_enable": 1,
                                    "patching_rect": [ 45.0, 304.0, 48.0, 165.0 ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_initial": [ -30 ],
                                            "parameter_initial_enable": 1,
                                            "parameter_longname": "Gain",
                                            "parameter_mmax": 6.0,
                                            "parameter_mmin": -70.0,
                                            "parameter_modmode": 0,
                                            "parameter_shortname": "Gain",
                                            "parameter_type": 0,
                                            "parameter_unitstyle": 4
                                        }
                                    },
                                    "varname": "live.gain~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-8",
                                    "local": 1,
                                    "maxclass": "ezdac~",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 45.0, 484.0, 45.0, 45.0 ]
                                }
                            },
                            {
                                "box": {
                                    "clipheight": 47.0,
                                    "data": {
                                        "clips": [
                                            {
                                                "absolutepath": "duduk.aif",
                                                "filename": "duduk.aif",
                                                "filekind": "audiofile",
                                                "id": "u147002934",
                                                "loop": 1,
                                                "content_state": {
                                                    "originaltempo": [ 120.0 ],
                                                    "play": [ 0 ],
                                                    "pitchcorrection": [ 0 ],
                                                    "quality": [ "basic" ],
                                                    "originallength": [ 0.0, "ticks" ],
                                                    "formantcorrection": [ 0 ],
                                                    "pitchshift": [ 1.0 ],
                                                    "followglobaltempo": [ 0 ],
                                                    "originallengthms": [ 0.0 ],
                                                    "timestretch": [ 0 ],
                                                    "slurtime": [ 0.0 ],
                                                    "mode": [ "basic" ],
                                                    "formant": [ 1.0 ],
                                                    "basictuning": [ 440 ],
                                                    "speed": [ 1.0 ],
                                                    "pitchshiftcent": [ 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "id": "obj-9",
                                    "maxclass": "playlist~",
                                    "mode": "basic",
                                    "numinlets": 1,
                                    "numoutlets": 5,
                                    "outlettype": [ "signal", "signal", "signal", "", "dictionary" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 45.0, 153.0, 265.0, 47.0 ],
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
                                    "clipheight": 47.0,
                                    "data": {
                                        "clips": [
                                            {
                                                "absolutepath": "brushes.aif",
                                                "filename": "brushes.aif",
                                                "filekind": "audiofile",
                                                "id": "u952002941",
                                                "loop": 1,
                                                "content_state": {
                                                    "originaltempo": [ 120.0 ],
                                                    "play": [ 0 ],
                                                    "pitchcorrection": [ 0 ],
                                                    "quality": [ "basic" ],
                                                    "originallength": [ 0.0, "ticks" ],
                                                    "formantcorrection": [ 0 ],
                                                    "pitchshift": [ 1.0 ],
                                                    "followglobaltempo": [ 0 ],
                                                    "originallengthms": [ 0.0 ],
                                                    "timestretch": [ 0 ],
                                                    "slurtime": [ 0.0 ],
                                                    "mode": [ "basic" ],
                                                    "formant": [ 1.0 ],
                                                    "basictuning": [ 440 ],
                                                    "speed": [ 1.0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "id": "obj-1",
                                    "maxclass": "playlist~",
                                    "mode": "basic",
                                    "numinlets": 1,
                                    "numoutlets": 5,
                                    "outlettype": [ "signal", "signal", "signal", "", "dictionary" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 346.0, 153.0, 275.0, 47.0 ],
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
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-6", 3 ],
                                    "midpoints": [ 419.5, 228.0, 240.5, 228.0 ],
                                    "source": [ "obj-1", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-6", 2 ],
                                    "midpoints": [ 355.5, 216.0, 178.5, 216.0 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 1 ],
                                    "midpoints": [ 61.75, 476.0, 80.5, 476.0 ],
                                    "source": [ "obj-5", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 0 ],
                                    "source": [ "obj-5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 1 ],
                                    "source": [ "obj-6", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 1 ],
                                    "midpoints": [ 147.5, 291.5, 83.5, 291.5 ],
                                    "source": [ "obj-6", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "source": [ "obj-6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-6", 1 ],
                                    "midpoints": [ 116.0, 239.5, 116.5, 239.5 ],
                                    "source": [ "obj-9", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-6", 0 ],
                                    "source": [ "obj-9", 0 ]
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
                        "rect": [ 0.0, 26.0, 674.0, 583.0 ],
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
            "obj-2::obj-5": [ "Gain", "Gain", 0 ],
            "obj-2::obj-7::obj-10": [ "Crossfade", "Crossfade", 0 ],
            "obj-2::obj-7::obj-21": [ "live.menu", "Shape", 0 ],
            "obj-2::obj-7::obj-22": [ "live.menu[1]", "Shape", 0 ],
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