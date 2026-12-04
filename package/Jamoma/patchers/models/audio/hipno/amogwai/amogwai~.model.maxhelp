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
        "rect": [ 100.0, 100.0, 1180.0, 928.0 ],
        "boxes": [
            {
                "box": {
                    "border": 0,
                    "filename": "helpdetails.js",
                    "id": "obj-21",
                    "ignoreclick": 1,
                    "jsarguments": [ "amogwai~.model" ],
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 6.0, 5.0, 678.0, 101.0 ]
                }
            },
            {
                "box": {
                    "fontface": 3,
                    "fontname": "Arial",
                    "fontsize": 16.0,
                    "id": "obj-20",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 55.0, 591.0, 232.0, 24.0 ],
                    "text": "The model"
                }
            },
            {
                "box": {
                    "fontface": 3,
                    "fontname": "Arial",
                    "fontsize": 16.0,
                    "id": "obj-19",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 792.5, 144.0, 208.0, 42.0 ],
                    "text": "Separate views for each of the nested models"
                }
            },
            {
                "box": {
                    "fontface": 3,
                    "fontname": "Arial",
                    "fontsize": 16.0,
                    "id": "obj-18",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 55.0, 144.0, 232.0, 24.0 ],
                    "text": "View for the combined model"
                }
            },
            {
                "box": {
                    "bubble": 1,
                    "bubblepoint": 0.04,
                    "bubbleside": 2,
                    "fontface": 2,
                    "id": "obj-13",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 55.0, 185.0, 210.0, 39.0 ],
                    "text": "Select presets from the pop-up menu"
                }
            },
            {
                "box": {
                    "bubble": 1,
                    "id": "obj-7",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 234.0, 701.0, 157.0, 37.0 ],
                    "text": "Combines a DSP model and a hipnoscope."
                }
            },
            {
                "box": {
                    "annotation": "none",
                    "args": [ "/amogwai/dsp/limiter" ],
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-12",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "limiter~.view.maxpat",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "" ],
                    "patching_rect": [ 792.5, 733.0, 300.0, 105.0 ],
                    "viewvisibility": 1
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
                    "patching_rect": [ 55.0, 757.0, 165.0, 47.0 ],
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
                    "annotation": "none",
                    "args": [ "/amogwai/hipnoscope", 250 ],
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-9",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "hipnoscope.view.maxpat",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "offset": [ 0.0, 0.0 ],
                    "patching_rect": [ 804.0, 255.0, 277.0, 249.0 ],
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "annotation": "Spectral shifting with feedback",
                    "args": [ "/amogwai/dsp" ],
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-8",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "spectral_shift~.view.maxpat",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "" ],
                    "patching_rect": [ 792.5, 591.0, 300.0, 70.0 ],
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "annotation": "none",
                    "args": [ "amogwai" ],
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-5",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "amogwai~.view.maxpat",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "offset": [ 0.0, 0.0 ],
                    "patching_rect": [ 55.0, 229.0, 600.0, 280.0 ],
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "id": "obj-4",
                    "local": 1,
                    "maxclass": "ezdac~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [ 55.0, 826.0, 45.0, 45.0 ]
                }
            },
            {
                "box": {
                    "clipheight": 69.0,
                    "data": {
                        "clips": [
                            {
                                "absolutepath": "duduk.aif",
                                "filename": "duduk.aif",
                                "filekind": "audiofile",
                                "id": "u789003534",
                                "loop": 1,
                                "content_state": {
                                    "timestretch": [ 0 ],
                                    "slurtime": [ 0.0 ],
                                    "pitchshift": [ 1.0 ],
                                    "originallength": [ 0.0, "ticks" ],
                                    "originaltempo": [ 120.0 ],
                                    "play": [ 0 ],
                                    "followglobaltempo": [ 0 ],
                                    "originallengthms": [ 0.0 ],
                                    "quality": [ "basic" ],
                                    "pitchcorrection": [ 0 ],
                                    "mode": [ "basic" ],
                                    "formant": [ 1.0 ],
                                    "speed": [ 1.0 ],
                                    "formantcorrection": [ 0 ],
                                    "basictuning": [ 440 ],
                                    "pitchshiftcent": [ 0 ]
                                }
                            }
                        ]
                    },
                    "id": "obj-3",
                    "maxclass": "playlist~",
                    "mode": "basic",
                    "numinlets": 1,
                    "numoutlets": 5,
                    "outlettype": [ "signal", "signal", "signal", "", "dictionary" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 55.0, 623.0, 600.0, 70.0 ],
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
                    "id": "obj-1",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 3,
                    "outlettype": [ "signal", "signal", "" ],
                    "patching_rect": [ 55.0, 709.0, 164.25, 22.0 ],
                    "text": "amogwai~.model amogwai"
                }
            },
            {
                "box": {
                    "angle": 296.610416,
                    "grad1": [ 0.311041, 0.314599, 0.318357, 1.0 ],
                    "grad2": [ 0.311041, 0.314599, 0.318357, 1.0 ],
                    "id": "obj-6",
                    "maxclass": "panel",
                    "mode": 1,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 792.5, 249.0, 300.0, 260.0 ],
                    "proportion": 0.532913,
                    "pt1": [ 0.361386, 0.130435 ],
                    "pt2": [ 0.688119, 0.782609 ],
                    "rounded": 0
                }
            },
            {
                "box": {
                    "angle": 270.0,
                    "border": 1,
                    "grad1": [ 0.376471, 0.384314, 0.4, 0.0 ],
                    "grad2": [ 0.290196, 0.309804, 0.301961, 0.0 ],
                    "id": "obj-24",
                    "maxclass": "panel",
                    "mode": 1,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 754.5, 124.0, 376.0, 768.0 ],
                    "proportion": 0.39,
                    "rounded": 0
                }
            },
            {
                "box": {
                    "angle": 270.0,
                    "border": 1,
                    "grad1": [ 0.376471, 0.384314, 0.4, 0.0 ],
                    "grad2": [ 0.290196, 0.309804, 0.301961, 0.0 ],
                    "id": "obj-23",
                    "maxclass": "panel",
                    "mode": 1,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 572.0, 699.0, 320.0 ],
                    "proportion": 0.39,
                    "rounded": 0
                }
            },
            {
                "box": {
                    "angle": 270.0,
                    "border": 1,
                    "grad1": [ 0.376471, 0.384314, 0.4, 0.0 ],
                    "grad2": [ 0.290196, 0.309804, 0.301961, 0.0 ],
                    "id": "obj-22",
                    "maxclass": "panel",
                    "mode": 1,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 124.0, 699.0, 413.0 ],
                    "proportion": 0.39,
                    "rounded": 0
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-11", 1 ],
                    "source": [ "obj-1", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "source": [ "obj-1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-4", 1 ],
                    "source": [ "obj-11", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-4", 0 ],
                    "source": [ "obj-11", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 1 ],
                    "source": [ "obj-3", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-3", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-11": [ "Gain", "Gain", 0 ],
            "obj-12::obj-12": [ "Lookahead[1]", "Lookahead", 0 ],
            "obj-12::obj-13": [ "Release[1]", "Release", 0 ],
            "obj-12::obj-15": [ "Postamp[1]", "Postamp", 0 ],
            "obj-12::obj-27": [ "Threshold[1]", "Threshold", 0 ],
            "obj-12::obj-30": [ "live.menu[1]", "live.menu", 0 ],
            "obj-12::obj-42": [ "live.text[5]", "live.text", 0 ],
            "obj-12::obj-45": [ "live.text[7]", "live.text", 0 ],
            "obj-12::obj-5": [ "Preamp[1]", "Preamp", 0 ],
            "obj-12::obj-6": [ "live.text[6]", "live.text", 0 ],
            "obj-5::obj-15": [ "Frequency offset", "Frequency offset", 0 ],
            "obj-5::obj-17": [ "Feedback level", "Feedback level", 0 ],
            "obj-5::obj-23": [ "Feedback delay time", "Feedback delay time", 0 ],
            "obj-5::obj-28": [ "Mix", "Mix", 0 ],
            "obj-5::obj-4": [ "Pitch shift (semintones)", "Pitch shift (semintones)", 0 ],
            "obj-5::obj-6::obj-10": [ "live.text", "live.text", 0 ],
            "obj-8::obj-16::obj-2::obj-12": [ "Lookahead", "Lookahead", 0 ],
            "obj-8::obj-16::obj-2::obj-13": [ "Release", "Release", 0 ],
            "obj-8::obj-16::obj-2::obj-15": [ "Postamp", "Postamp", 0 ],
            "obj-8::obj-16::obj-2::obj-27": [ "Threshold", "Threshold", 0 ],
            "obj-8::obj-16::obj-2::obj-30": [ "live.menu", "live.menu", 0 ],
            "obj-8::obj-16::obj-2::obj-42": [ "live.text[3]", "live.text", 0 ],
            "obj-8::obj-16::obj-2::obj-45": [ "live.text[2]", "live.text", 0 ],
            "obj-8::obj-16::obj-2::obj-5": [ "Preamp", "Preamp", 0 ],
            "obj-8::obj-16::obj-2::obj-6": [ "live.text[1]", "live.text", 0 ],
            "obj-8::obj-3": [ "live.dial", "Pitch shift", 0 ],
            "obj-8::obj-4": [ "live.dial[1]", "Freq shift", 0 ],
            "obj-8::obj-6": [ "live.dial[2]", "Feedback gain", 0 ],
            "obj-8::obj-7": [ "live.dial[3]", "Feedback time", 0 ],
            "obj-9::obj-10": [ "live.text[4]", "live.text", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "parameter_overrides": {
                "obj-12::obj-12": {
                    "parameter_longname": "Lookahead[1]"
                },
                "obj-12::obj-13": {
                    "parameter_longname": "Release[1]"
                },
                "obj-12::obj-15": {
                    "parameter_longname": "Postamp[1]"
                },
                "obj-12::obj-27": {
                    "parameter_longname": "Threshold[1]"
                },
                "obj-12::obj-30": {
                    "parameter_longname": "live.menu[1]"
                },
                "obj-12::obj-42": {
                    "parameter_longname": "live.text[5]"
                },
                "obj-12::obj-45": {
                    "parameter_longname": "live.text[7]"
                },
                "obj-12::obj-5": {
                    "parameter_longname": "Preamp[1]"
                },
                "obj-12::obj-6": {
                    "parameter_longname": "live.text[6]"
                },
                "obj-8::obj-16::obj-2::obj-42": {
                    "parameter_longname": "live.text[3]"
                },
                "obj-8::obj-16::obj-2::obj-6": {
                    "parameter_longname": "live.text[1]"
                },
                "obj-8::obj-6": {
                    "parameter_longname": "live.dial[2]"
                },
                "obj-9::obj-10": {
                    "parameter_longname": "live.text[4]"
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0
    }
}