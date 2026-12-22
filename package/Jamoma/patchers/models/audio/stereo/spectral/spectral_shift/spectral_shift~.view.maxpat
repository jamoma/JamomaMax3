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
        "rect": [ 142.0, 96.0, 848.0, 642.0 ],
        "openinpresentation": 1,
        "gridsize": [ 5.0, 5.0 ],
        "boxes": [
            {
                "box": {
                    "id": "obj-1",
                    "background": 1,
                    "maxclass": "j.ui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 0.0, 0.0, 300.0, 70.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 0.0, 0.0, 300.0, 70.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 501.0, 145.0, 70.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 199.0, 20.5, 70.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "live.dial[3]",
                            "parameter_mmax": 200.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Feedback time",
                            "parameter_type": 0,
                            "parameter_unitstyle": 2
                        }
                    },
                    "varname": "live.dial[3]"
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 336.0, 145.0, 69.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 122.666664, 20.5, 70.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "live.text[3]",
                            "parameter_mmax": 6.0,
                            "parameter_mmin": -60.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Feedback gain",
                            "parameter_type": 0,
                            "parameter_units": "%.1f dB",
                            "parameter_unitstyle": 9
                        }
                    },
                    "varname": "live.dial[2]"
                }
            },
            {
                "box": {
                    "id": "obj-4",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 501.0, 23.0, 53.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 62.333336, 20.5, 53.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "live.dial[1]",
                            "parameter_mmax": 500.0,
                            "parameter_mmin": -500.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Freq shift",
                            "parameter_type": 0,
                            "parameter_unitstyle": 3
                        }
                    },
                    "varname": "live.dial[1]"
                }
            },
            {
                "box": {
                    "id": "obj-3",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 336.0, 23.0, 55.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 1.0, 20.5, 54.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "live.dial",
                            "parameter_mmax": 48.0,
                            "parameter_mmin": -48.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Pitch shift",
                            "parameter_type": 0,
                            "parameter_units": "%.1f Cents",
                            "parameter_unitstyle": 9
                        }
                    },
                    "varname": "live.dial"
                }
            },
            {
                "box": {
                    "fontface": 0,
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-13",
                    "linecount": 2,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 336.0, 205.0, 133.0, 35.0 ],
                    "text": "j.remote feedback/gain @unit db",
                    "varname": "feedback"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-25",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 501.0, 205.0, 132.0, 22.0 ],
                    "text": "j.remote feedback/time",
                    "varname": "right"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-22",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 501.0, 77.0, 135.0, 22.0 ],
                    "text": "j.remote frequency/shift"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-21",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 336.0, 76.0, 141.0, 22.0 ],
                    "text": "j.remote frequency/scale"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-51",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "" ],
                    "patching_rect": [ 273.5, 299.0, 127.0, 22.0 ],
                    "text": "j.receive~ audio/out.R"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-18",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "" ],
                    "patching_rect": [ 123.5, 299.0, 125.0, 22.0 ],
                    "text": "j.receive~ audio/out.L"
                }
            },
            {
                "box": {
                    "annotation": "amplitude of output signal 2",
                    "id": "obj-19",
                    "maxclass": "live.meter~",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "float", "int" ],
                    "patching_rect": [ 275.0, 330.0, 14.0, 78.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 288.0, 24.0, 5.0, 40.0 ],
                    "slidercolor": [ 0.07934807936557703, 0.07934804057876954, 0.0793480505472888, 1.0 ]
                }
            },
            {
                "box": {
                    "annotation": "amplitude of output signal 1",
                    "id": "obj-20",
                    "maxclass": "live.meter~",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "float", "int" ],
                    "patching_rect": [ 125.0, 330.0, 14.0, 78.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 281.0, 24.0, 5.0, 40.0 ],
                    "slidercolor": [ 0.07934807936557703, 0.07934804057876954, 0.0793480505472888, 1.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-16",
                    "maxclass": "newobj",
                    "numinlets": 1,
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
                        "rect": [ 218.0, 79.0, 300.0, 105.0 ],
                        "openinpresentation": 1,
                        "gridsize": [ 5.0, 5.0 ],
                        "toolbarvisible": 0,
                        "enablehscroll": 0,
                        "enablevscroll": 0,
                        "title": "/spectral_shift~(view)",
                        "boxes": [
                            {
                                "box": {
                                    "annotation": "none",
                                    "args": [ "limiter" ],
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-2",
                                    "lockeddragscroll": 0,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "limiter~.view.maxpat",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 0.0, 0.0, 300.0, 105.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 0.0, 0.0, 300.0, 105.0 ],
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "comment": "",
                                    "id": "obj-1",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 515.0, 10.0, 25.0, 25.0 ]
                                }
                            }
                        ],
                        "lines": [  ]
                    },
                    "patching_rect": [ 0.0, 80.0, 133.0, 22.0 ],
                    "text": "p \"spectral_shift Panel\""
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-8",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 15.0, 205.0, 288.0, 22.0 ],
                    "text": "j.view @description \"Spectral shifting with feedback\""
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-5",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 15.0, 330.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-2",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 15.0, 145.0, 25.0, 25.0 ]
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-16", 0 ],
                    "source": [ "obj-1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "midpoints": [ 345.5, 261.0, 330.5, 261.0, 330.5, 135.0, 345.5, 135.0 ],
                    "source": [ "obj-13", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-20", 0 ],
                    "source": [ "obj-18", 0 ]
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
                    "destination": [ "obj-3", 0 ],
                    "midpoints": [ 345.5, 105.0, 329.5, 105.0, 329.5, 13.0, 345.5, 13.0 ],
                    "source": [ "obj-21", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-4", 0 ],
                    "midpoints": [ 510.5, 106.0, 493.5, 106.0, 493.5, 13.0, 510.5, 13.0 ],
                    "source": [ "obj-22", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "midpoints": [ 510.5, 234.0, 494.5, 234.0, 494.5, 135.0, 510.5, 135.0 ],
                    "source": [ "obj-25", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-21", 0 ],
                    "source": [ "obj-3", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-22", 0 ],
                    "source": [ "obj-4", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-19", 0 ],
                    "source": [ "obj-51", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-13", 0 ],
                    "source": [ "obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-25", 0 ],
                    "source": [ "obj-7", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-5", 0 ],
                    "source": [ "obj-8", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-16::obj-2::obj-12": [ "Lookahead", "Lookahead", 0 ],
            "obj-16::obj-2::obj-13": [ "Release", "Release", 0 ],
            "obj-16::obj-2::obj-15": [ "Postamp", "Postamp", 0 ],
            "obj-16::obj-2::obj-27": [ "Threshold", "Threshold", 0 ],
            "obj-16::obj-2::obj-30": [ "live.menu", "live.menu", 0 ],
            "obj-16::obj-2::obj-42": [ "live.text[1]", "live.text", 0 ],
            "obj-16::obj-2::obj-45": [ "live.text[2]", "live.text", 0 ],
            "obj-16::obj-2::obj-5": [ "Preamp", "Preamp", 0 ],
            "obj-16::obj-2::obj-6": [ "live.text", "live.text", 0 ],
            "obj-3": [ "live.dial", "Pitch shift", 0 ],
            "obj-4": [ "live.dial[1]", "Freq shift", 0 ],
            "obj-6": [ "live.text[3]", "Feedback gain", 0 ],
            "obj-7": [ "live.dial[3]", "Feedback time", 0 ],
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