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
        "rect": [ 78.0, 300.0, 790.0, 487.0 ],
        "gridsize": [ 5.0, 5.0 ],
        "boxes": [
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-1",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 104.0, 98.0, 104.0, 22.0 ],
                    "text": "j.in 1 @tags video"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-37",
                    "linecount": 4,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 427.0, 364.0, 300.0, 62.5 ],
                    "text": "j.model @tags video @description \"Blends two video sources, weighted by the alpha channel of the first. alpha/mode inverse swaps the weights.\" @amenities none",
                    "varname": "j.model"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-10",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 427.0, 164.0, 109.0, 22.0 ],
                    "text": "zl compare inverse"
                }
            },
            {
                "box": {
                    "comment": "second video: blended under the first",
                    "id": "obj-8",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 307.0, 50.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "comment": "video out: the blended picture",
                    "id": "obj-7",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 104.0, 436.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "comment": "model info",
                    "id": "obj-6",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 427.0, 436.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "comment": "first video: its alpha channel sets the blend weights",
                    "id": "obj-5",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 104.0, 50.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-1005",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 104.0, 392.0, 131.0, 22.0 ],
                    "text": "j.out 1 @tags video"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-1086",
                    "linecount": 3,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 427.0, 98.0, 300.0, 49.0 ],
                    "text": "j.parameter alpha/mode @repetitions/filter 0 @type string @description \"crossfade mode: 0 = crossfade right to left, 1 = crossfade left to right.\"",
                    "varname": "module_in[1]"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-1024",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 307.0, 98.0, 104.0, 22.0 ],
                    "text": "j.in 2 @tags video"
                }
            },
            {
                "box": {
                    "id": "obj-m11-1",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "" ],
                    "patching_rect": [ 104.0, 142.0, 182.0, 22.0 ],
                    "text": "t l l l"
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
                                    "patching_rect": [ 441.0, 20.0, 42.0, 22.0 ],
                                    "text": "in 2"
                                }
                            },
                            {
                                "box": {
                                    "code": "Param inverse(0.);\nfirst = sample(in1, norm);\nsecond = sample(in2, norm);\namount = mix(1. - first.w, first.w, inverse);\nblended = mix(first, second, amount);\nout1 = vec(blended.x, blended.y, blended.z, 1.);",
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
                    "patching_rect": [ 104.0, 304.0, 110.0, 22.0 ],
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
                    "patching_rect": [ 104.0, 348.0, 182.0, 22.0 ],
                    "text": "j.video_controls"
                }
            },
            {
                "box": {
                    "id": "obj-m11-4",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 427.0, 202.0, 152.5, 22.0 ],
                    "text": "prepend param inverse"
                }
            },
            {
                "box": {
                    "id": "obj-h1",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 104.0, 20.0, 43.0, 20.0 ],
                    "text": "Inputs"
                }
            },
            {
                "box": {
                    "id": "obj-h2",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 427.0, 68.0, 67.0, 20.0 ],
                    "text": "Parameter"
                }
            },
            {
                "box": {
                    "id": "obj-h3",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 142.0, 71.0, 20.0 ],
                    "text": "Processing"
                }
            },
            {
                "box": {
                    "id": "obj-h4",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 392.0, 46.0, 20.0 ],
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
                    "patching_rect": [ 185.5, 198.0, 78.0, 22.0 ],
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
                    "patching_rect": [ 307.0, 142.0, 60.0, 22.0 ],
                    "text": "t l l"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-m11-1", 0 ],
                    "source": [ "obj-1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-4", 0 ],
                    "source": [ "obj-10", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "source": [ "obj-1005", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-T2", 0 ],
                    "source": [ "obj-1024", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-10", 0 ],
                    "source": [ "obj-1086", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "source": [ "obj-37", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-5", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1024", 0 ],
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
                    "source": [ "obj-T2", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-2", 1 ],
                    "source": [ "obj-T2", 0 ]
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
                    "destination": [ "obj-1005", 0 ],
                    "source": [ "obj-m11-3", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-2", 0 ],
                    "source": [ "obj-m11-4", 0 ]
                }
            }
        ],
        "autosave": 0
    }
}