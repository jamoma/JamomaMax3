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
        "rect": [ 41.0, 111.0, 565.0, 273.0 ],
        "openinpresentation": 1,
        "gridsize": [ 5.0, 5.0 ],
        "boxes": [
            {
                "box": {
                    "comment": "model output",
                    "id": "obj-1",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 520.0, 228.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "annotation": "none",
                    "args": [ "#1" ],
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-5",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "movie%.view.maxpat",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "" ],
                    "patching_rect": [ 20.0, 68.0, 300.0, 140.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 0.0, -1.0, 300.0, 140.0 ],
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "annotation": "Read QT movie film.",
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-4",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 334.0, 68.0, 194.0, 22.0 ],
                    "text": "movie%.model #1"
                }
            },
            {
                "box": {
                    "comment": "matrix output",
                    "id": "obj-3",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 334.0, 228.0, 25.0, 25.0 ]
                }
            },
            {
                "box": {
                    "comment": "send a bang to have a frame",
                    "id": "obj-2",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 334.0, 20.0, 25.0, 25.0 ]
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-4", 0 ],
                    "source": [ "obj-2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-4", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-3", 0 ],
                    "source": [ "obj-4", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-5::obj-36": [ "live.text", "live.text", 0 ],
            "obj-5::obj-37": [ "live.text[1]", "live.text", 0 ],
            "obj-5::obj-39": [ "live.text[3]", "live.text", 0 ],
            "obj-5::obj-41": [ "live.text[4]", "live.text[4]", 0 ],
            "obj-5::obj-49": [ "live.button", "live.button", 0 ],
            "obj-5::obj-53": [ "live.button[1]", "live.button", 0 ],
            "obj-5::obj-89": [ "live.text[2]", "live.text[2]", 0 ],
            "obj-5::obj-91": [ "live.text[5]", "live.text[2]", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0
    }
}