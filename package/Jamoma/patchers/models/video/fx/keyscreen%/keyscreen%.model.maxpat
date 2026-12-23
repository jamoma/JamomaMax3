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
        "rect": [ 399.0, 182.0, 1130.0, 621.0 ],
        "gridsize": [ 5.0, 5.0 ],
        "boxes": [
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-56",
                    "linecount": 2,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 670.0, 421.0, 300.0, 35.5 ],
                    "text": "j.model @tags video @description \"Choke chromakey 3 sources\" @amenities none",
                    "varname": "j.model"
                }
            },
            {
                "box": {
                    "comment": "model info",
                    "id": "obj-64",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 670.0, 493.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-21",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 380.0, 98.0, 104.0, 22.0 ],
                    "text": "j.in 1 @tags video"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-20",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 579.5, 97.0, 104.0, 22.0 ],
                    "text": "j.in 2 @tags video"
                }
            },
            {
                "box": {
                    "comment": "video input 3",
                    "id": "obj-11",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 749.5, 49.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "comment": "video input 2",
                    "id": "obj-13",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 579.5, 49.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "comment": "video input 1",
                    "id": "obj-14",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 380.0, 50.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "comment": "video out: the keyed picture",
                    "id": "obj-17",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 380.0, 525.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-1009",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 380.0, 481.0, 130.0, 22.0 ],
                    "text": "j.out 1 @tags video"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-1010",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 749.5, 97.0, 104.0, 22.0 ],
                    "text": "j.in 3 @tags video"
                }
            },
            {
                "box": {
                    "id": "obj-m11-1",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "" ],
                    "patching_rect": [ 380.0, 199.0, 150.0, 22.0 ],
                    "text": "t l l l"
                }
            },
            {
                "box": {
                    "id": "obj-m11-2",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 2,
                    "outlettype": [ "jit_gl_texture", "" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 2,
                            "revision": 2,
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
                                    "id": "obj-2",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 236.0, 20.0, 42.0, 22.0 ],
                                    "text": "in 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 452.0, 20.0, 42.0, 22.0 ],
                                    "text": "in 3"
                                }
                            },
                            {
                                "box": {
                                    "code": "Param red(0.);\nParam green(0.);\nParam blue(0.);\nParam tol(0.);\nParam mode(0.);\nParam keyin(1.);\nParam maskin(3.);\nParam targetin(2.);\na = sample(in1, norm);\nb = sample(in2, norm);\nc = sample(in3, norm);\ntarget = switch(targetin < 1.5, a, switch(targetin < 2.5, b, c));\nmask = switch(maskin < 1.5, a, switch(maskin < 2.5, b, c));\nbackground = switch(keyin < 1.5, a, switch(keyin < 2.5, b, c));\nhr = abs(target.x - red) <= tol;\nhg = abs(target.y - green) <= tol;\nhb = abs(target.z - blue) <= tol;\nall = hr * hg * hb;\nr = mix(background.x, mask.x, mix(all, hr, mode));\ng = mix(background.y, mask.y, mix(all, hg, mode));\nbl = mix(background.z, mask.z, mix(all, hb, mode));\nout1 = vec(r, g, bl, 1.);",
                                    "fontface": 0,
                                    "fontname": "<Monospaced>",
                                    "fontsize": 12.0,
                                    "id": "obj-4",
                                    "maxclass": "codebox",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 64.0, 440.0, 150.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 236.0, 48.5, 22.0 ],
                                    "text": "out 1"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 1 ],
                                    "source": [ "obj-2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 2 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "source": [ "obj-4", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 380.0, 393.0, 110.0, 22.0 ],
                    "text": "jit.gl.pix @adapt 0"
                }
            },
            {
                "box": {
                    "id": "obj-m11-3",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "jit_gl_texture" ],
                    "patching_rect": [ 380.0, 437.0, 150.0, 22.0 ],
                    "text": "j.video_controls"
                }
            },
            {
                "box": {
                    "id": "obj-pk1",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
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
                        "rect": [ 100.0, 100.0, 972.0, 180.0 ],
                        "gridsize": [ 5.0, 5.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-1021",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 20.0, 20.0, 300.0, 49.0 ],
                                    "text": "j.parameter key/red @repetitions/filter 1 @type decimal @range 0. 1. @clipmode both @description \"red level of the chromakey\"",
                                    "varname": "key/red"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m11-4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 91.0, 126.5, 22.0 ],
                                    "text": "prepend param red"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-1019",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 336.0, 20.0, 300.0, 49.0 ],
                                    "text": "j.parameter key/green @repetitions/filter 1 @type decimal @range 0. 1. @clipmode both @description \"green level of the chromakey\"",
                                    "varname": "key/green"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m11-5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 336.0, 91.0, 139.5, 22.0 ],
                                    "text": "prepend param green"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-1017",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 652.0, 20.0, 300.0, 49.0 ],
                                    "text": "j.parameter key/blue @repetitions/filter 1 @type decimal @range 0. 1. @clipmode both @description \"blue level of the chromakey\"",
                                    "varname": "key/blue"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m11-6",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 652.0, 91.0, 133.0, 22.0 ],
                                    "text": "prepend param blue"
                                }
                            },
                            {
                                "box": {
                                    "comment": "key_color: param messages for jit.gl.pix",
                                    "id": "obj-pk1-o",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 135.0, 25.0, 25.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-m11-6", 0 ],
                                    "source": [ "obj-1017", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-m11-5", 0 ],
                                    "source": [ "obj-1019", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-m11-4", 0 ],
                                    "source": [ "obj-1021", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-pk1-o", 0 ],
                                    "source": [ "obj-m11-4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-pk1-o", 0 ],
                                    "source": [ "obj-m11-5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-pk1-o", 0 ],
                                    "source": [ "obj-m11-6", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 20.0, 98.0, 75.0, 22.0 ],
                    "text": "p key_color"
                }
            },
            {
                "box": {
                    "id": "obj-pk2",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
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
                        "rect": [ 100.0, 100.0, 656.0, 180.0 ],
                        "gridsize": [ 5.0, 5.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-1054",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 20.0, 20.0, 300.0, 49.0 ],
                                    "text": "j.parameter tolerance @repetitions/filter 1 @type decimal @range 0. 1. @clipmode both @description \"Tolerance of the chromakey\"",
                                    "varname": "tolerance"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m11-7",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 91.0, 126.5, 22.0 ],
                                    "text": "prepend param tol"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-1041",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 336.0, 20.0, 300.0, 36.0 ],
                                    "text": "j.parameter mode @repetitions/filter 1 @type boolean @range 0 1 @description \"keying mode\"",
                                    "varname": "mode"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m11-8",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 336.0, 78.0, 133.0, 22.0 ],
                                    "text": "prepend param mode"
                                }
                            },
                            {
                                "box": {
                                    "comment": "key_settings: param messages for jit.gl.pix",
                                    "id": "obj-pk2-o",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 135.0, 25.0, 25.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-m11-8", 0 ],
                                    "source": [ "obj-1041", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-m11-7", 0 ],
                                    "source": [ "obj-1054", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-pk2-o", 0 ],
                                    "source": [ "obj-m11-7", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-pk2-o", 0 ],
                                    "source": [ "obj-m11-8", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 109.0, 98.0, 93.0, 22.0 ],
                    "text": "p key_settings"
                }
            },
            {
                "box": {
                    "id": "obj-pk3",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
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
                        "rect": [ 100.0, 100.0, 972.0, 180.0 ],
                        "gridsize": [ 5.0, 5.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-1047",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 20.0, 20.0, 300.0, 49.0 ],
                                    "text": "j.parameter key @repetitions/filter 1 @type integer @range 1 3 @clipmode both @description \"input used as key\"",
                                    "varname": "key[1]"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m11-9",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 91.0, 139.5, 22.0 ],
                                    "text": "prepend param keyin"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-1043",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 336.0, 20.0, 300.0, 49.0 ],
                                    "text": "j.parameter mask @repetitions/filter 1 @type integer @range 1 3 @clipmode both @description \"input used as mask\"",
                                    "varname": "mask[1]"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m11-10",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 336.0, 91.0, 146.0, 22.0 ],
                                    "text": "prepend param maskin"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-1045",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 652.0, 20.0, 300.0, 49.0 ],
                                    "text": "j.parameter target @repetitions/filter 1 @type integer @range 1 3 @clipmode both @description \"input used as target\"",
                                    "varname": "target[1]"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m11-11",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 652.0, 91.0, 159.0, 22.0 ],
                                    "text": "prepend param targetin"
                                }
                            },
                            {
                                "box": {
                                    "comment": "input_roles: param messages for jit.gl.pix",
                                    "id": "obj-pk3-o",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 135.0, 25.0, 25.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-m11-10", 0 ],
                                    "source": [ "obj-1043", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-m11-11", 0 ],
                                    "source": [ "obj-1045", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-m11-9", 0 ],
                                    "source": [ "obj-1047", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-pk3-o", 0 ],
                                    "source": [ "obj-m11-10", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-pk3-o", 0 ],
                                    "source": [ "obj-m11-11", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-pk3-o", 0 ],
                                    "source": [ "obj-m11-9", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 216.0, 98.0, 83.0, 22.0 ],
                    "text": "p input_roles"
                }
            },
            {
                "box": {
                    "id": "obj-h1",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 380.0, 20.0, 43.0, 20.0 ],
                    "text": "Inputs"
                }
            },
            {
                "box": {
                    "id": "obj-h2",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 68.0, 73.0, 20.0 ],
                    "text": "Parameters"
                }
            },
            {
                "box": {
                    "id": "obj-h3",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 309.0, 199.0, 71.0, 20.0 ],
                    "text": "Processing"
                }
            },
            {
                "box": {
                    "id": "obj-h4",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 334.0, 481.0, 46.0, 20.0 ],
                    "text": "Output"
                }
            },
            {
                "box": {
                    "id": "obj-S",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 550.0, 341.0, 78.0, 22.0 ],
                    "text": "j.video_size"
                }
            },
            {
                "box": {
                    "id": "obj-T2",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 579.5, 141.0, 60.0, 22.0 ],
                    "text": "t l l"
                }
            },
            {
                "box": {
                    "id": "obj-T3",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 749.5, 141.0, 60.0, 22.0 ],
                    "text": "t l l"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-17", 0 ],
                    "source": [ "obj-1009", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-T3", 0 ],
                    "source": [ "obj-1010", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1010", 0 ],
                    "source": [ "obj-11", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-20", 0 ],
                    "source": [ "obj-13", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-21", 0 ],
                    "source": [ "obj-14", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-T2", 0 ],
                    "source": [ "obj-20", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-1", 0 ],
                    "source": [ "obj-21", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-64", 0 ],
                    "source": [ "obj-56", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-2", 0 ],
                    "source": [ "obj-S", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-S", 1 ],
                    "source": [ "obj-T2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-2", 1 ],
                    "source": [ "obj-T2", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-S", 2 ],
                    "source": [ "obj-T3", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-2", 2 ],
                    "source": [ "obj-T3", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-S", 0 ],
                    "source": [ "obj-m11-1", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-2", 0 ],
                    "source": [ "obj-m11-1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-3", 1 ],
                    "source": [ "obj-m11-1", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-3", 0 ],
                    "source": [ "obj-m11-2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1009", 0 ],
                    "source": [ "obj-m11-3", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-2", 0 ],
                    "source": [ "obj-pk1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-2", 0 ],
                    "source": [ "obj-pk2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-2", 0 ],
                    "source": [ "obj-pk3", 0 ]
                }
            }
        ],
        "autosave": 0
    }
}