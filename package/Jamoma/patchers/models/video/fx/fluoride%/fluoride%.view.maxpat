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
        "rect": [ 134.0, 168.0, 683.0, 540.0 ],
        "openinpresentation": 1,
        "gridsize": [ 5.0, 5.0 ],
        "boxes": [
            {
                "box": {
                    "background": 1,
                    "id": "obj-34",
                    "maxclass": "j.ui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 0.0, 0.0, 300.0, 70.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 0.0, 0.0, 300.0, 70.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-65",
                    "linecount": 3,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 560.0, 392.0, 88.0, 47.0 ],
                    "text": "@dataspace color @unit rgb"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-58",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 193.0, 535.0, 55.0, 22.0 ],
                    "text": "zl slice 3"
                }
            },
            {
                "box": {
                    "defaultvalue": 0.660161,
                    "fgcolor": [ 0.29, 0.5, 0.88, 0.45 ],
                    "fontsize": 10.0,
                    "id": "obj-7",
                    "knobcolor": [ 0.3, 0.54, 0.96, 1.0 ],
                    "maxclass": "j.textslider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 448.0, 324.0, 55.0, 19.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 117.0, 53.0, 108.0, 15.0 ],
                    "text": "glow blue"
                }
            },
            {
                "box": {
                    "defaultvalue": 1.0,
                    "fgcolor": [ 0.29, 0.68, 0.33, 0.45 ],
                    "fontsize": 10.0,
                    "id": "obj-8",
                    "knobcolor": [ 0.24, 0.66, 0.3, 1.0 ],
                    "maxclass": "j.textslider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 368.0, 324.0, 55.0, 19.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 117.0, 36.0, 108.0, 15.0 ],
                    "text": "glow green"
                }
            },
            {
                "box": {
                    "defaultvalue": 0.003922,
                    "fgcolor": [ 0.85, 0.29, 0.29, 0.45 ],
                    "fontsize": 10.0,
                    "id": "obj-9",
                    "knobcolor": [ 0.93, 0.33, 0.33, 1.0 ],
                    "maxclass": "j.textslider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 288.0, 324.0, 55.0, 19.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 117.0, 19.0, 108.0, 15.0 ],
                    "text": "glow red"
                }
            },
            {
                "box": {
                    "id": "obj-12",
                    "maxclass": "swatch",
                    "numinlets": 3,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 268.0, 452.0, 60.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 231.0, 19.0, 64.0, 49.0 ],
                    "saturation": 1.0
                }
            },
            {
                "box": {
                    "disabled": [ 0 ],
                    "id": "obj-13",
                    "itemtype": 1,
                    "maxclass": "radiogroup",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 180.0, 100.0, 19.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 4.0, 51.0, 18.0, 18.0 ],
                    "size": 1,
                    "values": [ 0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-14",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 207.0, 100.0, 66.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 23.0, 50.0, 66.0, 20.0 ],
                    "text": "per colour"
                }
            },
            {
                "box": {
                    "defaultvalue": 0.63,
                    "fontsize": 10.0,
                    "id": "obj-15",
                    "maxclass": "j.textslider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 360.0, 100.0, 100.0, 19.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 4.0, 19.0, 108.0, 15.0 ],
                    "text": "luminance"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-16",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 180.0, 140.0, 85.0, 22.0 ],
                    "text": "j.remote mode",
                    "varname": "mode"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-17",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 420.0, 555.0, 80.0, 22.0 ],
                    "text": "j.remote glow",
                    "varname": "glow"
                }
            },
            {
                "box": {
                    "defaultvalue": 0.4,
                    "fontsize": 10.0,
                    "id": "obj-20",
                    "maxclass": "j.textslider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 540.0, 100.0, 100.0, 19.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 4.0, 36.0, 108.0, 15.0 ],
                    "text": "tolerance"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-21",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 360.0, 140.0, 110.0, 22.0 ],
                    "text": "j.remote luminance",
                    "varname": "lum"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-22",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 540.0, 140.0, 105.0, 22.0 ],
                    "text": "j.remote tolerance",
                    "varname": "tol"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-23",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 25.0, 144.0, 40.0, 22.0 ],
                    "text": "j.view",
                    "varname": "j.model"
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-31",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 25.0, 188.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-32",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 25.0, 100.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "id": "sub-show_color",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 4,
                    "outlettype": [ "", "", "", "" ],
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
                        "rect": [ 100.0, 100.0, 440.0, 270.0 ],
                        "gridsize": [ 5.0, 5.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "comment": "colour of the model, for the fields and the swatch",
                                    "id": "in",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 20.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "colour picked in the swatch, for the fields",
                                    "id": "in2",
                                    "index": 2,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 340.0, 20.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-10",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "float", "float", "float" ],
                                    "patching_rect": [ 100.0, 116.0, 259.0, 19.0 ],
                                    "text": "unpack 0. 0. 0."
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-66",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 116.0, 70.0, 19.0 ],
                                    "text": "prepend set"
                                }
                            },
                            {
                                "box": {
                                    "comment": "set swatch",
                                    "id": "outs",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 210.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-38",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 100.0, 160.0, 70.0, 19.0 ],
                                    "text": "prepend set"
                                }
                            },
                            {
                                "box": {
                                    "comment": "set red field",
                                    "id": "out0",
                                    "index": 2,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 100.0, 210.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-39",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 220.0, 160.0, 70.0, 19.0 ],
                                    "text": "prepend set"
                                }
                            },
                            {
                                "box": {
                                    "comment": "set green field",
                                    "id": "out1",
                                    "index": 3,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 220.0, 210.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-40",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 340.0, 160.0, 70.0, 19.0 ],
                                    "text": "prepend set"
                                }
                            },
                            {
                                "box": {
                                    "comment": "set blue field",
                                    "id": "out2",
                                    "index": 4,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 340.0, 210.0, 30.0, 30.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-10", 0 ],
                                    "order": 0,
                                    "source": [ "in", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-66", 0 ],
                                    "order": 1,
                                    "source": [ "in", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-10", 0 ],
                                    "source": [ "in2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-38", 0 ],
                                    "source": [ "obj-10", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-39", 0 ],
                                    "source": [ "obj-10", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-40", 0 ],
                                    "source": [ "obj-10", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "out0", 0 ],
                                    "source": [ "obj-38", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "out1", 0 ],
                                    "source": [ "obj-39", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "out2", 0 ],
                                    "source": [ "obj-40", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "outs", 0 ],
                                    "source": [ "obj-66", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 193.0, 280.0, 254.0, 22.0 ],
                    "text": "p show_color"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "sub-to_swatch",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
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
                        "rect": [ 200.0, 200.0, 360.0, 310.0 ],
                        "gridsize": [ 5.0, 5.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "comment": "set <red> <green> <blue>",
                                    "id": "in",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 20.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "colour from the sliders",
                                    "id": "in2",
                                    "index": 2,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 170.0, 20.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "pre",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 170.0, 70.0, 70.0, 19.0 ],
                                    "text": "prepend set"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "trig",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "bang", "bang", "", "bang" ],
                                    "patching_rect": [ 20.0, 110.0, 300.0, 19.0 ],
                                    "text": "t b b l b"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "open",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 160.0, 30.0, 19.0 ],
                                    "text": "1"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "sat",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 113.7, 160.0, 80.0, 19.0 ],
                                    "text": "saturation 1."
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "close",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 301.0, 160.0, 30.0, 19.0 ],
                                    "text": "0"
                                }
                            },
                            {
                                "box": {
                                    "comment": "gate on the output of the swatch",
                                    "id": "outg",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 230.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "to the swatch",
                                    "id": "outs",
                                    "index": 2,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 207.3, 230.0, 30.0, 30.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "outg", 0 ],
                                    "midpoints": [ 310.5, 200.0, 29.5, 200.0 ],
                                    "source": [ "close", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "trig", 0 ],
                                    "source": [ "in", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "pre", 0 ],
                                    "source": [ "in2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "outg", 0 ],
                                    "source": [ "open", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "trig", 0 ],
                                    "source": [ "pre", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "outs", 0 ],
                                    "midpoints": [ 123.2, 215.0, 216.8, 215.0 ],
                                    "source": [ "sat", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "close", 0 ],
                                    "source": [ "trig", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "open", 0 ],
                                    "source": [ "trig", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "outs", 0 ],
                                    "source": [ "trig", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "sat", 0 ],
                                    "source": [ "trig", 1 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 193.0, 420.0, 94.0, 22.0 ],
                    "text": "p to_swatch"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-pak",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 273.0, 390.0, 174.0, 22.0 ],
                    "text": "pak 0. 0. 0."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-gate",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 193.0, 500.0, 64.0, 22.0 ],
                    "text": "gate 1 1"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-gate", 1 ],
                    "source": [ "obj-12", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-16", 0 ],
                    "source": [ "obj-13", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-21", 0 ],
                    "source": [ "obj-15", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-13", 0 ],
                    "midpoints": [ 189.5, 165.0, 164.0, 165.0, 164.0, 92.0, 189.5, 92.0 ],
                    "source": [ "obj-16", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "sub-show_color", 0 ],
                    "midpoints": [ 449.8333333333333, 586.0, 180.0, 586.0, 180.0, 268.0, 202.5, 268.0 ],
                    "source": [ "obj-17", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-22", 0 ],
                    "source": [ "obj-20", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-15", 0 ],
                    "midpoints": [ 369.5, 165.0, 344.0, 165.0, 344.0, 92.0, 369.5, 92.0 ],
                    "source": [ "obj-21", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-20", 0 ],
                    "midpoints": [ 549.5, 165.0, 524.0, 165.0, 524.0, 92.0, 549.5, 92.0 ],
                    "source": [ "obj-22", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-31", 0 ],
                    "source": [ "obj-23", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-23", 0 ],
                    "source": [ "obj-32", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-17", 0 ],
                    "midpoints": [ 202.5, 561.0, 360.0, 561.0, 360.0, 543.0, 429.5, 543.0 ],
                    "source": [ "obj-58", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-pak", 2 ],
                    "source": [ "obj-7", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-pak", 1 ],
                    "source": [ "obj-8", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-pak", 0 ],
                    "source": [ "obj-9", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-58", 0 ],
                    "order": 1,
                    "source": [ "obj-gate", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "sub-show_color", 1 ],
                    "midpoints": [ 202.5, 527.0, 530.0, 527.0, 530.0, 268.0, 437.5, 268.0 ],
                    "order": 0,
                    "source": [ "obj-gate", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-17", 0 ],
                    "midpoints": [ 282.5, 415.0, 429.5, 415.0 ],
                    "order": 0,
                    "source": [ "obj-pak", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "sub-to_swatch", 1 ],
                    "order": 1,
                    "source": [ "obj-pak", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "order": 0,
                    "source": [ "sub-show_color", 3 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-8", 0 ],
                    "order": 0,
                    "source": [ "sub-show_color", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "order": 0,
                    "source": [ "sub-show_color", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-pak", 2 ],
                    "order": 1,
                    "source": [ "sub-show_color", 3 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-pak", 1 ],
                    "order": 1,
                    "source": [ "sub-show_color", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-pak", 0 ],
                    "order": 1,
                    "source": [ "sub-show_color", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "sub-to_swatch", 0 ],
                    "source": [ "sub-show_color", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-12", 0 ],
                    "source": [ "sub-to_swatch", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-gate", 0 ],
                    "source": [ "sub-to_swatch", 0 ]
                }
            }
        ],
        "autosave": 0
    }
}