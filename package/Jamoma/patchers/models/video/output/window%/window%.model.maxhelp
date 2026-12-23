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
        "rect": [ 369.0, 96.0, 490.0, 492.0 ],
        "boxes": [
            {
                "box": {
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-9",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "movie%.module.maxpat",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 30.0, 209.87654320987653, 300.0, 140.0 ],
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "border": 0,
                    "filename": "helpdetails.js",
                    "id": "obj-header",
                    "ignoreclick": 1,
                    "jsarguments": [ "window%.model" ],
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 2.0, 2.0, 476.0, 117.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-1",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 146.0, 229.0, 20.0 ],
                    "text": "Start the toggle to send a picture through."
                }
            },
            {
                "box": {
                    "args": [ "windowhelp" ],
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-7",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "window%.module.maxpat",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "bang", "" ],
                    "patching_rect": [ 30.0, 374.0, 300.0, 105.0 ],
                    "viewvisibility": 1
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "source": [ "obj-9", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-9::obj-5::obj-36": [ "live.text", "live.text", 0 ],
            "obj-9::obj-5::obj-37": [ "live.text[1]", "live.text", 0 ],
            "obj-9::obj-5::obj-39": [ "live.text[3]", "live.text", 0 ],
            "obj-9::obj-5::obj-41": [ "live.text[4]", "live.text[4]", 0 ],
            "obj-9::obj-5::obj-49": [ "live.button", "live.button", 0 ],
            "obj-9::obj-5::obj-53": [ "live.button[1]", "live.button", 0 ],
            "obj-9::obj-5::obj-89": [ "live.text[2]", "live.text[2]", 0 ],
            "obj-9::obj-5::obj-91": [ "live.text[5]", "live.text[2]", 0 ],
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