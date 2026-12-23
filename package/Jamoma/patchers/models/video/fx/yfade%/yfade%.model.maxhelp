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
        "rect": [ 100.0, 100.0, 757.0, 715.0 ],
        "boxes": [
            {
                "box": {
                    "border": 0,
                    "filename": "helpdetails.js",
                    "id": "obj-header",
                    "ignoreclick": 1,
                    "jsarguments": [ "yfade%.model" ],
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 10.0, 10.0, 700.0, 122.0 ]
                }
            },
            {
                "box": {
                    "args": [ "blading" ],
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
                    "patching_rect": [ 25.0, 167.0, 300.0, 140.0 ],
                    "viewvisibility": 1,
                    "varname": "blading"
                }
            },
            {
                "box": {
                    "args": [ "yfadehelp" ],
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-7",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "yfade%.module.maxpat",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "", "", "" ],
                    "patching_rect": [ 25.0, 343.0, 150.0, 70.0 ],
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "id": "obj-8",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 25.0, 461.0, 131.0, 22.0 ],
                    "text": "texture2matrix%.model"
                }
            },
            {
                "box": {
                    "id": "obj-9",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 429.0, 462.0, 300.0, 20.0 ],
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
                    "patching_rect": [ 25.0, 509.0, 240.0, 180.0 ],
                    "pwinoutlettype": 0,
                    "stereo": 0,
                    "sync": 1
                }
            },
            {
                "box": {
                    "id": "obj-21",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 288.0, 461.0, 131.0, 22.0 ],
                    "text": "texture2matrix%.model"
                }
            },
            {
                "box": {
                    "depthbuffer": 1,
                    "doublebuffer": 1,
                    "fsaa": 0,
                    "id": "obj-22",
                    "maxclass": "jit.pwindow",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "jit_matrix", "" ],
                    "patching_rect": [ 288.0, 509.0, 240.0, 180.0 ],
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
                    "patching_rect": [ 39.0, 317.0, 37.0, 20.0 ],
                    "text": "input"
                }
            },
            {
                "box": {
                    "id": "obj-l1",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 39.0, 425.0, 75.0, 20.0 ],
                    "text": "first output"
                }
            },
            {
                "box": {
                    "id": "obj-l2",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 302.0, 425.0, 90.0, 20.0 ],
                    "text": "second output"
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
                        "rect": [ 100.0, 100.0, 720.0, 140.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-i0",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 20.0, 180.0, 22.0 ],
                                    "text": "j.initialized /blading"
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
                                    "text": "blading"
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
                                    "text": "j.send /blading/preset:recall"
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
                                    "text": "j.initialized /yfadehelp"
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
                                    "text": "quarter"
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
                                    "text": "j.send /yfadehelp/preset:recall"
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
                            }
                        ]
                    },
                    "patching_rect": [ 25.0, 140.0, 81.0, 22.0 ],
                    "text": "p Initialisation"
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
                    "source": [ "obj-7", 0 ],
                    "destination": [ "obj-8", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "obj-7", 1 ],
                    "destination": [ "obj-21", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "obj-8", 0 ],
                    "destination": [ "obj-10", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "obj-21", 0 ],
                    "destination": [ "obj-22", 0 ]
                }
            }
        ],
        "autosave": 0
    }
}