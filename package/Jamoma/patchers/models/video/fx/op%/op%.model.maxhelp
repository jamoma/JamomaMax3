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
        "rect": [ 100.0, 100.0, 760.0, 747.0 ],
        "boxes": [
            {
                "box": {
                    "border": 0,
                    "filename": "helpdetails.js",
                    "id": "obj-header",
                    "ignoreclick": 1,
                    "jsarguments": [ "op%.model" ],
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 10.0, 10.0, 700.0, 105.0 ]
                }
            },
            {
                "box": {
                    "args": [ "sunflower" ],
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-s0",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "movie%.module.maxpat",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 25.0, 215.0, 300.0, 140.0 ],
                    "viewvisibility": 1,
                    "varname": "sunflower"
                }
            },
            {
                "box": {
                    "args": [ "crashtest" ],
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-s1",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "movie%.module.maxpat",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 367.0, 215.0, 300.0, 140.0 ],
                    "viewvisibility": 1,
                    "varname": "crashtest"
                }
            },
            {
                "box": {
                    "args": [ "ophelp" ],
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-7",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "op%.module.maxpat",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 25.0, 391.0, 150.0, 70.0 ],
                    "viewvisibility": 1,
                    "varname": "ophelp"
                }
            },
            {
                "box": {
                    "id": "obj-8",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 25.0, 483.0, 131.0, 22.0 ],
                    "text": "texture2matrix%.model"
                }
            },
            {
                "box": {
                    "id": "obj-9",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 164.0, 484.0, 330.0, 20.0 ],
                    "text": "reads the texture back, so that it can be shown here"
                }
            },
            {
                "box": {
                    "depthbuffer": 1,
                    "doublebuffer": 1,
                    "fsaa": 0,
                    "id": "obj-10",
                    "maxclass": "jit.pwindow",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "jit_matrix", "" ],
                    "patching_rect": [ 25.0, 531.0, 240.0, 180.0 ],
                    "pwinoutlettype": 0,
                    "stereo": 0,
                    "sync": 1
                }
            },
            {
                "box": {
                    "id": "obj-l0",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 39.0, 365.0, 32.0, 20.0 ],
                    "text": "first"
                }
            },
            {
                "box": {
                    "id": "obj-l1",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 390.0, 365.0, 50.0, 20.0 ],
                    "text": "second"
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
                        "rect": [ 100.0, 100.0, 730.0, 140.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-i0",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 20.0, 180.0, 22.0 ],
                                    "text": "j.initialized /sunflower"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m0",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 50.0, 90.0, 22.0 ],
                                    "text": "sunflower"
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
                                    "text": "j.send /sunflower/preset:recall"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-i1",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 250.0, 20.0, 180.0, 22.0 ],
                                    "text": "j.initialized /crashtest"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m1",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 250.0, 50.0, 90.0, 22.0 ],
                                    "text": "crashtest"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-n1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 250.0, 80.0, 210.0, 22.0 ],
                                    "text": "j.send /crashtest/preset:recall"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-i2",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 480.0, 20.0, 180.0, 22.0 ],
                                    "text": "j.initialized /ophelp"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m2",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 480.0, 50.0, 90.0, 22.0 ],
                                    "text": "difference"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-n2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 480.0, 80.0, 210.0, 22.0 ],
                                    "text": "j.send /ophelp/preset:recall"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "source": [ "obj-i0", 0 ],
                                    "destination": [ "obj-m0", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-m0", 0 ],
                                    "destination": [ "obj-n0", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-i1", 0 ],
                                    "destination": [ "obj-m1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-m1", 0 ],
                                    "destination": [ "obj-n1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-i2", 0 ],
                                    "destination": [ "obj-m2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-m2", 0 ],
                                    "destination": [ "obj-n2", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 25.0, 167.0, 81.0, 22.0 ],
                    "text": "p Initialisation"
                }
            },
            {
                "box": {
                    "id": "obj-note",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "patching_rect": [ 190.0, 419.0, 460.0, 20.0 ],
                    "text": "opValue is the second operand until a picture comes in at the second inlet"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "source": [ "obj-s0", 0 ],
                    "destination": [ "obj-7", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "obj-s1", 0 ],
                    "destination": [ "obj-7", 1 ]
                }
            },
            {
                "patchline": {
                    "source": [ "obj-7", 0 ],
                    "destination": [ "obj-8", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "obj-8", 0 ],
                    "destination": [ "obj-10", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-s1::obj-5::obj-36": [ "live.text", "live.text", 0 ],
            "obj-s1::obj-5::obj-37": [ "live.text[1]", "live.text", 0 ],
            "obj-s1::obj-5::obj-39": [ "live.text[3]", "live.text", 0 ],
            "obj-s1::obj-5::obj-41": [ "live.text[4]", "live.text[4]", 0 ],
            "obj-s1::obj-5::obj-49": [ "live.button", "live.button", 0 ],
            "obj-s1::obj-5::obj-53": [ "live.button[1]", "live.button", 0 ],
            "obj-s1::obj-5::obj-89": [ "live.text[2]", "live.text[2]", 0 ],
            "obj-s1::obj-5::obj-91": [ "live.text[5]", "live.text[2]", 0 ],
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