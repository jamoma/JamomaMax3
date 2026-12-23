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
        "rect": [ 241.0, 381.0, 722.0, 443.0 ],
        "gridsize": [ 5.0, 5.0 ],
        "boxes": [
            {
                "box": {
                    "comment": "",
                    "id": "obj-17",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 402.0, 20.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-16",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 20.0, 64.0, 104.0, 22.0 ],
                    "text": "j.in 1 @tags video"
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-15",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 20.0, 20.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-12",
                    "linecount": 2,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 402.0, 340.0, 300.0, 35.5 ],
                    "text": "j.model @description \"Crossfade between two video sources.\" @amenities none",
                    "varname": "xfade[2]"
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-11",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 398.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-9",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 402.0, 398.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-1001",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 20.0, 340.0, 131.0, 22.0 ],
                    "text": "j.out 1 @tags video"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-1006",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 402.0, 64.0, 104.0, 22.0 ],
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
                    "patching_rect": [ 20.0, 108.0, 190.0, 22.0 ],
                    "text": "t l l l"
                }
            },
            {
                "box": {
                    "id": "obj-m11-2",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "patching_rect": [ 20.0, 152.0, 81.0, 22.0 ],
                    "text": "j.fx_ready"
                }
            },
            {
                "box": {
                    "id": "obj-m11-3",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "jit_gl_texture", "" ],
                    "patching_rect": [ 20.0, 252.0, 138.0, 22.0 ],
                    "text": "jit.fx.tr.xfade @adapt 0"
                }
            },
            {
                "box": {
                    "id": "obj-m11-4",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "jit_gl_texture" ],
                    "patching_rect": [ 20.0, 296.0, 190.0, 22.0 ],
                    "text": "j.video_controls"
                }
            },
            {
                "box": {
                    "id": "obj-P1",
                    "maxclass": "newobj",
                    "numinlets": 1,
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
                        "rect": [ 100.0, 100.0, 360.0, 289.0 ],
                        "gridsize": [ 5.0, 5.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "comment": "bang: output the current value",
                                    "id": "obj-pi",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 20.0, 20.0, 25.0, 25.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m11-6",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 20.0, 64.0, 35.5, 22.0 ],
                                    "text": "t b"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-1012",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 20.0, 108.0, 300.0, 49.0 ],
                                    "text": "j.parameter xfade @type decimal @ramp/drive max @repetitions/filter 1 @range 0. 1. @clipmode both @description \"Crossfade value\"",
                                    "varname": "xfade[1]"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-m11-5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 180.0, 100.5, 22.0 ],
                                    "text": "prepend xfade"
                                }
                            },
                            {
                                "box": {
                                    "comment": "xfade as a message",
                                    "id": "obj-po",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 224.0, 25.0, 25.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-m11-5", 0 ],
                                    "source": [ "obj-1012", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-po", 0 ],
                                    "source": [ "obj-m11-5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1012", 0 ],
                                    "source": [ "obj-m11-6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-m11-6", 0 ],
                                    "source": [ "obj-pi", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 82.0, 196.0, 84.0, 22.0 ],
                    "text": "p parameter"
                }
            },
            {
                "box": {
                    "id": "obj-t2",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 402.0, 108.0, 40.0, 22.0 ],
                    "text": "t l l"
                }
            },
            {
                "box": {
                    "id": "obj-P2",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 321.0, 152.0, 78.0, 22.0 ],
                    "text": "j.video_size"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "source": [ "obj-1001", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-t2", 0 ],
                    "source": [ "obj-1006", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "source": [ "obj-12", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-16", 0 ],
                    "source": [ "obj-15", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-1", 0 ],
                    "source": [ "obj-16", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1006", 0 ],
                    "source": [ "obj-17", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-3", 0 ],
                    "source": [ "obj-P1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-3", 0 ],
                    "midpoints": [ 330.5, 225.0, 29.5, 225.0 ],
                    "source": [ "obj-P2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-P2", 0 ],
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
                    "destination": [ "obj-m11-4", 1 ],
                    "source": [ "obj-m11-1", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-P1", 0 ],
                    "source": [ "obj-m11-2", 1 ]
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
                    "destination": [ "obj-m11-4", 0 ],
                    "source": [ "obj-m11-3", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1001", 0 ],
                    "source": [ "obj-m11-4", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-P2", 1 ],
                    "source": [ "obj-t2", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-3", 1 ],
                    "midpoints": [ 411.5, 235.0, 148.5, 235.0 ],
                    "source": [ "obj-t2", 0 ]
                }
            }
        ],
        "autosave": 0
    }
}