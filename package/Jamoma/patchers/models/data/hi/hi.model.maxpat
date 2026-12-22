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
        "rect": [ 261.0, 451.0, 1045.0, 460.0 ],
        "gridsize": [ 5.0, 5.0 ],
        "boxes": [
            {
                "box": {
                    "id": "obj-37",
                    "maxclass": "button",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 268.0, 126.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-34",
                    "linecount": 2,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 268.0, 84.0, 244.0, 35.0 ],
                    "text": "j.message info @type none @description \"output device info to max window\""
                }
            },
            {
                "box": {
                    "id": "obj-29",
                    "linecount": 3,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 784.0, 20.0, 189.0, 49.0 ],
                    "text": "j.parameter defer @type boolean @default 0 @description \"send output in the low-priority queue\""
                }
            },
            {
                "box": {
                    "id": "obj-26",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 784.0, 73.5, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-18",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 784.0, 106.5, 55.0, 22.0 ],
                    "text": "defer $1"
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "patching_rect": [ 655.0, 210.0, 58.0, 22.0 ],
                    "text": "metro 10"
                }
            },
            {
                "box": {
                    "id": "obj-36",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "int" ],
                    "patching_rect": [ 110.0, 166.0, 30.0, 22.0 ],
                    "text": "t l 0"
                }
            },
            {
                "box": {
                    "id": "obj-30",
                    "linecount": 2,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 694.0, 166.0, 304.0, 35.0 ],
                    "text": "j.parameter polling_interval @type integer @default 10 @description \"polling interval in millisecond\""
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-24",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 561.0, 322.5, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-20",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 655.0, 111.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-13",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "" ],
                    "patching_rect": [ 655.0, 84.0, 117.0, 22.0 ],
                    "text": "j.receive data/active"
                }
            },
            {
                "box": {
                    "id": "obj-2",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 157.0, 320.0, 33.0, 22.0 ],
                    "text": "j.out"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-1",
                    "linecount": 3,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 349.5, 306.5, 125.0, 49.0 ],
                    "text": "j.return devicesMenu @type generic @repetitions/filter 1",
                    "varname": "device_menu[3]"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-5",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 150.0, 50.0, 38.0, 22.0 ],
                    "text": "clear"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-17",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "int", "int" ],
                    "patching_rect": [ 209.0, 350.0, 106.0, 22.0 ],
                    "text": "unpack 0 0"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-8",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 209.0, 320.0, 51.0, 22.0 ],
                    "text": "zl rev"
                }
            },
            {
                "box": {
                    "fontface": 0,
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-7",
                    "linecount": 2,
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "" ],
                    "patching_rect": [ 209.0, 390.0, 504.0, 35.0 ],
                    "text": "j.return_array hi.[256] @type integer @description \"Raw data from Human Interface device.\" @range 0 255 @clipmode none"
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-33",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 561.0, 261.5, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-3",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 157.0, 347.5, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-4",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 561.0, 292.5, 355.0, 22.0 ],
                    "text": "j.model @description \"Output information from Human Interface\"",
                    "varname": "j.model"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-28",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "patching_rect": [ 337.5, 162.0, 63.0, 22.0 ],
                    "text": "loadbang"
                }
            },
            {
                "box": {
                    "id": "obj-23",
                    "maxclass": "button",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 225.0, 84.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-27",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 24.0, 66.0, 99.0, 22.0 ],
                    "text": "prepend symbol"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-9",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 401.5, 162.0, 33.0, 22.0 ],
                    "text": "j.init"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-11",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "list", "" ],
                    "patching_rect": [ 209.0, 248.0, 36.0, 22.0 ],
                    "text": "hi"
                }
            },
            {
                "box": {
                    "allowdrag": 0,
                    "id": "obj-12",
                    "items": [ "Keyboard Backlight", ",", "Apple Internal Keyboard / Trackpad", ",", "Apple Internal Keyboard / Trackpad 2", ",", "Apple Internal Keyboard / Trackpad 3", ",", "Apple Internal Keyboard / Trackpad 4", ",", "Apple Internal Keyboard / Trackpad 5", ",", "Apple Internal Keyboard / Trackpad 6", ",", "BTM", ",", "cma", ",", "las", ",", "als", ",", "devmotion6", ",", "wakehint", ",", "gyro", ",", "accel", ",", "als-temp", ",", "Headset" ],
                    "labelclick": 1,
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 24.0, 99.0, 191.0, 22.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-19",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "menu" ],
                    "patching_rect": [ 325.0, 195.0, 48.0, 22.0 ],
                    "text": "t menu"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-21",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 268.0, 156.0, 36.0, 22.0 ],
                    "text": "info"
                }
            },
            {
                "box": {
                    "fontface": 0,
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-1004",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 225.0, 50.0, 362.0, 22.0 ],
                    "text": "j.message update @type none @description \"output event queue\"",
                    "varname": "j.parameter[1]"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-1007",
                    "linecount": 2,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 325.0, 123.5, 266.0, 35.0 ],
                    "text": "j.message initDevice @type generic @clipmode none @description \"Initialization of hi object\"",
                    "varname": "j.parameter[3]"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-1013",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 24.0, 20.0, 621.0, 22.0 ],
                    "text": "j.parameter device @type string @clipmode none @description \"Choose which HI device to use\"",
                    "varname": "device_menu[1]"
                }
            },
            {
                "box": {
                    "id": "obj-g-t",
                    "maxclass": "newobj",
                    "text": "t l 0",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "patching_rect": [ 24.0, 43.0, 113.5, 22.0 ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "outlettype": [ "", "" ]
                }
            },
            {
                "box": {
                    "id": "obj-g-s0",
                    "maxclass": "newobj",
                    "text": "s #0_gate",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 520.0, 95.0, 72.0, 22.0 ],
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "id": "obj-g-t2",
                    "maxclass": "newobj",
                    "text": "t l 1",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "patching_rect": [ 110.0, 134.0, 60.0, 22.0 ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "outlettype": [ "", "" ]
                }
            },
            {
                "box": {
                    "id": "obj-g-s1",
                    "maxclass": "newobj",
                    "text": "s #0_gate",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 145.0, 166.0, 68.0, 22.0 ],
                    "fontname": "Arial",
                    "fontsize": 12.0
                }
            },
            {
                "box": {
                    "id": "obj-g-r",
                    "maxclass": "newobj",
                    "text": "r #0_gate",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "patching_rect": [ 40.0, 250.0, 75.0, 22.0 ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "outlettype": [ "" ]
                }
            },
            {
                "box": {
                    "id": "obj-g-gate",
                    "maxclass": "newobj",
                    "text": "gate",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [ 150.0, 291.0, 70.0, 22.0 ],
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "outlettype": [ "" ]
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-23", 0 ],
                    "source": [ "obj-1004", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-19", 0 ],
                    "midpoints": [ 334.5, 176.5, 334.5, 176.5 ],
                    "source": [ "obj-1007", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "order": 0,
                    "source": [ "obj-11", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-12", 0 ],
                    "midpoints": [ 235.5, 280.0, 14.6015625, 280.0, 14.6015625, 89.0, 33.5, 89.0 ],
                    "order": 1,
                    "source": [ "obj-11", 1 ]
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
                    "destination": [ "obj-7", 1 ],
                    "midpoints": [ 305.5, 381.5, 703.5, 381.5 ],
                    "source": [ "obj-17", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "source": [ "obj-17", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "midpoints": [ 793.5, 146.25, 664.5, 146.25 ],
                    "source": [ "obj-18", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "midpoints": [ 334.5, 238.5, 218.5, 238.5 ],
                    "source": [ "obj-19", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-3", 0 ],
                    "source": [ "obj-2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "source": [ "obj-20", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "midpoints": [ 277.5, 206.5, 218.5, 206.5 ],
                    "source": [ "obj-21", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "midpoints": [ 234.5, 188.5, 218.5, 188.5 ],
                    "source": [ "obj-23", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-18", 0 ],
                    "source": [ "obj-26", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-12", 0 ],
                    "midpoints": [ 33.5, 92.0, 33.5, 92.0 ],
                    "source": [ "obj-27", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-19", 0 ],
                    "midpoints": [ 347.0, 188.5, 334.5, 188.5 ],
                    "source": [ "obj-28", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-26", 0 ],
                    "source": [ "obj-29", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 1 ],
                    "source": [ "obj-30", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-4", 0 ],
                    "source": [ "obj-33", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-37", 0 ],
                    "source": [ "obj-34", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "midpoints": [ 119.5, 216.5, 218.5, 216.5 ],
                    "source": [ "obj-36", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-21", 0 ],
                    "source": [ "obj-37", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-24", 0 ],
                    "source": [ "obj-4", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-12", 0 ],
                    "midpoints": [ 159.5, 93.5, 33.5, 93.5 ],
                    "source": [ "obj-5", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "midpoints": [ 664.5, 239.0, 218.5, 239.0 ],
                    "source": [ "obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-17", 0 ],
                    "source": [ "obj-8", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-19", 0 ],
                    "midpoints": [ 425.0, 188.5, 334.5, 188.5 ],
                    "source": [ "obj-9", 1 ]
                }
            },
            {
                "patchline": {
                    "source": [ "obj-1013", 0 ],
                    "destination": [ "obj-g-t", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "obj-g-t", 0 ],
                    "destination": [ "obj-27", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "obj-g-t", 1 ],
                    "destination": [ "obj-g-s0", 0 ],
                    "midpoints": [ 128.0, 77.0, 529.5, 77.0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "obj-12", 1 ],
                    "destination": [ "obj-g-t2", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "obj-g-t2", 0 ],
                    "destination": [ "obj-36", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "obj-g-t2", 1 ],
                    "destination": [ "obj-g-s1", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "obj-g-r", 0 ],
                    "destination": [ "obj-g-gate", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "obj-11", 0 ],
                    "destination": [ "obj-g-gate", 1 ]
                }
            },
            {
                "patchline": {
                    "source": [ "obj-g-gate", 0 ],
                    "destination": [ "obj-2", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "obj-g-gate", 0 ],
                    "destination": [ "obj-8", 0 ],
                    "midpoints": [ 159.5, 316.0, 218.5, 316.0 ]
                }
            }
        ],
        "autosave": 0
    }
}