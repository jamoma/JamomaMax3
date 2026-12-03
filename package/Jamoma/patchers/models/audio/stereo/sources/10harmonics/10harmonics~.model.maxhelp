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
        "rect": [ 100.0, 100.0, 582.0, 582.0 ],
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
                        "rect": [ 100.0, 126.0, 582.0, 556.0 ],
                        "default_fontsize": 13.0,
                        "gridsize": [ 5.0, 5.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "border": 0,
                                    "filename": "helpdetails.js",
                                    "id": "obj-1",
                                    "ignoreclick": 1,
                                    "jsarguments": [ "10harmonics~.model" ],
                                    "maxclass": "jsui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 10.0, 10.0, 506.0, 91.0 ]
                                }
                            },
                            {
                                "box": {
                                    "dontreplace": 1,
                                    "id": "obj-9",
                                    "linecount": 2,
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 110.0, 294.0, 82.0, 38.0 ],
                                    "text": "harmonic.10/gain -54."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "lastchannelcount": 0,
                                    "maxclass": "live.gain~",
                                    "numinlets": 2,
                                    "numoutlets": 5,
                                    "outlettype": [ "signal", "signal", "", "float", "list" ],
                                    "parameter_enable": 1,
                                    "patching_rect": [ 37.0, 294.0, 48.0, 165.0 ],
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
                                    "id": "obj-5",
                                    "local": 1,
                                    "maxclass": "ezdac~",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 37.0, 474.0, 45.0, 45.0 ]
                                }
                            },
                            {
                                "box": {
                                    "annotation": "none",
                                    "args": [ "10harmonics_help" ],
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-7",
                                    "lockeddragscroll": 0,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "10harmonics~.view.maxpat",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 229.5, 242.0, 300.0, 140.0 ],
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "annotation": "Additive synthesis using 10 harmonic partials.",
                                    "id": "obj-4",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "signal", "signal", "" ],
                                    "patching_rect": [ 37.0, 242.0, 155.0, 38.0 ],
                                    "text": "10harmonics~.model 10harmonics_help"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-14",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 37.0, 211.0, 80.0, 22.0 ],
                                    "text": "frequency $1"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-11",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 37.0, 185.0, 34.0, 22.0 ],
                                    "text": "mtof"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-6",
                                    "maxclass": "kslider",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "int", "int" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 37.0, 140.0, 252.0, 41.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-14", 0 ],
                                    "source": [ "obj-11", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-14", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 1 ],
                                    "midpoints": [ 53.75, 466.0, 72.5, 466.0 ],
                                    "source": [ "obj-3", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 1 ],
                                    "source": [ "obj-4", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "source": [ "obj-4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 1 ],
                                    "source": [ "obj-4", 2 ]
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
                        "rect": [ 0.0, 26.0, 582.0, 556.0 ],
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
            "obj-2::obj-3": [ "Gain[1]", "Gain", 0 ],
            "obj-2::obj-7::obj-15": [ "live.numbox[23]", "live.numbox", 0 ],
            "obj-2::obj-7::obj-16": [ "live.numbox[22]", "live.numbox", 0 ],
            "obj-2::obj-7::obj-21": [ "live.numbox[21]", "live.numbox", 0 ],
            "obj-2::obj-7::obj-23": [ "live.numbox[20]", "live.numbox", 0 ],
            "obj-2::obj-7::obj-32": [ "live.numbox[19]", "live.numbox", 0 ],
            "obj-2::obj-7::obj-34": [ "live.numbox[18]", "live.numbox", 0 ],
            "obj-2::obj-7::obj-35": [ "live.numbox[17]", "live.numbox", 0 ],
            "obj-2::obj-7::obj-36": [ "live.numbox[16]", "live.numbox", 0 ],
            "obj-2::obj-7::obj-37": [ "live.numbox[15]", "live.numbox", 0 ],
            "obj-2::obj-7::obj-38": [ "live.numbox[14]", "live.numbox[10]", 0 ],
            "obj-2::obj-7::obj-6": [ "live.numbox[24]", "live.numbox", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "parameter_overrides": {
                "obj-2::obj-7::obj-15": {
                    "parameter_longname": "live.numbox[23]"
                },
                "obj-2::obj-7::obj-16": {
                    "parameter_longname": "live.numbox[22]"
                },
                "obj-2::obj-7::obj-21": {
                    "parameter_longname": "live.numbox[21]"
                },
                "obj-2::obj-7::obj-23": {
                    "parameter_longname": "live.numbox[20]"
                },
                "obj-2::obj-7::obj-32": {
                    "parameter_longname": "live.numbox[19]"
                },
                "obj-2::obj-7::obj-34": {
                    "parameter_longname": "live.numbox[18]"
                },
                "obj-2::obj-7::obj-35": {
                    "parameter_longname": "live.numbox[17]"
                },
                "obj-2::obj-7::obj-36": {
                    "parameter_longname": "live.numbox[16]"
                },
                "obj-2::obj-7::obj-37": {
                    "parameter_longname": "live.numbox[15]"
                },
                "obj-2::obj-7::obj-38": {
                    "parameter_longname": "live.numbox[14]"
                },
                "obj-2::obj-7::obj-6": {
                    "parameter_longname": "live.numbox[24]"
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0
    }
}