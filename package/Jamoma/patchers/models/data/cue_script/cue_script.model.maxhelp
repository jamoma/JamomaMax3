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
        "rect": [ 252.0, 114.0, 1166.0, 773.0 ],
        "gridsize": [ 5.0, 5.0 ],
        "showrootpatcherontab": 0,
        "showontab": 0,
        "boxes": [
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-5",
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
                        "rect": [ 0.0, 26.0, 1166.0, 747.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "border": 0,
                                    "filename": "helpname.js",
                                    "id": "obj-900",
                                    "ignoreclick": 1,
                                    "jsarguments": [ "cue_script.model" ],
                                    "maxclass": "jsui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 10.0, 10.0, 360.12799072265625, 57.599853515625 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 128.0, 249.0, 133.0, 22.0 ],
                                    "text": "j.send /cue_script_help"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 18.0,
                                    "id": "obj-2",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 130.0, 105.0, 257.0, 27.0 ],
                                    "text": "View the cue script"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-23",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 128.0, 215.0, 67.0, 22.0 ],
                                    "text": "script/view"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-8",
                                    "linecount": 4,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 679.0, 290.0, 302.0, 60.0 ],
                                    "text": "This displays the current value of all parameters in all models in a text window.\n\nThis can be useful to develop and edit cues."
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 18.0,
                                    "id": "obj-7",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 679.0, 105.0, 257.0, 27.0 ],
                                    "text": "Get current state of the system"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-3",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 718.0, 215.0, 60.0, 22.0 ],
                                    "text": "get_state"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 718.0, 249.0, 133.0, 22.0 ],
                                    "text": "j.send /cue_script_help"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-9",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 679.0, 165.0, 302.0, 33.0 ],
                                    "text": "You can poll current state of all parameters using the \"get_state\" message."
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-23", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 160.0, 241.0, 180.0, 22.0 ],
                    "text": "p \"View script and current state\""
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-4",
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
                        "rect": [ 0.0, 26.0, 1166.0, 747.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 196.5, 313.0, 135.0, 22.0 ],
                                    "text": "prepend script/edit_with"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-4",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 292.0, 261.5, 109.0, 22.0 ],
                                    "text": "\"Sublime Text.app\""
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "filename": "helpname.js",
                                    "id": "obj-900",
                                    "ignoreclick": 1,
                                    "jsarguments": [ "cue_script.model" ],
                                    "maxclass": "jsui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 10.0, 10.0, 360.12799072265625, 57.599853515625 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 196.5, 484.0, 133.0, 22.0 ],
                                    "text": "j.send /cue_script_help"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 196.5, 352.0, 133.0, 22.0 ],
                                    "text": "j.send /cue_script_help"
                                }
                            },
                            {
                                "box": {
                                    "bubble": 1,
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-2",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 426.0, 254.0, 205.0, 37.0 ],
                                    "text": "You can start an exernal editor (e.g., Textmate or Sublime Text)"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-8",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 196.5, 447.0, 93.0, 22.0 ],
                                    "text": "script/edit_with"
                                }
                            },
                            {
                                "box": {
                                    "bubble": 1,
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-6",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 332.0, 439.0, 284.0, 37.0 ],
                                    "text": "Editing using the default test editor (typically TextEdit in macOS) and Notepad  on Windows)"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-7",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 196.5, 261.5, 81.0, 22.0 ],
                                    "text": "TextMate.app"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 14.0,
                                    "id": "obj-10",
                                    "linecount": 5,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 177.0, 75.0, 482.0, 85.0 ],
                                    "text": "The cue script can be edited in an external program such as TextWrangler on Mac or Notepad on Win.\n\nWhen using an external editor, cue_script will be autowatching for changes to the cue script."
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "source": [ "obj-4", 0 ]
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
                                    "destination": [ "obj-5", 0 ],
                                    "source": [ "obj-7", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "source": [ "obj-8", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 201.0, 268.0, 77.0, 22.0 ],
                    "text": "p \"Edit With\""
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-3",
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
                        "rect": [ 0.0, 26.0, 1166.0, 747.0 ],
                        "default_fontsize": 13.0,
                        "gridsize": [ 5.0, 5.0 ],
                        "showontab": 1,
                        "boxes": [],
                        "lines": []
                    },
                    "patching_rect": [ 301.0, 340.0, 50.0, 22.0 ],
                    "saved_object_attributes": {
                        "fontsize": 13.0
                    },
                    "text": "p ?",
                    "varname": "q_tab"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-1",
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
                        "rect": [ 252.0, 140.0, 1166.0, 747.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "border": 0,
                                    "filename": "helpdetails.js",
                                    "id": "obj-1",
                                    "ignoreclick": 1,
                                    "jsarguments": [ "cue_script.model" ],
                                    "maxclass": "jsui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 10.0, 10.0, 700.0, 74.0 ]
                                }
                            },
                            {
                                "box": {
                                    "annotation": "Manage cue list in text format.",
                                    "id": "obj-21",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 46.0, 315.0, 112.0, 35.0 ],
                                    "text": "cue_script.model cue_script_help"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-6",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 46.0, 228.0, 180.0, 22.0 ],
                                    "text": "j.initialized /cue_script_help 100"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-3",
                                    "linecount": 3,
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 46.0, 385.0, 212.0, 49.0 ],
                                    "text": "cues initialisation audio_on fade_in sweep dataspaceDemo fade_out audio_off"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-17",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 46.0, 257.0, 223.0, 22.0 ],
                                    "text": "script/read cue_script.demo.cuescript.txt"
                                }
                            },
                            {
                                "box": {
                                    "bubble": 1,
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-7",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 533.0, 581.166626, 127.0, 37.0 ],
                                    "text": "(2) Trigger the cues one by one"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 46.0, 640.0, 156.0, 22.0 ],
                                    "text": "j.send /cue_script_help/cue"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-25",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 297.0, 588.666626, 97.0, 22.0 ],
                                    "text": "dataspaceDemo"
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
                                    "patching_rect": [ 462.0, 588.666626, 59.0, 22.0 ],
                                    "text": "audio_off"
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
                                    "patching_rect": [ 401.0, 588.666626, 55.0, 22.0 ],
                                    "text": "fade_out"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-13",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 245.0, 588.666626, 44.0, 22.0 ],
                                    "text": "sweep"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-14",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 191.0, 588.666626, 48.0, 22.0 ],
                                    "text": "fade_in"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-15",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 124.0, 588.666626, 59.0, 22.0 ],
                                    "text": "audio_on"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-16",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 46.0, 588.666626, 71.0, 22.0 ],
                                    "text": "initialisation"
                                }
                            },
                            {
                                "box": {
                                    "annotation": "A generic audio output model with built in master saturation, limiter, and recording abilities.",
                                    "id": "obj-10",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 621.0, 419.0, 100.0, 35.0 ],
                                    "text": "output~.model output_help"
                                }
                            },
                            {
                                "box": {
                                    "annotation": "stereo 2nd order iir filter based on biquad~",
                                    "id": "obj-9",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 3,
                                    "outlettype": [ "signal", "signal", "" ],
                                    "patching_rect": [ 621.0, 287.0, 100.0, 35.0 ],
                                    "text": "filter~.model filter_help"
                                }
                            },
                            {
                                "box": {
                                    "annotation": "none",
                                    "id": "obj-8",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "signal", "signal", "" ],
                                    "patching_rect": [ 621.0, 91.0, 100.0, 35.0 ],
                                    "text": "input~.model input_help"
                                }
                            },
                            {
                                "box": {
                                    "annotation": "none",
                                    "args": [ "cue_script_help" ],
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-24",
                                    "lockeddragscroll": 1,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "cue_script.view.maxpat",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 755.0, 616.0, 300.0, 70.0 ],
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "annotation": "none",
                                    "args": [ "output_help" ],
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-26",
                                    "lockeddragscroll": 1,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "output~.view.maxpat",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 755.0, 415.0, 300.0, 175.0 ],
                                    "varname": "/output~",
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "annotation": "none",
                                    "args": [ "input_help" ],
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-27",
                                    "lockeddragscroll": 1,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "input~.view.maxpat",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 755.0, 91.0, 300.0, 175.0 ],
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "annotation": "none",
                                    "args": [ "filter_help" ],
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-30",
                                    "lockeddragscroll": 1,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "filter~.view.maxpat",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 755.0, 287.0, 300.0, 105.0 ],
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 12.0,
                                    "id": "obj-20",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 10.0, 150.0, 185.0, 20.0 ],
                                    "text": "Manage cue list in text format."
                                }
                            },
                            {
                                "box": {
                                    "bubble": 1,
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-5",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 271.0, 256.0, 168.0, 24.0 ],
                                    "text": "(1) Load the cue script"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-11", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-12", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-13", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-14", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-15", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-16", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-21", 0 ],
                                    "source": [ "obj-17", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "source": [ "obj-21", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-25", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-30", 0 ],
                                    "source": [ "obj-27", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-26", 0 ],
                                    "source": [ "obj-30", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 0 ],
                                    "source": [ "obj-6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 1 ],
                                    "source": [ "obj-8", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 0 ],
                                    "source": [ "obj-8", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-10", 1 ],
                                    "source": [ "obj-9", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-10", 0 ],
                                    "source": [ "obj-9", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 135.0, 208.0, 49.0, 22.0 ],
                    "text": "p basic"
                }
            }
        ],
        "lines": [],
        "parameters": {
            "obj-1::obj-24::obj-26": [ "live.text[22]", "live.text", 0 ],
            "obj-1::obj-24::obj-31": [ "live.text[20]", "live.text", 0 ],
            "obj-1::obj-24::obj-33": [ "live.text[19]", "live.text", 0 ],
            "obj-1::obj-24::obj-4": [ "live.text[21]", "live.text", 0 ],
            "obj-1::obj-24::obj-5": [ "live.text[18]", "live.text", 0 ],
            "obj-1::obj-26::obj-100": [ "live.text[14]", "live.text[1]", 0 ],
            "obj-1::obj-26::obj-102": [ "live.text[17]", "live.text", 0 ],
            "obj-1::obj-26::obj-103": [ "live.text[13]", "live.text", 0 ],
            "obj-1::obj-26::obj-104": [ "live.dial[2]", "Depth", 0 ],
            "obj-1::obj-26::obj-106": [ "live.dial[3]", "Release", 0 ],
            "obj-1::obj-26::obj-107": [ "live.dial[4]", "Preamp", 0 ],
            "obj-1::obj-26::obj-108": [ "live.text[15]", "live.text[4]", 0 ],
            "obj-1::obj-26::obj-110": [ "live.numbox[8]", "live.numbox[1]", 0 ],
            "obj-1::obj-26::obj-111": [ "live.numbox[9]", "live.numbox[2]", 0 ],
            "obj-1::obj-26::obj-12::obj-12": [ "Lookahead[1]", "Lookahead", 0 ],
            "obj-1::obj-26::obj-12::obj-13": [ "Release[1]", "Release", 0 ],
            "obj-1::obj-26::obj-12::obj-15": [ "Postamp[1]", "Postamp", 0 ],
            "obj-1::obj-26::obj-12::obj-27": [ "Threshold[1]", "Threshold", 0 ],
            "obj-1::obj-26::obj-12::obj-30": [ "live.menu[4]", "live.menu", 0 ],
            "obj-1::obj-26::obj-12::obj-42": [ "live.text[10]", "live.text", 0 ],
            "obj-1::obj-26::obj-12::obj-45": [ "live.text[11]", "live.text", 0 ],
            "obj-1::obj-26::obj-12::obj-5": [ "Preamp[1]", "Preamp", 0 ],
            "obj-1::obj-26::obj-12::obj-6": [ "live.text[12]", "live.text", 0 ],
            "obj-1::obj-26::obj-17": [ "Master Gain[2]", "Master Gain", 0 ],
            "obj-1::obj-26::obj-6": [ "live.dial[5]", "Preamp", 0 ],
            "obj-1::obj-26::obj-82": [ "pan[1]", "Pan", 0 ],
            "obj-1::obj-26::obj-90": [ "live.text[16]", "live.text[1]", 0 ],
            "obj-1::obj-26::obj-97": [ "live.numbox[7]", "CPU", 0 ],
            "obj-1::obj-26::obj-98": [ "live.menu[6]", "live.menu", 0 ],
            "obj-1::obj-26::obj-99": [ "live.menu[5]", "live.menu[2]", 0 ],
            "obj-1::obj-27::obj-108": [ "live.text[8]", "live.text[4]", 0 ],
            "obj-1::obj-27::obj-110": [ "live.numbox[1]", "live.numbox[1]", 0 ],
            "obj-1::obj-27::obj-111": [ "live.numbox[6]", "live.numbox[2]", 0 ],
            "obj-1::obj-27::obj-1::obj-12": [ "Lookahead", "Lookahead", 0 ],
            "obj-1::obj-27::obj-1::obj-13": [ "Release", "Release", 0 ],
            "obj-1::obj-27::obj-1::obj-15": [ "Postamp", "Postamp", 0 ],
            "obj-1::obj-27::obj-1::obj-27": [ "Threshold", "Threshold", 0 ],
            "obj-1::obj-27::obj-1::obj-30": [ "live.menu[2]", "live.menu", 0 ],
            "obj-1::obj-27::obj-1::obj-42": [ "live.text[1]", "live.text", 0 ],
            "obj-1::obj-27::obj-1::obj-45": [ "live.text[3]", "live.text", 0 ],
            "obj-1::obj-27::obj-1::obj-5": [ "Preamp", "Preamp", 0 ],
            "obj-1::obj-27::obj-1::obj-6": [ "live.text[2]", "live.text", 0 ],
            "obj-1::obj-27::obj-29::obj-48": [ "live.menu[1]", "live.menu", 0 ],
            "obj-1::obj-27::obj-4": [ "live.text[4]", "live.text[1]", 0 ],
            "obj-1::obj-27::obj-45": [ "live.text[5]", "live.text", 0 ],
            "obj-1::obj-27::obj-47": [ "live.numbox[3]", "live.numbox", 0 ],
            "obj-1::obj-27::obj-48": [ "live.menu[3]", "live.menu", 0 ],
            "obj-1::obj-27::obj-55": [ "Master Gain[1]", "Master Gain", 0 ],
            "obj-1::obj-27::obj-58": [ "live.text[7]", "live.text[4]", 0 ],
            "obj-1::obj-27::obj-59": [ "live.text[9]", "live.text[3]", 0 ],
            "obj-1::obj-27::obj-62": [ "live.text[6]", "live.text[3]", 0 ],
            "obj-1::obj-27::obj-74": [ "live.dial[1]", "Transpose", 0 ],
            "obj-1::obj-27::obj-82": [ "pan", "Pan", 0 ],
            "obj-1::obj-30::obj-12": [ "live.numbox[4]", "live.numbox[4]", 0 ],
            "obj-1::obj-30::obj-14": [ "live.numbox[2]", "live.numbox", 0 ],
            "obj-1::obj-30::obj-15": [ "live.menu", "live.menu", 0 ],
            "obj-1::obj-30::obj-19": [ "live.numbox", "live.numbox", 0 ],
            "obj-1::obj-30::obj-22": [ "live.text", "live.text", 0 ],
            "obj-1::obj-30::obj-7": [ "live.numbox[5]", "live.numbox", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "parameter_overrides": {
                "obj-1::obj-24::obj-26": {
                    "parameter_longname": "live.text[22]"
                },
                "obj-1::obj-24::obj-31": {
                    "parameter_longname": "live.text[20]"
                },
                "obj-1::obj-24::obj-33": {
                    "parameter_longname": "live.text[19]"
                },
                "obj-1::obj-24::obj-4": {
                    "parameter_longname": "live.text[21]"
                },
                "obj-1::obj-24::obj-5": {
                    "parameter_longname": "live.text[18]"
                },
                "obj-1::obj-26::obj-100": {
                    "parameter_longname": "live.text[14]"
                },
                "obj-1::obj-26::obj-102": {
                    "parameter_longname": "live.text[17]"
                },
                "obj-1::obj-26::obj-103": {
                    "parameter_longname": "live.text[13]"
                },
                "obj-1::obj-26::obj-104": {
                    "parameter_longname": "live.dial[2]"
                },
                "obj-1::obj-26::obj-108": {
                    "parameter_longname": "live.text[15]"
                },
                "obj-1::obj-26::obj-110": {
                    "parameter_longname": "live.numbox[8]"
                },
                "obj-1::obj-26::obj-111": {
                    "parameter_longname": "live.numbox[9]"
                },
                "obj-1::obj-26::obj-12::obj-12": {
                    "parameter_longname": "Lookahead[1]"
                },
                "obj-1::obj-26::obj-12::obj-13": {
                    "parameter_longname": "Release[1]"
                },
                "obj-1::obj-26::obj-12::obj-15": {
                    "parameter_longname": "Postamp[1]"
                },
                "obj-1::obj-26::obj-12::obj-27": {
                    "parameter_longname": "Threshold[1]"
                },
                "obj-1::obj-26::obj-12::obj-30": {
                    "parameter_longname": "live.menu[4]"
                },
                "obj-1::obj-26::obj-12::obj-42": {
                    "parameter_longname": "live.text[10]"
                },
                "obj-1::obj-26::obj-12::obj-45": {
                    "parameter_longname": "live.text[11]"
                },
                "obj-1::obj-26::obj-12::obj-5": {
                    "parameter_longname": "Preamp[1]"
                },
                "obj-1::obj-26::obj-12::obj-6": {
                    "parameter_longname": "live.text[12]"
                },
                "obj-1::obj-26::obj-17": {
                    "parameter_longname": "Master Gain[2]"
                },
                "obj-1::obj-26::obj-82": {
                    "parameter_longname": "pan[1]"
                },
                "obj-1::obj-26::obj-90": {
                    "parameter_longname": "live.text[16]"
                },
                "obj-1::obj-26::obj-97": {
                    "parameter_longname": "live.numbox[7]"
                },
                "obj-1::obj-26::obj-98": {
                    "parameter_longname": "live.menu[6]"
                },
                "obj-1::obj-26::obj-99": {
                    "parameter_longname": "live.menu[5]"
                },
                "obj-1::obj-27::obj-108": {
                    "parameter_longname": "live.text[8]"
                },
                "obj-1::obj-27::obj-111": {
                    "parameter_longname": "live.numbox[6]"
                },
                "obj-1::obj-27::obj-1::obj-30": {
                    "parameter_longname": "live.menu[2]"
                },
                "obj-1::obj-27::obj-1::obj-45": {
                    "parameter_longname": "live.text[3]"
                },
                "obj-1::obj-27::obj-1::obj-6": {
                    "parameter_longname": "live.text[2]"
                },
                "obj-1::obj-27::obj-45": {
                    "parameter_longname": "live.text[5]"
                },
                "obj-1::obj-27::obj-48": {
                    "parameter_longname": "live.menu[3]"
                },
                "obj-1::obj-27::obj-58": {
                    "parameter_longname": "live.text[7]"
                },
                "obj-1::obj-27::obj-59": {
                    "parameter_longname": "live.text[9]"
                },
                "obj-1::obj-27::obj-62": {
                    "parameter_longname": "live.text[6]"
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0
    }
}