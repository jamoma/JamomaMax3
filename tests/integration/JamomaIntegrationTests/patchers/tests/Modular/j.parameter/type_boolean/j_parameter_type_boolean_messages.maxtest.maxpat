{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 7,
   "minor": 0,
   "revision": 1,
   "architecture": "x64",
   "modernui": 1
  },
  "rect": [
   34.0,
   79.0,
   1200.0,
   800.0
  ],
  "bglocked": 0,
  "openinpresentation": 0,
  "default_fontsize": 12.0,
  "default_fontface": 0,
  "default_fontname": "Arial",
  "gridonopen": 1,
  "gridsize": [
   15.0,
   15.0
  ],
  "gridsnaponopen": 1,
  "objectsnaponopen": 1,
  "statusbarvisible": 2,
  "toolbarvisible": 1,
  "lefttoolbarpinned": 0,
  "toptoolbarpinned": 0,
  "righttoolbarpinned": 0,
  "bottomtoolbarpinned": 0,
  "toolbars_unpinned_last_save": 0,
  "tallnewobj": 0,
  "boxanimatetime": 200,
  "enablehscroll": 1,
  "enablevscroll": 1,
  "devicewidth": 0.0,
  "description": "",
  "digest": "",
  "tags": "",
  "style": "",
  "subpatcher_template": "",
  "boxes": [
   {
    "box": {
     "id": "obj-19",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      291.0,
      50.132385,
      131.0,
      22.0
     ],
     "style": "default",
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "obj-14",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      291.0,
      292.29245000000003,
      113.0,
      22.0
     ],
     "style": "default",
     "text": "s parameter-values"
    }
   },
   {
    "box": {
     "id": "obj-12",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      199.093872,
      103.0,
      22.0
     ],
     "style": "default",
     "text": "r parameter-input"
    }
   },
   {
    "box": {
     "id": "obj-1",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      143.0,
      246.29245,
      128.0,
      35.0
     ],
     "style": "default",
     "text": "j.parameter test @type boolean"
    }
   },
   {
    "box": {
     "id": "obj-125",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      291.0,
      1145.367858,
      135.0,
      22.0
     ],
     "style": "",
     "text": "string with 3 arguments"
    }
   },
   {
    "box": {
     "id": "obj-119",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 7,
       "minor": 0,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "rect": [
       0.0,
       0.0,
       345.0,
       210.0
      ],
      "bglocked": 0,
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "lefttoolbarpinned": 0,
      "toptoolbarpinned": 0,
      "righttoolbarpinned": 0,
      "bottomtoolbarpinned": 0,
      "toolbars_unpinned_last_save": 0,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "id": "obj-52",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          156.0,
          116.0,
          77.0,
          22.0
         ],
         "style": "default",
         "text": "zl reg"
        }
       },
       {
        "box": {
         "id": "obj-43",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "bang",
          "",
          "nothing"
         ],
         "patching_rect": [
          122.0,
          72.0,
          77.0,
          22.0
         ],
         "style": "default",
         "text": "t b l nothing"
        }
       },
       {
        "box": {
         "id": "obj-45",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          214.0,
          72.0,
          111.0,
          22.0
         ],
         "style": "default",
         "text": "r parameter-values"
        }
       },
       {
        "box": {
         "id": "obj-46",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          116.0,
          105.0,
          22.0
         ],
         "style": "default",
         "text": "s parameter-input"
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-116",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          122.0,
          20.0,
          30.0,
          30.0
         ],
         "style": ""
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-117",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          156.0,
          160.0,
          30.0,
          30.0
         ],
         "style": ""
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-43",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-116",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-46",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-43",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-52",
          1
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-43",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-52",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-43",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-52",
          1
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-45",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-117",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-52",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      291.0,
      1170.536865,
      172.0,
      22.0
     ],
     "saved_object_attributes": {
      "description": "",
      "digest": "",
      "globalpatchername": "",
      "style": "",
      "tags": ""
     },
     "style": "",
     "text": "p communicateWithParameter"
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "id": "obj-120",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      291.0,
      1195.7058710000001,
      199.0,
      22.0
     ],
     "style": "",
     "text": "test.string.equals"
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "id": "obj-121",
     "linecount": 3,
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      291.0,
      1249.790832,
      423.4,
      49.0
     ],
     "style": "",
     "text": "test.assert Jamoma/Modular/j.parameter/type_boolean/message/symbol:with_args @tags Jamoma Modular j.parameter"
    }
   },
   {
    "box": {
     "id": "obj-122",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      291.0,
      1222.498352,
      24.0,
      24.0
     ],
     "style": ""
    }
   },
   {
    "box": {
     "id": "obj-123",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "nothing"
     ],
     "patching_rect": [
      291.0,
      1120.198822,
      189.0,
      22.0
     ],
     "style": "",
     "text": "t b nothing"
    }
   },
   {
    "box": {
     "id": "obj-118",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 7,
       "minor": 0,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "rect": [
       0.0,
       0.0,
       345.0,
       210.0
      ],
      "bglocked": 0,
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "lefttoolbarpinned": 0,
      "toptoolbarpinned": 0,
      "righttoolbarpinned": 0,
      "bottomtoolbarpinned": 0,
      "toolbars_unpinned_last_save": 0,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "id": "obj-52",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          156.0,
          116.0,
          77.0,
          22.0
         ],
         "style": "default",
         "text": "zl reg"
        }
       },
       {
        "box": {
         "id": "obj-43",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "bang",
          "",
          "nothing"
         ],
         "patching_rect": [
          122.0,
          72.0,
          77.0,
          22.0
         ],
         "style": "default",
         "text": "t b l nothing"
        }
       },
       {
        "box": {
         "id": "obj-45",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          214.0,
          72.0,
          111.0,
          22.0
         ],
         "style": "default",
         "text": "r parameter-values"
        }
       },
       {
        "box": {
         "id": "obj-46",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          116.0,
          105.0,
          22.0
         ],
         "style": "default",
         "text": "s parameter-input"
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-116",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "foo"
         ],
         "patching_rect": [
          122.0,
          20.0,
          30.0,
          30.0
         ],
         "style": ""
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-117",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          156.0,
          160.0,
          30.0,
          30.0
         ],
         "style": ""
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-43",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-116",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-46",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-43",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-52",
          1
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-43",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-52",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-43",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-52",
          1
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-45",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-117",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-52",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      291.0,
      960.3678430000001,
      172.0,
      22.0
     ],
     "saved_object_attributes": {
      "description": "",
      "digest": "",
      "globalpatchername": "",
      "style": "",
      "tags": ""
     },
     "style": "",
     "text": "p communicateWithParameter"
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "id": "obj-113",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      291.0,
      985.5368800000001,
      199.0,
      22.0
     ],
     "style": "",
     "text": "test.string.equals"
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "id": "obj-108",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      291.0,
      1039.62181,
      423.4,
      35.5
     ],
     "style": "",
     "text": "test.assert Jamoma/Modular/j.parameter/type_boolean/message/symbol @tags Jamoma Modular j.parameter"
    }
   },
   {
    "box": {
     "id": "obj-110",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      291.0,
      1012.3293450000001,
      24.0,
      24.0
     ],
     "style": ""
    }
   },
   {
    "box": {
     "id": "obj-112",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "foo",
      "nothing"
     ],
     "patching_rect": [
      291.0,
      935.1988220000001,
      199.0,
      22.0
     ],
     "style": "",
     "text": "t foo nothing"
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "id": "obj-103",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      756.6,
      818.1988220000001,
      423.4,
      35.5
     ],
     "style": "",
     "text": "test.assert Jamoma/Modular/j.parameter/type_boolean/message/float @tags Jamoma Modular j.parameter"
    }
   },
   {
    "box": {
     "id": "obj-104",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 7,
       "minor": 0,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "rect": [
       59.0,
       104.0,
       317.0,
       210.0
      ],
      "bglocked": 0,
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "lefttoolbarpinned": 0,
      "toptoolbarpinned": 0,
      "righttoolbarpinned": 0,
      "bottomtoolbarpinned": 0,
      "toolbars_unpinned_last_save": 0,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          153.0,
          116.0,
          67.0,
          22.0
         ],
         "style": "default",
         "text": "gate"
        }
       },
       {
        "box": {
         "id": "obj-1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "int",
          "",
          "int"
         ],
         "patching_rect": [
          132.0,
          72.0,
          40.0,
          22.0
         ],
         "style": "",
         "text": "t 0 l 1"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          201.0,
          72.0,
          111.0,
          22.0
         ],
         "style": "default",
         "text": "r parameter-values"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          116.0,
          105.0,
          22.0
         ],
         "style": "default",
         "text": "s parameter-input"
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-51",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "float"
         ],
         "patching_rect": [
          132.0,
          20.0,
          30.0,
          30.0
         ],
         "style": ""
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-58",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          153.0,
          160.0,
          30.0,
          30.0
         ],
         "style": ""
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-58",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-1",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-51",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          1
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-9",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      755.6000000000001,
      740.5683290000001,
      172.0,
      22.0
     ],
     "saved_object_attributes": {
      "description": "",
      "digest": "",
      "globalpatchername": "",
      "style": "",
      "tags": ""
     },
     "style": "",
     "text": "p communicateWithParameter"
    }
   },
   {
    "box": {
     "id": "obj-105",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      756.6,
      790.906342,
      24.0,
      24.0
     ],
     "style": ""
    }
   },
   {
    "box": {
     "id": "obj-106",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      755.6000000000001,
      765.7372740000001,
      199.0,
      22.0
     ],
     "style": "",
     "text": "=="
    }
   },
   {
    "box": {
     "id": "obj-107",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "int"
     ],
     "patching_rect": [
      755.6000000000001,
      715.399262,
      199.0,
      22.0
     ],
     "style": "",
     "text": "t 3.14 1"
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "id": "obj-94",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      756.6,
      611.0920110000001,
      423.4,
      35.5
     ],
     "style": "",
     "text": "test.assert Jamoma/Modular/j.parameter/type_boolean/message/integer @tags Jamoma Modular j.parameter"
    }
   },
   {
    "box": {
     "id": "obj-95",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 7,
       "minor": 0,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "rect": [
       59.0,
       104.0,
       317.0,
       210.0
      ],
      "bglocked": 0,
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "lefttoolbarpinned": 0,
      "toptoolbarpinned": 0,
      "righttoolbarpinned": 0,
      "bottomtoolbarpinned": 0,
      "toolbars_unpinned_last_save": 0,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          153.0,
          116.0,
          67.0,
          22.0
         ],
         "style": "default",
         "text": "gate"
        }
       },
       {
        "box": {
         "id": "obj-1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "int",
          "",
          "int"
         ],
         "patching_rect": [
          132.0,
          72.0,
          40.0,
          22.0
         ],
         "style": "",
         "text": "t 0 l 1"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          201.0,
          72.0,
          111.0,
          22.0
         ],
         "style": "default",
         "text": "r parameter-values"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          116.0,
          105.0,
          22.0
         ],
         "style": "default",
         "text": "s parameter-input"
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-51",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          132.0,
          20.0,
          30.0,
          30.0
         ],
         "style": ""
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-58",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          153.0,
          160.0,
          30.0,
          30.0
         ],
         "style": ""
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-58",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-1",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-51",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          1
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-9",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      755.6000000000001,
      533.4615170000001,
      172.0,
      22.0
     ],
     "saved_object_attributes": {
      "description": "",
      "digest": "",
      "globalpatchername": "",
      "style": "",
      "tags": ""
     },
     "style": "",
     "text": "p communicateWithParameter"
    }
   },
   {
    "box": {
     "id": "obj-96",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      756.6,
      583.79953,
      24.0,
      24.0
     ],
     "style": ""
    }
   },
   {
    "box": {
     "id": "obj-97",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      755.6000000000001,
      558.6304630000001,
      199.0,
      22.0
     ],
     "style": "",
     "text": "=="
    }
   },
   {
    "box": {
     "id": "obj-98",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "int",
      "int"
     ],
     "patching_rect": [
      755.6000000000001,
      508.29245000000003,
      199.0,
      22.0
     ],
     "style": "",
     "text": "t 3 1"
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "id": "obj-89",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      756.6,
      420.09387200000003,
      423.4,
      35.5
     ],
     "style": "",
     "text": "test.assert Jamoma/Modular/j.parameter/type_boolean/message/bang @tags Jamoma Modular j.parameter"
    }
   },
   {
    "box": {
     "id": "obj-90",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 7,
       "minor": 0,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "rect": [
       59.0,
       104.0,
       640.0,
       480.0
      ],
      "bglocked": 0,
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "lefttoolbarpinned": 0,
      "toptoolbarpinned": 0,
      "righttoolbarpinned": 0,
      "bottomtoolbarpinned": 0,
      "toolbars_unpinned_last_save": 0,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          209.037781,
          86.5,
          22.0
         ],
         "style": "default",
         "text": "gate"
        }
       },
       {
        "box": {
         "id": "obj-1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 4,
         "outlettype": [
          "int",
          "",
          "int",
          "int"
         ],
         "patching_rect": [
          50.0,
          100.0,
          59.5,
          22.0
         ],
         "style": "",
         "text": "t 0 l 1 0"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          117.5,
          175.000031,
          111.0,
          22.0
         ],
         "style": "default",
         "text": "r parameter-values"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          90.5,
          146.106842,
          105.0,
          22.0
         ],
         "style": "default",
         "text": "s parameter-input"
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-51",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "bang"
         ],
         "patching_rect": [
          50.0,
          40.0,
          30.0,
          30.0
         ],
         "style": ""
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-58",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          50.0,
          291.037781,
          30.0,
          30.0
         ],
         "style": ""
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          3
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-58",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-1",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-51",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          1
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-9",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      755.6000000000001,
      342.463348,
      172.0,
      22.0
     ],
     "saved_object_attributes": {
      "description": "",
      "digest": "",
      "globalpatchername": "",
      "style": "",
      "tags": ""
     },
     "style": "",
     "text": "p communicateWithParameter"
    }
   },
   {
    "box": {
     "id": "obj-91",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      756.6,
      392.801422,
      24.0,
      24.0
     ],
     "style": ""
    }
   },
   {
    "box": {
     "id": "obj-92",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      755.6000000000001,
      367.63235499999996,
      199.0,
      22.0
     ],
     "style": "",
     "text": "=="
    }
   },
   {
    "box": {
     "id": "obj-93",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "int"
     ],
     "patching_rect": [
      755.6000000000001,
      317.294312,
      199.0,
      22.0
     ],
     "style": "",
     "text": "t b 0"
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "id": "obj-79",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      756.6,
      235.093872,
      423.4,
      35.5
     ],
     "style": "",
     "text": "test.assert Jamoma/Modular/j.parameter/type_boolean/message/init @tags Jamoma Modular j.parameter"
    }
   },
   {
    "box": {
     "id": "obj-80",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 7,
       "minor": 0,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "rect": [
       59.0,
       104.0,
       640.0,
       480.0
      ],
      "bglocked": 0,
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "lefttoolbarpinned": 0,
      "toptoolbarpinned": 0,
      "righttoolbarpinned": 0,
      "bottomtoolbarpinned": 0,
      "toolbars_unpinned_last_save": 0,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "id": "obj-27",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          112.5,
          139.0,
          89.0,
          22.0
         ],
         "style": "default",
         "text": "default 1"
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          242.037781,
          77.5,
          22.0
         ],
         "style": "default",
         "text": "gate"
        }
       },
       {
        "box": {
         "id": "obj-1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 4,
         "outlettype": [
          "int",
          "",
          "int",
          "bang"
         ],
         "patching_rect": [
          50.0,
          100.0,
          50.5,
          22.0
         ],
         "style": "",
         "text": "t 0 l 1 b"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          108.5,
          208.000031,
          111.0,
          22.0
         ],
         "style": "default",
         "text": "r parameter-values"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          112.5,
          179.106842,
          105.0,
          22.0
         ],
         "style": "default",
         "text": "s parameter-input"
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-51",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "init"
         ],
         "patching_rect": [
          50.0,
          40.0,
          30.0,
          30.0
         ],
         "style": ""
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-58",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          50.0,
          291.037781,
          30.0,
          30.0
         ],
         "style": ""
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-27",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          3
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-58",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-27",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-1",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-51",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          1
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-9",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      755.6000000000001,
      139.170883,
      247.0,
      22.0
     ],
     "saved_object_attributes": {
      "description": "",
      "digest": "",
      "globalpatchername": "",
      "style": "",
      "tags": ""
     },
     "style": "",
     "text": "p communicateWithParameterSetDefaultTo1"
    }
   },
   {
    "box": {
     "id": "obj-81",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      756.6,
      189.508957,
      24.0,
      24.0
     ],
     "style": ""
    }
   },
   {
    "box": {
     "id": "obj-82",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      755.6000000000001,
      164.33992,
      274.0,
      22.0
     ],
     "style": "",
     "text": "=="
    }
   },
   {
    "box": {
     "id": "obj-83",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "init",
      "int"
     ],
     "patching_rect": [
      755.6000000000001,
      114.001862,
      274.0,
      22.0
     ],
     "style": "",
     "text": "t init 1"
    }
   },
   {
    "box": {
     "id": "obj-73",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      442.0,
      742.399262,
      40.0,
      22.0
     ],
     "style": "",
     "text": "dec 2"
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "id": "obj-74",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      291.0,
      846.1988220000001,
      423.4,
      35.5
     ],
     "style": "",
     "text": "test.assert Jamoma/Modular/j.parameter/type_boolean/message/dec_2 @tags Jamoma Modular j.parameter"
    }
   },
   {
    "box": {
     "id": "obj-75",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 7,
       "minor": 0,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "rect": [
       0.0,
       0.0,
       640.0,
       480.0
      ],
      "bglocked": 0,
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "lefttoolbarpinned": 0,
      "toptoolbarpinned": 0,
      "righttoolbarpinned": 0,
      "bottomtoolbarpinned": 0,
      "toolbars_unpinned_last_save": 0,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          209.037781,
          87.0,
          22.0
         ],
         "style": "default",
         "text": "gate"
        }
       },
       {
        "box": {
         "id": "obj-1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 4,
         "outlettype": [
          "int",
          "",
          "int",
          "int"
         ],
         "patching_rect": [
          50.0,
          100.0,
          60.0,
          22.0
         ],
         "style": "default",
         "text": "t 0 l 1 0"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          118.0,
          175.000031,
          111.0,
          22.0
         ],
         "style": "default",
         "text": "r parameter-values"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          90.5,
          146.106842,
          105.0,
          22.0
         ],
         "style": "default",
         "text": "s parameter-input"
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-51",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          40.0,
          30.0,
          30.0
         ],
         "style": ""
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-58",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          50.0,
          291.037781,
          30.0,
          30.0
         ],
         "style": ""
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          3
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-58",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-1",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-51",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          1
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-9",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      442.0,
      768.5683290000001,
      172.0,
      22.0
     ],
     "saved_object_attributes": {
      "description": "",
      "digest": "",
      "globalpatchername": "",
      "style": "",
      "tags": ""
     },
     "style": "",
     "text": "p communicateWithParameter"
    }
   },
   {
    "box": {
     "id": "obj-76",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      291.0,
      818.906342,
      24.0,
      24.0
     ],
     "style": ""
    }
   },
   {
    "box": {
     "id": "obj-77",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      442.0,
      793.7372740000001,
      199.0,
      22.0
     ],
     "style": "",
     "text": "=="
    }
   },
   {
    "box": {
     "id": "obj-78",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "int"
     ],
     "patching_rect": [
      442.0,
      715.399262,
      193.5,
      22.0
     ],
     "style": "",
     "text": "t b 1"
    }
   },
   {
    "box": {
     "id": "obj-72",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      442.0,
      535.29245,
      36.0,
      22.0
     ],
     "style": "",
     "text": "inc 2"
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "id": "obj-66",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      291.0,
      639.0920110000001,
      423.4,
      35.5
     ],
     "style": "",
     "text": "test.assert Jamoma/Modular/j.parameter/type_boolean/message/inc_2 @tags Jamoma Modular j.parameter"
    }
   },
   {
    "box": {
     "id": "obj-67",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 7,
       "minor": 0,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "rect": [
       0.0,
       0.0,
       640.0,
       480.0
      ],
      "bglocked": 0,
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "lefttoolbarpinned": 0,
      "toptoolbarpinned": 0,
      "righttoolbarpinned": 0,
      "bottomtoolbarpinned": 0,
      "toolbars_unpinned_last_save": 0,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          209.037781,
          87.0,
          22.0
         ],
         "style": "default",
         "text": "gate"
        }
       },
       {
        "box": {
         "id": "obj-1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 4,
         "outlettype": [
          "int",
          "",
          "int",
          "int"
         ],
         "patching_rect": [
          50.0,
          100.0,
          60.0,
          22.0
         ],
         "style": "default",
         "text": "t 0 l 1 0"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          118.0,
          175.000031,
          111.0,
          22.0
         ],
         "style": "default",
         "text": "r parameter-values"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          90.5,
          146.106842,
          105.0,
          22.0
         ],
         "style": "default",
         "text": "s parameter-input"
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-51",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          40.0,
          30.0,
          30.0
         ],
         "style": ""
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-58",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          50.0,
          291.037781,
          30.0,
          30.0
         ],
         "style": ""
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          3
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-58",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-1",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-51",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          1
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-9",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      442.0,
      561.4615170000001,
      172.0,
      22.0
     ],
     "saved_object_attributes": {
      "description": "",
      "digest": "",
      "globalpatchername": "",
      "style": "",
      "tags": ""
     },
     "style": "",
     "text": "p communicateWithParameter"
    }
   },
   {
    "box": {
     "id": "obj-68",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      291.0,
      611.79953,
      24.0,
      24.0
     ],
     "style": ""
    }
   },
   {
    "box": {
     "id": "obj-69",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      442.0,
      586.6304630000001,
      199.0,
      22.0
     ],
     "style": "",
     "text": "=="
    }
   },
   {
    "box": {
     "id": "obj-70",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "int"
     ],
     "patching_rect": [
      442.0,
      508.29245000000003,
      193.5,
      22.0
     ],
     "style": "",
     "text": "t b 1"
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "id": "obj-61",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      291.0,
      420.09387200000003,
      423.4,
      35.5
     ],
     "style": "",
     "text": "test.assert Jamoma/Modular/j.parameter/type_boolean/message/- @tags Jamoma Modular j.parameter"
    }
   },
   {
    "box": {
     "id": "obj-62",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 7,
       "minor": 0,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "rect": [
       59.0,
       104.0,
       640.0,
       480.0
      ],
      "bglocked": 0,
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "lefttoolbarpinned": 0,
      "toptoolbarpinned": 0,
      "righttoolbarpinned": 0,
      "bottomtoolbarpinned": 0,
      "toolbars_unpinned_last_save": 0,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          209.037781,
          87.0,
          22.0
         ],
         "style": "default",
         "text": "gate"
        }
       },
       {
        "box": {
         "id": "obj-1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 4,
         "outlettype": [
          "int",
          "",
          "int",
          "int"
         ],
         "patching_rect": [
          50.0,
          100.0,
          60.0,
          22.0
         ],
         "style": "default",
         "text": "t 0 l 1 0"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          118.0,
          175.000031,
          111.0,
          22.0
         ],
         "style": "default",
         "text": "r parameter-values"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          90.5,
          146.106842,
          105.0,
          22.0
         ],
         "style": "default",
         "text": "s parameter-input"
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-51",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "-"
         ],
         "patching_rect": [
          50.0,
          40.0,
          30.0,
          30.0
         ],
         "style": ""
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-58",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          50.0,
          291.037781,
          30.0,
          30.0
         ],
         "style": ""
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          3
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-58",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-1",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-51",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          1
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-9",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      442.0,
      342.463348,
      172.0,
      22.0
     ],
     "saved_object_attributes": {
      "description": "",
      "digest": "",
      "globalpatchername": "",
      "style": "",
      "tags": ""
     },
     "style": "",
     "text": "p communicateWithParameter"
    }
   },
   {
    "box": {
     "id": "obj-63",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      291.0,
      392.801422,
      24.0,
      24.0
     ],
     "style": ""
    }
   },
   {
    "box": {
     "id": "obj-64",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      442.0,
      367.63235499999996,
      199.0,
      22.0
     ],
     "style": "",
     "text": "=="
    }
   },
   {
    "box": {
     "id": "obj-65",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "-",
      "int"
     ],
     "patching_rect": [
      442.0,
      317.294312,
      199.0,
      22.0
     ],
     "style": "",
     "text": "t - 1"
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "id": "obj-60",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      291.0,
      235.093872,
      423.4,
      35.5
     ],
     "style": "",
     "text": "test.assert Jamoma/Modular/j.parameter/type_boolean/message/+ @tags Jamoma Modular j.parameter"
    }
   },
   {
    "box": {
     "id": "obj-59",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 7,
       "minor": 0,
       "revision": 1,
       "architecture": "x64",
       "modernui": 1
      },
      "rect": [
       59.0,
       104.0,
       640.0,
       480.0
      ],
      "bglocked": 0,
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "lefttoolbarpinned": 0,
      "toptoolbarpinned": 0,
      "righttoolbarpinned": 0,
      "bottomtoolbarpinned": 0,
      "toolbars_unpinned_last_save": 0,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          209.037781,
          87.0,
          22.0
         ],
         "style": "default",
         "text": "gate"
        }
       },
       {
        "box": {
         "id": "obj-1",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 4,
         "outlettype": [
          "int",
          "",
          "int",
          "int"
         ],
         "patching_rect": [
          50.0,
          100.0,
          60.0,
          22.0
         ],
         "style": "default",
         "text": "t 0 l 1 0"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          118.0,
          175.000031,
          111.0,
          22.0
         ],
         "style": "default",
         "text": "r parameter-values"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          90.5,
          146.106842,
          105.0,
          22.0
         ],
         "style": "default",
         "text": "s parameter-input"
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-51",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "+"
         ],
         "patching_rect": [
          50.0,
          40.0,
          30.0,
          30.0
         ],
         "style": ""
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-58",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          50.0,
          291.037781,
          30.0,
          30.0
         ],
         "style": ""
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          3
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-1",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-58",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-1",
          0
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-51",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          1
         ],
         "disabled": 0,
         "hidden": 0,
         "source": [
          "obj-9",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      442.0,
      139.170883,
      172.0,
      22.0
     ],
     "saved_object_attributes": {
      "description": "",
      "digest": "",
      "globalpatchername": "",
      "style": "",
      "tags": ""
     },
     "style": "",
     "text": "p communicateWithParameter"
    }
   },
   {
    "box": {
     "id": "obj-50",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      143.0,
      189.508957,
      24.0,
      24.0
     ],
     "style": ""
    }
   },
   {
    "box": {
     "id": "obj-47",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      442.0,
      164.33992,
      199.0,
      22.0
     ],
     "style": "",
     "text": "=="
    }
   },
   {
    "box": {
     "id": "obj-42",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "+",
      "int"
     ],
     "patching_rect": [
      442.0,
      114.001862,
      199.0,
      22.0
     ],
     "style": "",
     "text": "t + 1"
    }
   },
   {
    "box": {
     "id": "obj-17",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      20.0,
      23.0,
      60.0,
      22.0
     ],
     "style": "default",
     "text": "loadbang"
    }
   },
   {
    "box": {
     "color": [
      0.7,
      0.4,
      0.3,
      1.0
     ],
     "id": "obj-6",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      121.170898,
      83.0,
      22.0
     ],
     "style": "default",
     "text": "test.terminate"
    }
   },
   {
    "box": {
     "id": "fixture_note",
     "maxclass": "comment",
     "text": "The objects under test stay on this level, in the area below, because they are wired to the steps and the assertions.",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1318.790832,
      640.0,
      20.0
     ],
     "linecount": 1
    }
   },
   {
    "box": {
     "id": "scroll_padding",
     "maxclass": "comment",
     "text": "",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      1358.8,
      20.0,
      20.0
     ]
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "destination": [
      "obj-14",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-106",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-104",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-103",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-105",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-105",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-106",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-104",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-107",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-106",
      1
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-107",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-108",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-110",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-113",
      1
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-112",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-118",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-112",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-110",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-113",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-113",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-118",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-120",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-119",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-12",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-122",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-120",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-121",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-122",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-120",
      1
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-123",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-125",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-123",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-119",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-125",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-19",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-17",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-107",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-19",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-112",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-19",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-123",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-19",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-19",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-6",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-19",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-65",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-19",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-70",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-19",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-78",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-19",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-83",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-19",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-93",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-19",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-98",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-19",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-47",
      1
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-42",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-59",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-42",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-50",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-47",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-60",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-50",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-47",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-59",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-64",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-62",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-61",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-63",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-63",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-64",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-62",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-65",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-64",
      1
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-65",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-69",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-67",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-66",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-68",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-68",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-69",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-69",
      1
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-70",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-72",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-70",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-67",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-72",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-75",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-73",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-77",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-75",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-74",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-76",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-76",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-77",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-73",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-78",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-77",
      1
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-78",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-82",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-80",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-79",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-81",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-81",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-82",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-80",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-83",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-82",
      1
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-83",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-92",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-90",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-89",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-91",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-91",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-92",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-93",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-92",
      1
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-93",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-97",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-95",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-94",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-96",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-96",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-97",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-95",
      0
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-98",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-97",
      1
     ],
     "disabled": 0,
     "hidden": 0,
     "source": [
      "obj-98",
      1
     ]
    }
   }
  ],
  "dependency_cache": [
   {
    "name": "test.string.equals.maxpat",
    "bootpath": "~/Documents/Max/Packages/testpackage/misc",
    "patcherrelativepath": "../../../../../../../../../../../Documents/Max/Packages/testpackage/misc",
    "type": "JSON",
    "implicit": 1
   },
   {
    "name": "test.string.equals.js",
    "bootpath": "~/Documents/Max/Packages/testpackage/misc",
    "patcherrelativepath": "../../../../../../../../../../../Documents/Max/Packages/testpackage/misc",
    "type": "TEXT",
    "implicit": 1
   },
   {
    "name": "oscar.mxo",
    "type": "iLaX"
   },
   {
    "name": "oscar.mxo",
    "type": "iLaX"
   },
   {
    "name": "j.parameter.mxo",
    "type": "iLaX"
   }
  ],
  "embedsnapshot": 0
 }
}