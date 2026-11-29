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
        "rect": [ 134.0, 168.0, 440.0, 496.0 ],
        "openinpresentation": 1,
        "gridsize": [ 5.0, 5.0 ],
        "boxes": [
            {
                "box": {
                    "annotation": "none",
                    "args": [ "#1" ],
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-1",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "output~.view.maxpat",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "" ],
                    "patching_rect": [ -0.5, -1.0, 300.0, 175.0 ],
                    "presentation": 1,
                    "presentation_rect": [ -0.5, 0.0, 300.0, 175.0 ],
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "annotation": "A generic audio output model with built in master saturation, limiter, and recording abilities.",
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-6",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 35.0, 228.0, 106.5, 22.0 ],
                    "text": "output~.model #1"
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-61",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 122.5, 178.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-88",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 35.0, 269.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-89",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 35.0, 178.0, 24.0, 24.0 ]
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-88", 0 ],
                    "source": [ "obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 1 ],
                    "source": [ "obj-61", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "source": [ "obj-89", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-1::obj-100": [ "live.text[7]", "live.text[1]", 0 ],
            "obj-1::obj-102": [ "live.text[3]", "live.text", 0 ],
            "obj-1::obj-103": [ "live.text[5]", "live.text", 0 ],
            "obj-1::obj-104": [ "live.dial[1]", "Depth", 0 ],
            "obj-1::obj-106": [ "live.dial[3]", "Release", 0 ],
            "obj-1::obj-107": [ "live.dial[4]", "Preamp", 0 ],
            "obj-1::obj-108": [ "live.text[6]", "live.text[4]", 0 ],
            "obj-1::obj-110": [ "live.numbox[1]", "live.numbox[1]", 0 ],
            "obj-1::obj-111": [ "live.numbox[2]", "live.numbox[2]", 0 ],
            "obj-1::obj-12::obj-12": [ "Lookahead", "Lookahead", 0 ],
            "obj-1::obj-12::obj-13": [ "Release", "Release", 0 ],
            "obj-1::obj-12::obj-15": [ "Postamp", "Postamp", 0 ],
            "obj-1::obj-12::obj-27": [ "Threshold", "Threshold", 0 ],
            "obj-1::obj-12::obj-30": [ "live.menu", "live.menu", 0 ],
            "obj-1::obj-12::obj-42": [ "live.text[1]", "live.text", 0 ],
            "obj-1::obj-12::obj-45": [ "live.text[2]", "live.text", 0 ],
            "obj-1::obj-12::obj-5": [ "Preamp", "Preamp", 0 ],
            "obj-1::obj-12::obj-6": [ "live.text", "live.text", 0 ],
            "obj-1::obj-17": [ "Master Gain[1]", "Master Gain", 0 ],
            "obj-1::obj-6": [ "live.dial[5]", "Preamp", 0 ],
            "obj-1::obj-82": [ "pan", "Pan", 0 ],
            "obj-1::obj-90": [ "live.text[4]", "live.text[1]", 0 ],
            "obj-1::obj-97": [ "live.numbox", "CPU", 0 ],
            "obj-1::obj-98": [ "live.menu[1]", "live.menu", 0 ],
            "obj-1::obj-99": [ "live.menu[2]", "live.menu[2]", 0 ],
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