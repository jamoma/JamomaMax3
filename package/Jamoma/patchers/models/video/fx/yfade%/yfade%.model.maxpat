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
        "rect": [ 258.0, 173.0, 777.0, 726.0 ],
        "gridsize": [ 5.0, 5.0 ],
        "boxes": [
            {
                "box": {
                    "comment": "",
                    "id": "obj-15",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 536.0, 662.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-12",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 82.0, 614.0, 111.0, 22.0 ],
                    "text": "j.out 1 @tags video"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-20",
                    "linecount": 3,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 536.0, 543.0, 187.0, 49.0 ],
                    "text": "j.model @description \"crossfade a source to two outputs\" @amenities none",
                    "varname": "j.model"
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-2",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 277.0, 662.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-6",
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
                    "comment": "",
                    "id": "obj-9",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 82.0, 662.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-1002",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 277.0, 614.0, 111.0, 22.0 ],
                    "text": "j.out 2 @tags video"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-1010",
                    "linecount": 8,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 82.0, 291.0, 130.0, 116.0 ],
                    "text": "j.parameter yfade @type decimal @ramp/drive max @repetitions/filter 1 @range 0. 1. @clipmode both @description \"Crossfade switch\"",
                    "varname": "yfade"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-1003",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 20.0, 68.0, 104.0, 22.0 ],
                    "text": "j.in 1 @tags video"
                }
            },
            {
                "box": {
                    "id": "obj-m11-1",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 20.0, 108.0, 420.0, 22.0 ],
                    "text": "t l l l l"
                }
            },
            {
                "box": {
                    "id": "obj-m11-2",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "patching_rect": [ 20.0, 166.0, 81.0, 22.0 ],
                    "text": "j.fx_ready"
                }
            },
            {
                "box": {
                    "id": "obj-m11-3",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "patching_rect": [ 471.0, 176.0, 81.0, 22.0 ],
                    "text": "j.fx_ready"
                }
            },
            {
                "box": {
                    "id": "obj-m11-4",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "jit_gl_texture", "" ],
                    "patching_rect": [ 82.0, 526.0, 69.0, 22.0 ],
                    "text": "jit.fx.brcosa"
                }
            },
            {
                "box": {
                    "id": "obj-m11-5",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "jit_gl_texture", "" ],
                    "patching_rect": [ 277.0, 526.0, 69.0, 22.0 ],
                    "text": "jit.fx.brcosa"
                }
            },
            {
                "box": {
                    "id": "obj-m11-6",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "jit_gl_texture" ],
                    "patching_rect": [ 82.0, 570.0, 142.0, 22.0 ],
                    "text": "j.video_controls"
                }
            },
            {
                "box": {
                    "id": "obj-m11-7",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "jit_gl_texture" ],
                    "patching_rect": [ 277.0, 570.0, 163.0, 22.0 ],
                    "text": "j.video_controls"
                }
            },
            {
                "box": {
                    "id": "obj-m11-8",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "patching_rect": [ 82.0, 210.0, 35.5, 22.0 ],
                    "text": "t b"
                }
            },
            {
                "box": {
                    "id": "obj-m11-9",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "patching_rect": [ 533.0, 220.0, 35.5, 22.0 ],
                    "text": "t b"
                }
            },
            {
                "box": {
                    "id": "obj-m11-10",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 82.0, 438.0, 48.5, 22.0 ],
                    "text": "!- 1."
                }
            },
            {
                "box": {
                    "id": "obj-m11-11",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 82.0, 482.0, 111.0, 22.0 ],
                    "text": "prepend brightness"
                }
            },
            {
                "box": {
                    "id": "obj-m11-12",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 277.0, 482.0, 111.0, 22.0 ],
                    "text": "prepend brightness"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-1002", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-1", 0 ],
                    "source": [ "obj-1003", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-10", 0 ],
                    "order": 1,
                    "source": [ "obj-1010", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-12", 0 ],
                    "order": 0,
                    "source": [ "obj-1010", 0 ]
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
                    "destination": [ "obj-15", 0 ],
                    "source": [ "obj-20", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1003", 0 ],
                    "source": [ "obj-6", 0 ]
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
                    "destination": [ "obj-m11-3", 0 ],
                    "source": [ "obj-m11-1", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-6", 1 ],
                    "source": [ "obj-m11-1", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-7", 1 ],
                    "source": [ "obj-m11-1", 3 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-11", 0 ],
                    "source": [ "obj-m11-10", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-4", 0 ],
                    "source": [ "obj-m11-11", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-5", 0 ],
                    "source": [ "obj-m11-12", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-4", 0 ],
                    "midpoints": [ 29.5, 519.03515625, 91.5, 519.03515625 ],
                    "source": [ "obj-m11-2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-8", 0 ],
                    "source": [ "obj-m11-2", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-5", 0 ],
                    "midpoints": [ 480.5, 514.28125, 286.5, 514.28125 ],
                    "source": [ "obj-m11-3", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-9", 0 ],
                    "source": [ "obj-m11-3", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-6", 0 ],
                    "source": [ "obj-m11-4", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-m11-7", 0 ],
                    "source": [ "obj-m11-5", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-12", 0 ],
                    "source": [ "obj-m11-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1002", 0 ],
                    "source": [ "obj-m11-7", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1010", 0 ],
                    "source": [ "obj-m11-8", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1010", 0 ],
                    "source": [ "obj-m11-9", 0 ]
                }
            }
        ],
        "autosave": 0
    }
}