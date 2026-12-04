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
        "rect": [ 208.0, 99.0, 662.0, 548.0 ],
        "gridsize": [ 5.0, 5.0 ],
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
                    "patching_rect": [ 86.5, 124.0, 314.0, 151.0 ],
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
                    "border": 0,
                    "filename": "helpdetails.js",
                    "id": "obj-1",
                    "ignoreclick": 1,
                    "jsarguments": [ "multidelay~.model" ],
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 10.0, 10.0, 467.0, 74.0 ]
                }
            },
            {
                "box": {
                    "annotation": "none",
                    "args": [ "multidelay_help" ],
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-7",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "multidelay~.view.maxpat",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "" ],
                    "patching_rect": [ 322.0, 311.0, 300.0, 105.0 ],
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "annotation": "sample-accurate stereo multidelay with feedback options.",
                    "id": "obj-6",
                    "linecount": 2,
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 3,
                    "outlettype": [ "signal", "signal", "" ],
                    "patching_rect": [ 86.5, 311.0, 119.0, 35.0 ],
                    "text": "multidelay~.model multidelay_help"
                }
            },
            {
                "box": {
                    "id": "obj-11",
                    "lastchannelcount": 0,
                    "maxclass": "live.gain~",
                    "numinlets": 2,
                    "numoutlets": 5,
                    "orientation": 1,
                    "outlettype": [ "signal", "signal", "", "float", "list" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 86.5, 416.0, 165.0, 47.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 0.0 ],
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
                    "id": "obj-3",
                    "local": 1,
                    "maxclass": "ezdac~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [ 86.5, 485.0, 45.0, 45.0 ]
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-3", 1 ],
                    "source": [ "obj-11", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-3", 0 ],
                    "source": [ "obj-11", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 1 ],
                    "source": [ "obj-2", 1 ]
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
                    "destination": [ "obj-11", 1 ],
                    "source": [ "obj-6", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "source": [ "obj-6", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-11": [ "Gain", "Gain", 0 ],
            "obj-7::obj-19": [ "Feedback[1]", "Feedback", 0 ],
            "obj-7::obj-3::obj-12": [ "Lookahead[3]", "Lookahead", 0 ],
            "obj-7::obj-3::obj-13": [ "Release[3]", "Release", 0 ],
            "obj-7::obj-3::obj-15": [ "Postamp[3]", "Postamp", 0 ],
            "obj-7::obj-3::obj-27": [ "Threshold[3]", "Threshold", 0 ],
            "obj-7::obj-3::obj-30": [ "live.menu[9]", "live.menu", 0 ],
            "obj-7::obj-3::obj-42": [ "live.text[21]", "live.text", 0 ],
            "obj-7::obj-3::obj-45": [ "live.text[20]", "live.text", 0 ],
            "obj-7::obj-3::obj-5": [ "Preamp[3]", "Preamp", 0 ],
            "obj-7::obj-3::obj-6": [ "live.text[22]", "live.text", 0 ],
            "obj-7::obj-5": [ "live.menu[8]", "live.menu[1]", 0 ],
            "obj-7::obj-8": [ "live.text[3]", "live.text[3]", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "parameter_overrides": {
                "obj-7::obj-19": {
                    "parameter_longname": "Feedback[1]"
                },
                "obj-7::obj-3::obj-12": {
                    "parameter_longname": "Lookahead[3]"
                },
                "obj-7::obj-3::obj-13": {
                    "parameter_longname": "Release[3]"
                },
                "obj-7::obj-3::obj-15": {
                    "parameter_longname": "Postamp[3]"
                },
                "obj-7::obj-3::obj-27": {
                    "parameter_longname": "Threshold[3]"
                },
                "obj-7::obj-3::obj-30": {
                    "parameter_longname": "live.menu[9]"
                },
                "obj-7::obj-3::obj-42": {
                    "parameter_longname": "live.text[21]"
                },
                "obj-7::obj-3::obj-45": {
                    "parameter_longname": "live.text[20]"
                },
                "obj-7::obj-3::obj-5": {
                    "parameter_longname": "Preamp[3]"
                },
                "obj-7::obj-3::obj-6": {
                    "parameter_longname": "live.text[22]"
                },
                "obj-7::obj-5": {
                    "parameter_longname": "live.menu[8]"
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0
    }
}