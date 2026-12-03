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
        "rect": [ 59.0, 104.0, 547.0, 520.0 ],
        "boxes": [
            {
                "box": {
                    "id": "obj-14",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 169.0, 115.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-15",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 169.0, 146.0, 66.0, 22.0 ],
                    "text": "file/play $1"
                }
            },
            {
                "box": {
                    "id": "obj-13",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 243.0, 115.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-11",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 243.0, 146.0, 67.0, 22.0 ],
                    "text": "file/loop $1"
                }
            },
            {
                "box": {
                    "id": "obj-3",
                    "linecount": 3,
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 143.0, 344.0, 50.0, 49.0 ],
                    "text": "file/time/relative 0."
                }
            },
            {
                "box": {
                    "border": 0,
                    "filename": "helpdetails.js",
                    "id": "obj-2",
                    "ignoreclick": 1,
                    "jsarguments": [ "soundfile~.model" ],
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 10.0, 10.0, 502.0, 87.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-10",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 35.0, 144.0, 105.0, 22.0 ],
                    "text": "file/path duduk.aif"
                }
            },
            {
                "box": {
                    "annotation": "none",
                    "args": [ "soundfile_help" ],
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-8",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "soundfile~.view.maxpat",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "" ],
                    "patching_rect": [ 189.0, 208.0, 300.0, 70.0 ],
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "annotation": "Stereo sound file player.",
                    "id": "obj-9",
                    "linecount": 2,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "signal", "signal", "" ],
                    "patching_rect": [ 35.0, 208.0, 105.0, 35.0 ],
                    "text": "soundfile~.model soundfile_help"
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "lastchannelcount": 0,
                    "maxclass": "live.gain~",
                    "numinlets": 2,
                    "numoutlets": 5,
                    "outlettype": [ "signal", "signal", "", "float", "list" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 35.0, 258.0, 62.0, 165.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ -30 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "Gain[1]",
                            "parameter_mmax": 6.0,
                            "parameter_mmin": -70.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Gain",
                            "parameter_type": 0,
                            "parameter_unitstyle": 4
                        }
                    },
                    "varname": "live.gain~[1]"
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "local": 1,
                    "maxclass": "ezdac~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [ 35.0, 438.0, 45.0, 45.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-5",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 51.0, 173.0, 83.0, 22.0 ],
                    "text": "file/path none"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "source": [ "obj-10", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "source": [ "obj-11", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "source": [ "obj-13", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-15", 0 ],
                    "source": [ "obj-14", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "source": [ "obj-15", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "source": [ "obj-5", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 1 ],
                    "midpoints": [ 55.25, 430.0, 70.5, 430.0 ],
                    "source": [ "obj-6", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "source": [ "obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-3", 1 ],
                    "source": [ "obj-9", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 1 ],
                    "source": [ "obj-9", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "source": [ "obj-9", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-6": [ "Gain[1]", "Gain", 0 ],
            "obj-8::obj-58": [ "live.text[17]", "live.text[4]", 0 ],
            "obj-8::obj-9::obj-14": [ "live.menu[6]", "live.menu", 0 ],
            "obj-8::obj-9::obj-16": [ "live.menu[5]", "live.menu", 0 ],
            "obj-8::obj-9::obj-29": [ "live.text[15]", "live.text", 0 ],
            "obj-8::obj-9::obj-36": [ "Slur Time[1]", "Slur Time", 0 ],
            "obj-8::obj-9::obj-37": [ "Basic Tuning[1]", "Basic Tuning", 0 ],
            "obj-8::obj-9::obj-41": [ "live.text[14]", "live.text", 0 ],
            "obj-8::obj-9::obj-43": [ "Pitch Shift[1]", "Pitch Shift", 0 ],
            "obj-8::obj-9::obj-45": [ "transposition[1]", "transposition", 0 ],
            "obj-8::obj-9::obj-5": [ "live.text[16]", "live.text", 0 ],
            "obj-8::obj-9::obj-59": [ "live.text[13]", "live.text", 0 ],
            "obj-8::obj-9::obj-65": [ "formant[1]", "formant", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "parameter_overrides": {
                "obj-8::obj-58": {
                    "parameter_longname": "live.text[17]"
                },
                "obj-8::obj-9::obj-14": {
                    "parameter_longname": "live.menu[6]"
                },
                "obj-8::obj-9::obj-16": {
                    "parameter_longname": "live.menu[5]"
                },
                "obj-8::obj-9::obj-29": {
                    "parameter_longname": "live.text[15]"
                },
                "obj-8::obj-9::obj-36": {
                    "parameter_longname": "Slur Time[1]"
                },
                "obj-8::obj-9::obj-37": {
                    "parameter_longname": "Basic Tuning[1]"
                },
                "obj-8::obj-9::obj-41": {
                    "parameter_longname": "live.text[14]"
                },
                "obj-8::obj-9::obj-43": {
                    "parameter_longname": "Pitch Shift[1]"
                },
                "obj-8::obj-9::obj-45": {
                    "parameter_longname": "transposition[1]"
                },
                "obj-8::obj-9::obj-5": {
                    "parameter_longname": "live.text[16]"
                },
                "obj-8::obj-9::obj-59": {
                    "parameter_longname": "live.text[13]"
                },
                "obj-8::obj-9::obj-65": {
                    "parameter_longname": "formant[1]"
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0
    }
}