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
        "rect": [ 187.0, 276.0, 1073.0, 527.0 ],
        "gridsize": [ 5.0, 5.0 ],
        "boxes": [
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-17",
                    "linecount": 3,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 708.0, 292.0, 280.0, 49.0 ],
                    "text": "j.return key/image @type generic @repetitions/filter 1 @description \"jitter matrix for the key image\""
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-3",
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
                    "comment": "model info",
                    "id": "obj-2",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 708.0, 436.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-54",
                    "linecount": 3,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 708.0, 364.0, 300.0, 49.0 ],
                    "text": "j.model @tags video @description \"Simple 2-source chromakey : Keying based on chromatic distance\" @amenities none",
                    "varname": "j.model"
                }
            },
            {
                "box": {
                    "comment": "video input 2 (background)",
                    "id": "obj-7",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 631.0, 50.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "comment": "video input 1 (key)",
                    "id": "obj-8",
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
                    "id": "obj-11",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 380.0, 436.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-1007",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 380.0, 392.0, 131.0, 22.0 ],
                    "text": "j.out 1 @tags video"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-1011",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 631.0, 98.0, 104.0, 22.0 ],
                    "text": "j.in 2 @tags video"
                }
            },
            {
                "box": {
                    "id": "obj-m11-1",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 380.0, 142.0, 215.5, 22.0 ],
                    "text": "t l l l l"
                }
            },
            {
                "box": {
                    "id": "obj-m11-2",
                    "maxclass": "newobj",
                    "numinlets": 2,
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
                                    "patching_rect": [ 452.0, 20.0, 42.0, 22.0 ],
                                    "text": "in 2"
                                }
                            },
                            {
                                "box": {
                                    "code": "Param cr(0.);\nParam cg(0.);\nParam cb(0.);\nParam tol(0.);\nParam fade(0.);\nParam minkey(0.);\nParam maxkey(1.);\nParam alphaignore(1.);\nfirst = sample(in1, norm);\nsecond = sample(in2, norm);\ndistance = abs(first.x - cr) + abs(first.y - cg) + abs(first.z - cb) + (1. - alphaignore) * first.w;\nramp = clamp(1. - (distance - tol) / max(fade, 0.000001), 0., 1.);\nkeyed = mix(first, second, clamp(mix(minkey, maxkey, ramp), 0., 1.));\nout1 = vec(keyed.x, keyed.y, keyed.z, 1.);",
                                    "fontface": 0,
                                    "fontname": "<Monospaced>",
                                    "fontsize": 12.0,
                                    "id": "obj-3",
                                    "maxclass": "codebox",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 64.0, 440.0, 150.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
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
                                    "destination": [ "obj-3", 0 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 1 ],
                                    "source": [ "obj-2", 0 ]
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
                    "patching_rect": [ 380.0, 304.0, 110.0, 22.0 ],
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
                    "patching_rect": [ 380.0, 348.0, 150.0, 22.0 ],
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
                        "rect": [ 100.0, 100.0, 425.0, 224.0 ],
                        "gridsize": [ 5.0, 5.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-1005",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 20.0, 20.0, 340.0, 49.0 ],
                                    "text": "j.parameter key/color @repetitions/filter 1 @type array @dataspace color @unit rgb @range 0. 1. @clipmode both @description \"Chroma keying color (RGB in the range 0-1).\"",
                                    "varname": "key/blue[1]"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m11-9",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "float", "float", "float" ],
                                    "patching_rect": [ 20.0, 91.0, 284.0, 22.0 ],
                                    "text": "unpack 0. 0. 0."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m11-10",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 135.0, 120.0, 22.0 ],
                                    "text": "prepend param cr"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m11-11",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 152.0, 135.0, 120.0, 22.0 ],
                                    "text": "prepend param cg"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m11-12",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 285.0, 135.0, 120.0, 22.0 ],
                                    "text": "prepend param cb"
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
                                    "patching_rect": [ 20.0, 179.0, 25.0, 25.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-m11-9", 0 ],
                                    "source": [ "obj-1005", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-pk1-o", 0 ],
                                    "source": [ "obj-m11-10", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-pk1-o", 0 ],
                                    "source": [ "obj-m11-11", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-pk1-o", 0 ],
                                    "source": [ "obj-m11-12", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-m11-10", 0 ],
                                    "source": [ "obj-m11-9", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-m11-11", 0 ],
                                    "source": [ "obj-m11-9", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-m11-12", 0 ],
                                    "source": [ "obj-m11-9", 2 ]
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
                                    "id": "obj-1044",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 20.0, 20.0, 300.0, 49.0 ],
                                    "text": "j.parameter key/min @repetitions/filter 1 @type decimal @range 0. 10. @clipmode low @description \"minkey of the chromakey\"",
                                    "varname": "minkey[1]"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m11-6",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 91.0, 146.0, 22.0 ],
                                    "text": "prepend param minkey"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-1042",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 336.0, 20.0, 300.0, 49.0 ],
                                    "text": "j.parameter key/max @repetitions/filter 1 @type decimal @range 0. 10. @clipmode low @description \"maxkey of the chromakey\"",
                                    "varname": "maxkey[1]"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m11-7",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 336.0, 91.0, 146.0, 22.0 ],
                                    "text": "prepend param maxkey"
                                }
                            },
                            {
                                "box": {
                                    "comment": "key_range: param messages for jit.gl.pix",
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
                                    "destination": [ "obj-m11-7", 0 ],
                                    "source": [ "obj-1042", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-m11-6", 0 ],
                                    "source": [ "obj-1044", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-pk2-o", 0 ],
                                    "source": [ "obj-m11-6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-pk2-o", 0 ],
                                    "source": [ "obj-m11-7", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 109.0, 98.0, 78.0, 22.0 ],
                    "text": "p key_range"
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
                                    "id": "obj-1052",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 20.0, 20.0, 300.0, 49.0 ],
                                    "text": "j.parameter tolerance @repetitions/filter 1 @type decimal @range 0. 1. @clipmode low @description \"Tolerance of the chromakey\"",
                                    "varname": "tolerance"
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
                                    "text": "prepend param tol"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-1046",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 336.0, 20.0, 300.0, 49.0 ],
                                    "text": "j.parameter fade @repetitions/filter 1 @type decimal @range 0. 10. @clipmode low @description \"fade of the chromakey\"",
                                    "varname": "fade[1]"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m11-5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 336.0, 91.0, 133.0, 22.0 ],
                                    "text": "prepend param fade"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-1040",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 652.0, 20.0, 300.0, 49.0 ],
                                    "text": "j.parameter alphaignore @repetitions/filter 1 @type boolean @range 0. 1. @description \"alpha of the chromakey\"",
                                    "varname": "alpha"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m11-8",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 652.0, 91.0, 178.5, 22.0 ],
                                    "text": "prepend param alphaignore"
                                }
                            },
                            {
                                "box": {
                                    "comment": "key_settings: param messages for jit.gl.pix",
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
                                    "destination": [ "obj-m11-8", 0 ],
                                    "source": [ "obj-1040", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-m11-5", 0 ],
                                    "source": [ "obj-1046", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-m11-4", 0 ],
                                    "source": [ "obj-1052", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-pk3-o", 0 ],
                                    "source": [ "obj-m11-4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-pk3-o", 0 ],
                                    "source": [ "obj-m11-5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-pk3-o", 0 ],
                                    "source": [ "obj-m11-8", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 201.0, 98.0, 93.0, 22.0 ],
                    "text": "p key_settings"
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
                    "patching_rect": [ 309.0, 142.0, 71.0, 20.0 ],
                    "text": "Processing"
                }
            },
            {
                "box": {
                    "id": "obj-h4",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 334.0, 392.0, 46.0, 20.0 ],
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
                    "patching_rect": [ 423.6666666666667, 208.0, 71.0, 22.0 ],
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
                    "patching_rect": [ 631.0, 142.0, 60.0, 22.0 ],
                    "text": "t l l"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "source": [ "obj-1007", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-T2", 0 ],
                    "source": [ "obj-1011", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-1", 0 ],
                    "source": [ "obj-3", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-54", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1011", 0 ],
                    "source": [ "obj-7", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-3", 0 ],
                    "source": [ "obj-8", 0 ]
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
                    "destination": [ "obj-17", 0 ],
                    "source": [ "obj-m11-1", 3 ]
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
                    "destination": [ "obj-1007", 0 ],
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