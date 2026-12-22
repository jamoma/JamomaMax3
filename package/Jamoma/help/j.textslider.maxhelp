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
        "rect": [ 134.0, 168.0, 760.0, 756.0 ],
        "gridsize": [ 5.0, 5.0 ],
        "showrootpatcherontab": 0,
        "showontab": 0,
        "boxes": [
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-basic",
                    "maxclass": "newobj",
                    "numinlets": 0,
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
                        "rect": [ 134.0, 194.0, 760.0, 730.0 ],
                        "default_fontsize": 12.0,
                        "gridsize": [ 5.0, 5.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "border": 0,
                                    "filename": "helpdetails.js",
                                    "id": "obj-2",
                                    "ignoreclick": 1,
                                    "jsarguments": [ "j.textslider", 75 ],
                                    "maxclass": "jsui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 10.0, 10.0, 742.0, 161.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-301",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 25, 200, 546.0, 22.0 ],
                                    "text": "Send a number to move the slider. It sends the number on. The message set moves it without output.",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-302",
                                    "maxclass": "button",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 226, 22.0, 22.0 ],
                                    "parameter_enable": 0,
                                    "outlettype": [ "bang" ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-303",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "patching_rect": [ 75, 226, 50.0, 22.0 ],
                                    "parameter_enable": 0,
                                    "outlettype": [ "", "bang" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-304",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "patching_rect": [ 140, 226, 50.0, 22.0 ],
                                    "parameter_enable": 0,
                                    "outlettype": [ "", "bang" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-305",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "patching_rect": [ 220, 226, 50.0, 22.0 ],
                                    "parameter_enable": 0,
                                    "outlettype": [ "", "bang" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-306",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "patching_rect": [ 220, 262, 41.0, 22.0 ],
                                    "text": "set $1",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-307",
                                    "maxclass": "j.textslider",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 340, 200.0, 22.0 ],
                                    "text": "textslider",
                                    "outlettype": [ "" ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-308",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "patching_rect": [ 25, 392, 50.0, 22.0 ],
                                    "parameter_enable": 0,
                                    "outlettype": [ "", "bang" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-309",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 83, 392, 147.0, 22.0 ],
                                    "text": "The value that comes out.",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-310",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 25, 450, 406.0, 22.0 ],
                                    "text": "Click to put a symbol in front of every value that comes out, or to remove it.",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-311",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 476, 133.0, 22.0 ],
                                    "text": "text Gain, prepend gain",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-312",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "patching_rect": [ 200, 476, 139.0, 22.0 ],
                                    "text": "text Level, prepend level",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-313",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "patching_rect": [ 385, 476, 66.0, 22.0 ],
                                    "text": "noprepend",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-314",
                                    "maxclass": "j.textslider",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 554, 200.0, 22.0 ],
                                    "text": "Gain",
                                    "range": [ 0.0, 10.0 ],
                                    "prepend": "gain",
                                    "outlettype": [ "" ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-315",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 606, 72.0, 22.0 ],
                                    "text": "prepend set",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-316",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 642, 85.0, 22.0 ],
                                    "text": "gain 2.373737",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "source": [ "obj-305", 0 ],
                                    "destination": [ "obj-306", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-302", 0 ],
                                    "destination": [ "obj-307", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-303", 0 ],
                                    "destination": [ "obj-307", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-304", 0 ],
                                    "destination": [ "obj-307", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-306", 0 ],
                                    "destination": [ "obj-307", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-307", 0 ],
                                    "destination": [ "obj-308", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-311", 0 ],
                                    "destination": [ "obj-314", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-312", 0 ],
                                    "destination": [ "obj-314", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-313", 0 ],
                                    "destination": [ "obj-314", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-314", 0 ],
                                    "destination": [ "obj-315", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-315", 0 ],
                                    "destination": [ "obj-316", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 50.0, 100.0, 47.0, 22.0 ],
                    "saved_object_attributes": {
                        "fontsize": 12.0
                    },
                    "text": "p basic"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-range",
                    "maxclass": "newobj",
                    "numinlets": 0,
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
                        "rect": [ 134.0, 194.0, 760.0, 730.0 ],
                        "default_fontsize": 12.0,
                        "gridsize": [ 5.0, 5.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "border": 0,
                                    "filename": "helpname.js",
                                    "id": "obj-16",
                                    "ignoreclick": 1,
                                    "jsarguments": [ "j.textslider" ],
                                    "maxclass": "jsui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 10.0, 10.0, 224.5279998779297, 57.599853515625 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-301",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 25, 90, 270.0, 22.0 ],
                                    "text": "Set the lowest and the highest value of the slider.",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-302",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "patching_rect": [ 83.5, 116, 44.0, 22.0 ],
                                    "parameter_enable": 0,
                                    "outlettype": [ "", "bang" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-303",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "patching_rect": [ 142, 116, 44.0, 22.0 ],
                                    "parameter_enable": 0,
                                    "outlettype": [ "", "bang" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-304",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 154, 136.0, 22.0 ],
                                    "text": "pak range 0. 127.",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-305",
                                    "maxclass": "j.textslider",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 204, 200.0, 22.0 ],
                                    "text": "textslider",
                                    "range": [ 0.0, 127.0 ],
                                    "outlettype": [ "" ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-306",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 25, 260, 453.0, 22.0 ],
                                    "text": "Turn on fromzero for a range around zero. The bar then runs from zero to the value.",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-307",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 286, 89.0, 22.0 ],
                                    "text": "loadmess set 1",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-308",
                                    "maxclass": "toggle",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 320, 22.0, 22.0 ],
                                    "parameter_enable": 0,
                                    "outlettype": [ "int" ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-309",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 354, 73.0, 22.0 ],
                                    "text": "fromzero $1",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-310",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 140, 354, 103.0, 22.0 ],
                                    "text": "loadmess set -0.5",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-311",
                                    "maxclass": "j.textslider",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 428, 200.0, 22.0 ],
                                    "text": "balance",
                                    "range": [ -1.0, 1.0 ],
                                    "fromzero": 1,
                                    "outlettype": [ "" ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-312",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 233, 428, 149.0, 22.0 ],
                                    "text": "Drag to both sides of zero.",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "source": [ "obj-302", 0 ],
                                    "destination": [ "obj-304", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-303", 0 ],
                                    "destination": [ "obj-304", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-304", 0 ],
                                    "destination": [ "obj-305", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-307", 0 ],
                                    "destination": [ "obj-308", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-308", 0 ],
                                    "destination": [ "obj-309", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-309", 0 ],
                                    "destination": [ "obj-311", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-310", 0 ],
                                    "destination": [ "obj-311", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 115.0, 100.0, 49.0, 22.0 ],
                    "saved_object_attributes": {
                        "fontsize": 12.0
                    },
                    "text": "p range"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-display",
                    "maxclass": "newobj",
                    "numinlets": 0,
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
                        "rect": [ 134.0, 194.0, 760.0, 730.0 ],
                        "default_fontsize": 12.0,
                        "gridsize": [ 5.0, 5.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "border": 0,
                                    "filename": "helpname.js",
                                    "id": "obj-16",
                                    "ignoreclick": 1,
                                    "jsarguments": [ "j.textslider" ],
                                    "maxclass": "jsui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 10.0, 10.0, 224.5279998779297, 57.599853515625 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-301",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 25, 90, 94.0, 22.0 ],
                                    "text": "Show the value.",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-302",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 160, 90, 96.0, 22.0 ],
                                    "text": "Choose the text.",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-303",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 330, 90, 86.0, 22.0 ],
                                    "text": "Choose a unit.",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-304",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 470, 90, 98.0, 22.0 ],
                                    "text": "Set the font size.",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-305",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 116, 89.0, 22.0 ],
                                    "text": "loadmess set 1",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-306",
                                    "maxclass": "toggle",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 150, 22.0, 22.0 ],
                                    "parameter_enable": 0,
                                    "outlettype": [ "int" ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-307",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 184, 82.0, 22.0 ],
                                    "text": "showvalue $1",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-308",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "patching_rect": [ 160, 150, 57.0, 22.0 ],
                                    "text": "textslider",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-309",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "patching_rect": [ 230, 150, 31.0, 22.0 ],
                                    "text": "gain",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-310",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 160, 184, 75.0, 22.0 ],
                                    "text": "prepend text",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-311",
                                    "maxclass": "umenu",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "patching_rect": [ 330, 150, 80.0, 22.0 ],
                                    "items": [ "Hz", ",", "meters", ",", "ms", ",", "<none>" ],
                                    "parameter_enable": 0,
                                    "outlettype": [ "int", "", "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-312",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 330, 184, 75.0, 22.0 ],
                                    "text": "prepend unit",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-313",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "patching_rect": [ 470, 150, 50.0, 22.0 ],
                                    "parameter_enable": 0,
                                    "outlettype": [ "", "bang" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-314",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 470, 184, 97.0, 22.0 ],
                                    "text": "prepend fontsize",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-315",
                                    "maxclass": "j.textslider",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 264, 200.0, 22.0 ],
                                    "text": "textslider",
                                    "range": [ 0.0, 127.0 ],
                                    "outlettype": [ "" ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-316",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 25, 320, 562.0, 22.0 ],
                                    "text": "Without room for both, a slider shows the text, and the value while the mouse is over it. Point at this one.",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-317",
                                    "maxclass": "j.textslider",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 346, 90.0, 22.0 ],
                                    "text": "textslider",
                                    "outlettype": [ "" ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "source": [ "obj-305", 0 ],
                                    "destination": [ "obj-306", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-306", 0 ],
                                    "destination": [ "obj-307", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-308", 0 ],
                                    "destination": [ "obj-310", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-309", 0 ],
                                    "destination": [ "obj-310", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-311", 1 ],
                                    "destination": [ "obj-312", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-313", 0 ],
                                    "destination": [ "obj-314", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-307", 0 ],
                                    "destination": [ "obj-315", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-310", 0 ],
                                    "destination": [ "obj-315", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-312", 0 ],
                                    "destination": [ "obj-315", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-314", 0 ],
                                    "destination": [ "obj-315", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 180.0, 100.0, 56.0, 22.0 ],
                    "saved_object_attributes": {
                        "fontsize": 12.0
                    },
                    "text": "p display"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-mouse",
                    "maxclass": "newobj",
                    "numinlets": 0,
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
                        "rect": [ 134.0, 194.0, 760.0, 730.0 ],
                        "default_fontsize": 12.0,
                        "gridsize": [ 5.0, 5.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "border": 0,
                                    "filename": "helpname.js",
                                    "id": "obj-16",
                                    "ignoreclick": 1,
                                    "jsarguments": [ "j.textslider" ],
                                    "maxclass": "jsui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 10.0, 10.0, 224.5279998779297, 57.599853515625 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-301",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 25, 90, 419.0, 22.0 ],
                                    "text": "Drag to change the value. Shift drags finely, Command gives whole numbers.",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-302",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 25, 134, 469.0, 22.0 ],
                                    "text": "Set the value that a double click with the Control key gives, then double click the slider.",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-303",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "patching_rect": [ 25, 160, 50.0, 22.0 ],
                                    "parameter_enable": 0,
                                    "outlettype": [ "", "bang" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-304",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 194, 90.0, 22.0 ],
                                    "text": "defaultvalue $1",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-305",
                                    "maxclass": "j.textslider",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 246, 200.0, 22.0 ],
                                    "text": "textslider",
                                    "range": [ 0.0, 127.0 ],
                                    "outlettype": [ "" ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-306",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "patching_rect": [ 25, 298, 50.0, 22.0 ],
                                    "parameter_enable": 0,
                                    "outlettype": [ "", "bang" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-307",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 25, 354, 392.0, 22.0 ],
                                    "text": "Turn clickjump off, so that a click does not move the value to the mouse.",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-308",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 380, 89.0, 22.0 ],
                                    "text": "loadmess set 1",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-309",
                                    "maxclass": "toggle",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 414, 22.0, 22.0 ],
                                    "parameter_enable": 0,
                                    "outlettype": [ "int" ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-310",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 448, 75.0, 22.0 ],
                                    "text": "clickjump $1",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-311",
                                    "maxclass": "j.textslider",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 500, 200.0, 22.0 ],
                                    "text": "textslider",
                                    "outlettype": [ "" ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-312",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 25, 556, 153.0, 22.0 ],
                                    "text": "Choose which way to drag.",
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-313",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 582, 106.0, 22.0 ],
                                    "text": "tracking horizontal",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-314",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "patching_rect": [ 170, 582, 92.0, 22.0 ],
                                    "text": "tracking vertical",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-315",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "patching_rect": [ 305, 582, 77.0, 22.0 ],
                                    "text": "tracking both",
                                    "outlettype": [ "" ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-316",
                                    "maxclass": "j.textslider",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 25, 660, 200.0, 22.0 ],
                                    "text": "textslider",
                                    "outlettype": [ "" ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "source": [ "obj-303", 0 ],
                                    "destination": [ "obj-304", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-304", 0 ],
                                    "destination": [ "obj-305", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-305", 0 ],
                                    "destination": [ "obj-306", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-308", 0 ],
                                    "destination": [ "obj-309", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-309", 0 ],
                                    "destination": [ "obj-310", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-310", 0 ],
                                    "destination": [ "obj-311", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-313", 0 ],
                                    "destination": [ "obj-316", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-314", 0 ],
                                    "destination": [ "obj-316", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "obj-315", 0 ],
                                    "destination": [ "obj-316", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 255.0, 100.0, 55.0, 22.0 ],
                    "saved_object_attributes": {
                        "fontsize": 12.0
                    },
                    "text": "p mouse"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-95",
                    "maxclass": "newobj",
                    "numinlets": 0,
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
                        "rect": [ 0.0, 26.0, 1149.0, 793.0 ],
                        "gridsize": [ 5.0, 5.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "border": 0,
                                    "filename": "helpname.js",
                                    "id": "obj-16",
                                    "ignoreclick": 1,
                                    "jsarguments": [ "j.textslider" ],
                                    "maxclass": "jsui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 10.0, 10.0, 224.5279998779297, 57.599853515625 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-1",
                                    "linecount": 3,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 46.0, 104.0, 494.0, 47.0 ],
                                    "text": "A colour attribute that has its default value is automatic: it follows the colour theme of Max.\nChange the theme in Max to see it. Where needed the theme colours are adjusted so that the text can be read."
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-2",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 46.0, 164.0, 494.0, 33.0 ],
                                    "text": "Theme colours used: bgcolor and bordercolor live_control_bg, fgcolor live_selection, textcolor live_control_fg, knobcolor live_value_bar."
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-3",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 46.0, 255.0, 250.0, 20.0 ],
                                    "text": "Automatic colours:"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "hidden": 1,
                                    "id": "obj-4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 646.0, 104.0, 60.0, 22.0 ],
                                    "text": "loadbang"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "hidden": 1,
                                    "id": "obj-5",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 646.0, 134.0, 50.0, 22.0 ],
                                    "text": "set 0.6"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-6",
                                    "maxclass": "j.textslider",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 46.0, 282.0, 250.0, 20.0 ],
                                    "text": "automatic"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-7",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 46.0, 383.0, 560.0, 20.0 ],
                                    "text": "A colour you set is used as it is. Click the messages:"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-8",
                                    "maxclass": "j.textslider",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 46.0, 577.0, 250.0, 20.0 ],
                                    "text": "your colours",
                                    "varname": "yours"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-9",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 46.0, 425.0, 160.0, 22.0 ],
                                    "text": "fgcolor 0.8 0.4 0.1 1."
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-10",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 46.0, 455.0, 160.0, 22.0 ],
                                    "text": "bgcolor 0.2 0.2 0.28 1."
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-11",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 46.0, 485.0, 160.0, 22.0 ],
                                    "text": "textcolor 1. 1. 1. 1."
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-12",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 46.0, 535.0, 190.0, 22.0 ],
                                    "text": "fgcolor, bgcolor, textcolor"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-13",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 291.0, 530.0, 360.0, 33.0 ],
                                    "text": "An attribute name without values gives the default back, so the colour is automatic again."
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-14",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 46.0, 608.0, 560.0, 33.0 ],
                                    "text": "The colours can also be set in the Inspector. It shows the default values, not the colours drawn from the theme."
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 0 ],
                                    "source": [ "obj-10", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 0 ],
                                    "source": [ "obj-11", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 0 ],
                                    "source": [ "obj-12", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-6", 0 ],
                                    "hidden": 1,
                                    "order": 1,
                                    "source": [ "obj-5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 0 ],
                                    "hidden": 1,
                                    "order": 0,
                                    "source": [ "obj-5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 0 ],
                                    "source": [ "obj-9", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 325.0, 100.0, 64.0, 22.0 ],
                    "text": "p colours"
                }
            }
        ],
        "lines": [  ],
        "autosave": 0
    }
}