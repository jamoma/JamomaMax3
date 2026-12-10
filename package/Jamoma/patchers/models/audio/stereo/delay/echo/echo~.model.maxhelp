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
        "rect": [ 340.0, 168.0, 982.0, 622.0 ],
        "showrootpatcherontab": 0,
        "showontab": 0,
        "boxes": [
            {
                "box": {
                    "border": 0,
                    "filename": "helpname.js",
                    "id": "obj-4",
                    "ignoreclick": 1,
                    "jsarguments": [ "10harmonics~.model" ],
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 10.0, 10.0, 446.951355, 57.567627 ]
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
                        "rect": [ 340.0, 194.0, 982.0, 596.0 ],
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
                                    "patching_rect": [ 27.0, 134.0, 314.0, 151.0 ],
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
                                    "jsarguments": [ "echo~.model" ],
                                    "maxclass": "jsui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 10.0, 10.0, 320.0, 87.0 ]
                                }
                            },
                            {
                                "box": {
                                    "bubble": 1,
                                    "id": "obj-14",
                                    "linecount": 3,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 796.0, 445.0, 149.0, 52.0 ],
                                    "text": "...or they can be instanciated separately:"
                                }
                            },
                            {
                                "box": {
                                    "bubble": 1,
                                    "id": "obj-12",
                                    "linecount": 3,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 794.0, 337.0, 153.0, 52.0 ],
                                    "text": "filter~.view and limiter~.view are available in the panel"
                                }
                            },
                            {
                                "box": {
                                    "annotation": "none",
                                    "fontface": 0,
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-10",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 488.0, 474.0, 300.0, 22.0 ],
                                    "text": "limiter~.view echo_help/limiter"
                                }
                            },
                            {
                                "box": {
                                    "bubble": 1,
                                    "id": "obj-9",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 194.0, 302.0, 228.0, 38.0 ],
                                    "text": "this model contains 2 sub-models : \nfilter~.model and limiter~.model"
                                }
                            },
                            {
                                "box": {
                                    "annotation": "none",
                                    "args": [ "echo_help" ],
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-7",
                                    "lockeddragscroll": 0,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "echo~.view.maxpat",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 488.0, 310.0, 300.0, 105.0 ],
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "annotation": "Stereo echo module.",
                                    "id": "obj-6",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 3,
                                    "outlettype": [ "signal", "signal", "" ],
                                    "patching_rect": [ 27.0, 310.0, 155.0, 22.0 ],
                                    "text": "echo~.model echo_help"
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
                                    "patching_rect": [ 27.0, 415.0, 165.0, 47.0 ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_initial": [ -12 ],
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
                                    "id": "obj-5",
                                    "local": 1,
                                    "maxclass": "ezdac~",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 27.0, 484.0, 45.0, 45.0 ]
                                }
                            },
                            {
                                "box": {
                                    "annotation": "none",
                                    "fontface": 0,
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 488.0, 441.0, 300.0, 22.0 ],
                                    "text": "filter~.view echo_help/filter"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 1 ],
                                    "source": [ "obj-11", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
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
                        ]
                    },
                    "patching_rect": [ 10.0, 85.0, 50.0, 22.0 ],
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
                        "rect": [ 0.0, 26.0, 982.0, 596.0 ],
                        "showontab": 1,
                        "boxes": [],
                        "lines": []
                    },
                    "patching_rect": [ 152.0, 242.0, 50.0, 22.0 ],
                    "text": "p ?",
                    "varname": "q_tab"
                }
            }
        ],
        "lines": [],
        "parameters": {
            "obj-2::obj-10::obj-12": [ "Lookahead[2]", "Lookahead", 0 ],
            "obj-2::obj-10::obj-13": [ "Release[2]", "Release", 0 ],
            "obj-2::obj-10::obj-15": [ "Postamp[2]", "Postamp", 0 ],
            "obj-2::obj-10::obj-27": [ "Threshold[2]", "Threshold", 0 ],
            "obj-2::obj-10::obj-30": [ "live.menu", "live.menu", 0 ],
            "obj-2::obj-10::obj-42": [ "live.text[10]", "live.text", 0 ],
            "obj-2::obj-10::obj-45": [ "live.text[9]", "live.text", 0 ],
            "obj-2::obj-10::obj-5": [ "Preamp[2]", "Preamp", 0 ],
            "obj-2::obj-10::obj-6": [ "live.text", "live.text", 0 ],
            "obj-2::obj-11": [ "Gain", "Gain", 0 ],
            "obj-2::obj-4::obj-12": [ "live.numbox[4]", "live.numbox[4]", 0 ],
            "obj-2::obj-4::obj-14": [ "live.numbox[2]", "live.numbox", 0 ],
            "obj-2::obj-4::obj-15": [ "live.menu[6]", "live.menu", 0 ],
            "obj-2::obj-4::obj-19": [ "live.numbox", "live.numbox", 0 ],
            "obj-2::obj-4::obj-22": [ "live.text[11]", "live.text", 0 ],
            "obj-2::obj-4::obj-7": [ "live.numbox[5]", "live.numbox", 0 ],
            "obj-2::obj-7::obj-17": [ "live.menu[4]", "live.menu[1]", 0 ],
            "obj-2::obj-7::obj-18": [ "live.text[8]", "live.text[3]", 0 ],
            "obj-2::obj-7::obj-21": [ "live.menu[5]", "live.menu[2]", 0 ],
            "obj-2::obj-7::obj-23": [ "live.dial", "Delay L", 0 ],
            "obj-2::obj-7::obj-24": [ "live.dial[1]", "Delay R", 0 ],
            "obj-2::obj-7::obj-25": [ "Feedback", "Feedback", 0 ],
            "obj-2::obj-7::obj-31::obj-1::obj-12": [ "Lookahead[1]", "Lookahead", 0 ],
            "obj-2::obj-7::obj-31::obj-1::obj-13": [ "Release[1]", "Release", 0 ],
            "obj-2::obj-7::obj-31::obj-1::obj-15": [ "Postamp[1]", "Postamp", 0 ],
            "obj-2::obj-7::obj-31::obj-1::obj-27": [ "Threshold[1]", "Threshold", 0 ],
            "obj-2::obj-7::obj-31::obj-1::obj-30": [ "live.menu[2]", "live.menu", 0 ],
            "obj-2::obj-7::obj-31::obj-1::obj-42": [ "live.text[4]", "live.text", 0 ],
            "obj-2::obj-7::obj-31::obj-1::obj-45": [ "live.text[6]", "live.text", 0 ],
            "obj-2::obj-7::obj-31::obj-1::obj-5": [ "Preamp[1]", "Preamp", 0 ],
            "obj-2::obj-7::obj-31::obj-1::obj-6": [ "live.text[5]", "live.text", 0 ],
            "obj-2::obj-7::obj-31::obj-2::obj-12": [ "live.numbox[7]", "live.numbox[4]", 0 ],
            "obj-2::obj-7::obj-31::obj-2::obj-14": [ "live.numbox[8]", "live.numbox", 0 ],
            "obj-2::obj-7::obj-31::obj-2::obj-15": [ "live.menu[3]", "live.menu", 0 ],
            "obj-2::obj-7::obj-31::obj-2::obj-19": [ "live.numbox[9]", "live.numbox", 0 ],
            "obj-2::obj-7::obj-31::obj-2::obj-22": [ "live.text[7]", "live.text", 0 ],
            "obj-2::obj-7::obj-31::obj-2::obj-7": [ "live.numbox[6]", "live.numbox", 0 ],
            "obj-2::obj-7::obj-3::obj-12": [ "Lookahead", "Lookahead", 0 ],
            "obj-2::obj-7::obj-3::obj-13": [ "Release", "Release", 0 ],
            "obj-2::obj-7::obj-3::obj-15": [ "Postamp", "Postamp", 0 ],
            "obj-2::obj-7::obj-3::obj-27": [ "Threshold", "Threshold", 0 ],
            "obj-2::obj-7::obj-3::obj-30": [ "live.menu[1]", "live.menu", 0 ],
            "obj-2::obj-7::obj-3::obj-42": [ "live.text[1]", "live.text", 0 ],
            "obj-2::obj-7::obj-3::obj-45": [ "live.text[3]", "live.text", 0 ],
            "obj-2::obj-7::obj-3::obj-5": [ "Preamp", "Preamp", 0 ],
            "obj-2::obj-7::obj-3::obj-6": [ "live.text[2]", "live.text", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "parameter_overrides": {
                "obj-2::obj-10::obj-12": {
                    "parameter_longname": "Lookahead[2]"
                },
                "obj-2::obj-10::obj-13": {
                    "parameter_longname": "Release[2]"
                },
                "obj-2::obj-10::obj-15": {
                    "parameter_longname": "Postamp[2]"
                },
                "obj-2::obj-10::obj-27": {
                    "parameter_longname": "Threshold[2]"
                },
                "obj-2::obj-10::obj-42": {
                    "parameter_longname": "live.text[10]"
                },
                "obj-2::obj-10::obj-45": {
                    "parameter_longname": "live.text[9]"
                },
                "obj-2::obj-10::obj-5": {
                    "parameter_longname": "Preamp[2]"
                },
                "obj-2::obj-4::obj-15": {
                    "parameter_longname": "live.menu[6]"
                },
                "obj-2::obj-4::obj-22": {
                    "parameter_longname": "live.text[11]"
                },
                "obj-2::obj-7::obj-18": {
                    "parameter_longname": "live.text[8]"
                },
                "obj-2::obj-7::obj-21": {
                    "parameter_longname": "live.menu[5]"
                },
                "obj-2::obj-7::obj-31::obj-1::obj-12": {
                    "parameter_longname": "Lookahead[1]"
                },
                "obj-2::obj-7::obj-31::obj-1::obj-13": {
                    "parameter_longname": "Release[1]"
                },
                "obj-2::obj-7::obj-31::obj-1::obj-15": {
                    "parameter_longname": "Postamp[1]"
                },
                "obj-2::obj-7::obj-31::obj-1::obj-27": {
                    "parameter_longname": "Threshold[1]"
                },
                "obj-2::obj-7::obj-31::obj-1::obj-30": {
                    "parameter_longname": "live.menu[2]"
                },
                "obj-2::obj-7::obj-31::obj-1::obj-42": {
                    "parameter_longname": "live.text[4]"
                },
                "obj-2::obj-7::obj-31::obj-1::obj-45": {
                    "parameter_longname": "live.text[6]"
                },
                "obj-2::obj-7::obj-31::obj-1::obj-5": {
                    "parameter_longname": "Preamp[1]"
                },
                "obj-2::obj-7::obj-31::obj-1::obj-6": {
                    "parameter_longname": "live.text[5]"
                },
                "obj-2::obj-7::obj-31::obj-2::obj-12": {
                    "parameter_longname": "live.numbox[7]"
                },
                "obj-2::obj-7::obj-31::obj-2::obj-14": {
                    "parameter_longname": "live.numbox[8]"
                },
                "obj-2::obj-7::obj-31::obj-2::obj-15": {
                    "parameter_longname": "live.menu[3]"
                },
                "obj-2::obj-7::obj-31::obj-2::obj-19": {
                    "parameter_longname": "live.numbox[9]"
                },
                "obj-2::obj-7::obj-31::obj-2::obj-22": {
                    "parameter_longname": "live.text[7]"
                },
                "obj-2::obj-7::obj-31::obj-2::obj-7": {
                    "parameter_longname": "live.numbox[6]"
                },
                "obj-2::obj-7::obj-3::obj-30": {
                    "parameter_longname": "live.menu[1]"
                },
                "obj-2::obj-7::obj-3::obj-45": {
                    "parameter_longname": "live.text[3]"
                },
                "obj-2::obj-7::obj-3::obj-6": {
                    "parameter_longname": "live.text[2]"
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0
    }
}