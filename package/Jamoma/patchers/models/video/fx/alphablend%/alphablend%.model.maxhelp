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
        "rect": [ 100.0, 100.0, 760.0, 807.0 ],
        "boxes": [
            {
                "box": {
                    "border": 0,
                    "filename": "helpdetails.js",
                    "id": "obj-header",
                    "ignoreclick": 1,
                    "jsarguments": [ "alphablend%.model" ],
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
                    "id": "obj-g",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "jit_gl_texture", "" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 2,
                            "revision": 3,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "jit.gen",
                        "rect": [ 0.0, 0.0, 514.0, 278.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 20.0, 42.0, 22.0 ],
                                    "text": "in 1"
                                }
                            },
                            {
                                "box": {
                                    "code": "first = sample(in1, norm);\nd = length((norm - vec(0.5, 0.5)) * vec(1.333, 1.));\nalpha = 1. - smoothstep(0.2, 0.55, d);\nout1 = vec(first.x, first.y, first.z, alpha);",
                                    "fontface": 0,
                                    "fontname": "<Monospaced>",
                                    "fontsize": 12.0,
                                    "id": "obj-3",
                                    "maxclass": "codebox",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 64.0, 440.0, 80.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 166.0, 48.5, 22.0 ],
                                    "text": "out 1"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 25.0, 377.0, 104.0, 22.0 ],
                    "text": "jit.gl.pix @adapt 0"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-gc",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 136.6, 378.0, 195.0, 20.0 ],
                    "text": "gives the picture a soft round alpha"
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
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "args": [ "alphablendhelp" ],
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-7",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "alphablend%.module.maxpat",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 25.0, 451.0, 150.0, 70.0 ],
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
                    "patching_rect": [ 25.0, 543.0, 131.0, 22.0 ],
                    "text": "texture2matrix%.model"
                }
            },
            {
                "box": {
                    "id": "obj-9",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 164.0, 544.0, 330.0, 20.0 ],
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
                    "patching_rect": [ 25.0, 591.0, 240.0, 180.0 ],
                    "pwinoutlettype": 0,
                    "stereo": 0,
                    "sync": 1
                }
            },
            {
                "box": {
                    "args": [ "track1" ],
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-s2",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "movie%.module.maxpat",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 367.0, 215.0, 300.0, 140.0 ],
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "id": "obj-l0",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 39.0, 425.0, 32.0, 20.0 ],
                    "text": "first"
                }
            },
            {
                "box": {
                    "id": "obj-l1",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 177.0, 425.0, 50.0, 20.0 ],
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
                                    "text": "j.initialized /track1"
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
                                    "text": "track1"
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
                                    "text": "j.send /track1/preset:recall"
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
                                    "text": "j.initialized /alphablendhelp"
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
                                    "text": "normal"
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
                                    "text": "j.send /alphablendhelp/preset:recall"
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
                                    "destination": [ "obj-m1", 0 ],
                                    "source": [ "obj-i1", 0 ]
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
                                    "destination": [ "obj-n1", 0 ],
                                    "source": [ "obj-m1", 0 ]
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
                    "patching_rect": [ 25.0, 167.0, 81.0, 22.0 ],
                    "text": "p Initialisation"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-8", 0 ],
                    "source": [ "obj-7", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-10", 0 ],
                    "source": [ "obj-8", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "source": [ "obj-g", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-g", 0 ],
                    "source": [ "obj-s0", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 1 ],
                    "midpoints": [ 376.5, 419.234375, 165.5, 419.234375 ],
                    "source": [ "obj-s2", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-s0::obj-5::obj-36": [ "live.text[9]", "live.text", 0 ],
            "obj-s0::obj-5::obj-37": [ "live.text[10]", "live.text", 0 ],
            "obj-s0::obj-5::obj-39": [ "live.text[7]", "live.text", 0 ],
            "obj-s0::obj-5::obj-41": [ "live.text[8]", "live.text[4]", 0 ],
            "obj-s0::obj-5::obj-49": [ "live.button[3]", "live.button", 0 ],
            "obj-s0::obj-5::obj-53": [ "live.button[2]", "live.button", 0 ],
            "obj-s0::obj-5::obj-91": [ "live.text[6]", "live.text[2]", 0 ],
            "obj-s2::obj-5::obj-36": [ "live.text", "live.text", 0 ],
            "obj-s2::obj-5::obj-37": [ "live.text[1]", "live.text", 0 ],
            "obj-s2::obj-5::obj-39": [ "live.text[3]", "live.text", 0 ],
            "obj-s2::obj-5::obj-41": [ "live.text[4]", "live.text[4]", 0 ],
            "obj-s2::obj-5::obj-49": [ "live.button", "live.button", 0 ],
            "obj-s2::obj-5::obj-53": [ "live.button[1]", "live.button", 0 ],
            "obj-s2::obj-5::obj-91": [ "live.text[5]", "live.text[2]", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "parameter_overrides": {
                "obj-s0::obj-5::obj-36": {
                    "parameter_longname": "live.text[9]"
                },
                "obj-s0::obj-5::obj-37": {
                    "parameter_longname": "live.text[10]"
                },
                "obj-s0::obj-5::obj-39": {
                    "parameter_longname": "live.text[7]"
                },
                "obj-s0::obj-5::obj-41": {
                    "parameter_longname": "live.text[8]"
                },
                "obj-s0::obj-5::obj-49": {
                    "parameter_longname": "live.button[3]"
                },
                "obj-s0::obj-5::obj-53": {
                    "parameter_longname": "live.button[2]"
                },
                "obj-s0::obj-5::obj-91": {
                    "parameter_longname": "live.text[6]"
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0
    }
}