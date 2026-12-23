{
    "patcher": {
        "fileversion": 1,
        "appversion": {
            "major": 9,
            "minor": 2,
            "revision": 3,
            "architecture": "x64",
            "modernui": 1
        },
        "classnamespace": "box",
        "rect": [ 134.0, 168.0, 760.0, 679.0 ],
        "gridsize": [ 5.0, 5.0 ],
        "boxes": [
            {
                "box": {
                    "border": 0,
                    "filename": "helpdetails.js",
                    "id": "obj-21",
                    "ignoreclick": 1,
                    "jsarguments": [ "television%.model" ],
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 10.0, 10.0, 700.0, 74.0 ]
                }
            },
            {
                "box": {
                    "depthbuffer": 1,
                    "doublebuffer": 1,
                    "fsaa": 0,
                    "id": "obj-19",
                    "maxclass": "jit.pwindow",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "jit_matrix", "" ],
                    "patching_rect": [ 25.0, 483.0, 240.0, 180.0 ],
                    "pwinoutlettype": 0,
                    "stereo": 0,
                    "sync": 1
                }
            },
            {
                "box": {
                    "args": [ "dishes" ],
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-1",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "movie%.module.maxpat",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 25.0, 167.0, 300.0, 140.0 ],
                    "varname": "dishes",
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "args": [ "tvhelp" ],
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-8",
                    "lockeddragscroll": 1,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "television%.module.maxpat",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 25.0, 343.0, 300.0, 70.0 ],
                    "varname": "tvhelp",
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-t2m",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 25.0, 435.0, 131.0, 22.0 ],
                    "text": "texture2matrix%.model"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-t2mc",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 164.0, 436.0, 330.0, 20.0 ],
                    "text": "reads the texture back, so that it can be shown here"
                }
            },
            {
                "box": {
                    "id": "obj-l0",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 39.0, 317.0, 37.0, 20.0 ],
                    "text": "input"
                }
            },
            {
                "box": {
                    "id": "obj-init",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 2,
                            "revision": 3,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 100.0, 100.0, 490.0, 140.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-i0",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 20.0, 180.0, 22.0 ],
                                    "text": "j.initialized /dishes"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m0",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 50.0, 55.0, 22.0 ],
                                    "text": "chickens"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-n0",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 80.0, 210.0, 22.0 ],
                                    "text": "j.send /dishes/preset:recall"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-i2",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 250.0, 20.0, 180.0, 22.0 ],
                                    "text": "j.initialized /tvhelp"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m2",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 250.0, 50.0, 90.0, 22.0 ],
                                    "text": "default"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-n2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 250.0, 80.0, 210.0, 22.0 ],
                                    "text": "j.send /tvhelp/preset:recall"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-m0", 0 ],
                                    "source": [ "obj-i0", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-m2", 0 ],
                                    "source": [ "obj-i2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-n0", 0 ],
                                    "source": [ "obj-m0", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-n2", 0 ],
                                    "source": [ "obj-m2", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 25.0, 119.0, 81.0, 22.0 ],
                    "text": "p Initialisation"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-8", 0 ],
                    "source": [ "obj-1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-t2m", 0 ],
                    "source": [ "obj-8", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-19", 0 ],
                    "source": [ "obj-t2m", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-1::obj-5::obj-36": [ "live.text", "live.text", 0 ],
            "obj-1::obj-5::obj-37": [ "live.text[1]", "live.text", 0 ],
            "obj-1::obj-5::obj-39": [ "live.text[3]", "live.text", 0 ],
            "obj-1::obj-5::obj-41": [ "live.text[4]", "live.text[4]", 0 ],
            "obj-1::obj-5::obj-49": [ "live.button", "live.button", 0 ],
            "obj-1::obj-5::obj-53": [ "live.button[1]", "live.button", 0 ],
            "obj-1::obj-5::obj-91": [ "live.text[5]", "live.text[2]", 0 ],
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