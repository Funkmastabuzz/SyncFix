{
  "patcher": {
    "fileversion": 1,
    "appversion": {
      "major": 9,
      "minor": 1,
      "revision": 0,
      "architecture": "x64",
      "modernui": 1
    },
    "classnamespace": "box",
    "rect": [
      80.0,
      80.0,
      1080.0,
      900.0
    ],
    "openrect": [
      0.0,
      0.0,
      640.0,
      169.0
    ],
    "openrectmode": 0,
    "openinpresentation": 1,
    "default_fontsize": 11.0,
    "default_fontname": "Arial",
    "gridsize": [
      8.0,
      8.0
    ],
    "devicewidth": 640.0,
    "boxes": [
      {
        "box": {
          "id": "obj-1",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            0,
            0,
            640,
            169
          ],
          "presentation": 1,
          "presentation_rect": [
            0,
            0,
            640,
            169
          ],
          "background": 1,
          "bgcolor": [
            0.086,
            0.071,
            0.125,
            1
          ],
          "border": 0,
          "rounded": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-2",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            12,
            5,
            185,
            14
          ],
          "text": "FUNKMASTABUZZ",
          "presentation": 1,
          "presentation_rect": [
            12,
            5,
            185,
            14
          ],
          "fontsize": 9,
          "textcolor": [
            0.97,
            0.48,
            0.8,
            1
          ],
          "fontface": 1,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-3",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            11,
            17,
            160,
            30
          ],
          "text": "SyncFix",
          "presentation": 1,
          "presentation_rect": [
            11,
            17,
            160,
            30
          ],
          "fontsize": 23,
          "textcolor": [
            0.94,
            0.94,
            0.97,
            1
          ],
          "fontface": 1,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-4",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            12,
            47,
            180,
            14
          ],
          "text": "0.2  /  CLOCK HOST",
          "presentation": 1,
          "presentation_rect": [
            12,
            47,
            180,
            14
          ],
          "fontsize": 9,
          "textcolor": [
            0.35,
            0.91,
            0.87,
            1
          ],
          "fontface": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-5",
          "maxclass": "textbutton",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            12,
            72,
            88,
            23
          ],
          "outlettype": [
            "bang",
            "",
            "int"
          ],
          "text": "Load VST…",
          "presentation": 1,
          "presentation_rect": [
            12,
            72,
            88,
            23
          ],
          "mode": 0,
          "outputmode": 1,
          "texton": "Load VST…",
          "bgcolor": [
            0.18,
            0.16,
            0.25,
            1
          ],
          "bgoncolor": [
            0.28,
            0.4,
            0.42,
            1
          ],
          "textcolor": [
            0.94,
            0.94,
            0.97,
            1
          ],
          "fontsize": 10,
          "rounded": 4
        }
      },
      {
        "box": {
          "id": "obj-6",
          "maxclass": "textbutton",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            104,
            72,
            84,
            23
          ],
          "outlettype": [
            "bang",
            "",
            "int"
          ],
          "text": "Open editor",
          "presentation": 1,
          "presentation_rect": [
            104,
            72,
            84,
            23
          ],
          "mode": 0,
          "outputmode": 1,
          "texton": "Open editor",
          "bgcolor": [
            0.18,
            0.16,
            0.25,
            1
          ],
          "bgoncolor": [
            0.28,
            0.4,
            0.42,
            1
          ],
          "textcolor": [
            0.94,
            0.94,
            0.97,
            1
          ],
          "fontsize": 10,
          "rounded": 4
        }
      },
      {
        "box": {
          "id": "obj-7",
          "maxclass": "live.toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            12,
            104,
            15,
            15
          ],
          "outlettype": [
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            12,
            104,
            15,
            15
          ],
          "parameter_enable": 1,
          "varname": "process",
          "activebgoncolor": [
            0.35,
            0.91,
            0.87,
            1
          ],
          "activebgcolor": [
            0.22,
            0.19,
            0.28,
            1
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Process hosted effect",
              "parameter_shortname": "Process",
              "parameter_type": 2,
              "parameter_enum": [
                "Off",
                "On"
              ],
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0
              ]
            }
          }
        }
      },
      {
        "box": {
          "id": "obj-8",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            32,
            101,
            136,
            21
          ],
          "text": "Process effect",
          "presentation": 1,
          "presentation_rect": [
            32,
            101,
            136,
            21
          ],
          "fontsize": 10,
          "textcolor": [
            0.94,
            0.94,
            0.97,
            1
          ],
          "fontface": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-9",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            12,
            123,
            170,
            16
          ],
          "text": "Off = dry stereo",
          "presentation": 1,
          "presentation_rect": [
            12,
            123,
            170,
            16
          ],
          "fontsize": 10,
          "textcolor": [
            0.7,
            0.66,
            0.77,
            1
          ],
          "fontface": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-10",
          "maxclass": "textbutton",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            12,
            143,
            67,
            20
          ],
          "outlettype": [
            "bang",
            "",
            "int"
          ],
          "text": "Unload",
          "presentation": 1,
          "presentation_rect": [
            12,
            143,
            67,
            20
          ],
          "mode": 0,
          "outputmode": 1,
          "texton": "Unload",
          "bgcolor": [
            0.18,
            0.16,
            0.25,
            1
          ],
          "bgoncolor": [
            0.28,
            0.4,
            0.42,
            1
          ],
          "textcolor": [
            0.94,
            0.94,
            0.97,
            1
          ],
          "fontsize": 10,
          "rounded": 4
        }
      },
      {
        "box": {
          "id": "obj-11",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            208,
            9,
            94,
            15
          ],
          "text": "AUTO LOCAL",
          "presentation": 1,
          "presentation_rect": [
            208,
            9,
            94,
            15
          ],
          "fontsize": 10,
          "textcolor": [
            0.35,
            0.91,
            0.87,
            1
          ],
          "fontface": 1,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-12",
          "maxclass": "live.toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            208,
            30,
            15,
            15
          ],
          "outlettype": [
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            208,
            30,
            15,
            15
          ],
          "parameter_enable": 1,
          "varname": "auto",
          "activebgoncolor": [
            0.35,
            0.91,
            0.87,
            1
          ],
          "activebgcolor": [
            0.22,
            0.19,
            0.28,
            1
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Automatic local compensation",
              "parameter_shortname": "Auto",
              "parameter_type": 2,
              "parameter_enum": [
                "Off",
                "On"
              ],
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                1
              ]
            }
          }
        }
      },
      {
        "box": {
          "id": "obj-13",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            227,
            27,
            55,
            20
          ],
          "text": "Auto",
          "presentation": 1,
          "presentation_rect": [
            227,
            27,
            55,
            20
          ],
          "fontsize": 10,
          "textcolor": [
            0.94,
            0.94,
            0.97,
            1
          ],
          "fontface": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-14",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            208,
            51,
            101,
            14
          ],
          "text": "Detected ms",
          "presentation": 1,
          "presentation_rect": [
            208,
            51,
            101,
            14
          ],
          "fontsize": 10,
          "textcolor": [
            0.7,
            0.66,
            0.77,
            1
          ],
          "fontface": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-15",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            208,
            68,
            96,
            22
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            208,
            68,
            96,
            22
          ],
          "ignoreclick": 1,
          "fontsize": 10,
          "bgcolor": [
            0.12,
            0.1,
            0.17,
            1
          ],
          "textcolor": [
            0.94,
            0.94,
            0.97,
            1
          ],
          "triangle": 0,
          "format": 0
        }
      },
      {
        "box": {
          "id": "obj-16",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            208,
            93,
            104,
            15
          ],
          "text": "−1 = unavailable",
          "presentation": 1,
          "presentation_rect": [
            208,
            93,
            104,
            15
          ],
          "fontsize": 9,
          "textcolor": [
            0.7,
            0.66,
            0.77,
            1
          ],
          "fontface": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-17",
          "maxclass": "textbutton",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            208,
            113,
            96,
            20
          ],
          "outlettype": [
            "bang",
            "",
            "int"
          ],
          "text": "Scan now",
          "presentation": 1,
          "presentation_rect": [
            208,
            113,
            96,
            20
          ],
          "mode": 0,
          "outputmode": 1,
          "texton": "Scan now",
          "bgcolor": [
            0.18,
            0.16,
            0.25,
            1
          ],
          "bgoncolor": [
            0.28,
            0.4,
            0.42,
            1
          ],
          "textcolor": [
            0.94,
            0.94,
            0.97,
            1
          ],
          "fontsize": 10,
          "rounded": 4
        }
      },
      {
        "box": {
          "id": "obj-18",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            321,
            9,
            128,
            15
          ],
          "text": "MANUAL / TRIM",
          "presentation": 1,
          "presentation_rect": [
            321,
            9,
            128,
            15
          ],
          "fontsize": 10,
          "textcolor": [
            0.97,
            0.48,
            0.8,
            1
          ],
          "fontface": 1,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-19",
          "maxclass": "live.numbox",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            321,
            29,
            115,
            23
          ],
          "outlettype": [
            "",
            "float"
          ],
          "presentation": 1,
          "presentation_rect": [
            321,
            29,
            115,
            23
          ],
          "parameter_enable": 1,
          "varname": "manual",
          "fontsize": 11,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Manual offset ms",
              "parameter_shortname": "Offset",
              "parameter_type": 0,
              "parameter_mmin": -2000.0,
              "parameter_mmax": 2000.0,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                0.0
              ],
              "parameter_unitstyle": 0
            }
          }
        }
      },
      {
        "box": {
          "id": "obj-20",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            321,
            55,
            141,
            16
          ],
          "text": "Add delay (+) / reduce (−)",
          "presentation": 1,
          "presentation_rect": [
            321,
            55,
            141,
            16
          ],
          "fontsize": 9,
          "textcolor": [
            0.7,
            0.66,
            0.77,
            1
          ],
          "fontface": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-21",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            321,
            74,
            122,
            15
          ],
          "text": "Clock shift ms",
          "presentation": 1,
          "presentation_rect": [
            321,
            74,
            122,
            15
          ],
          "fontsize": 10,
          "textcolor": [
            0.7,
            0.66,
            0.77,
            1
          ],
          "fontface": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-22",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            321,
            92,
            115,
            22
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            321,
            92,
            115,
            22
          ],
          "ignoreclick": 1,
          "fontsize": 10,
          "bgcolor": [
            0.12,
            0.1,
            0.17,
            1
          ],
          "textcolor": [
            0.94,
            0.94,
            0.97,
            1
          ],
          "triangle": 0,
          "format": 0
        }
      },
      {
        "box": {
          "id": "obj-23",
          "maxclass": "live.toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            321,
            119,
            15,
            15
          ],
          "outlettype": [
            ""
          ],
          "presentation": 1,
          "presentation_rect": [
            321,
            119,
            15,
            15
          ],
          "parameter_enable": 1,
          "varname": "comp",
          "activebgoncolor": [
            0.35,
            0.91,
            0.87,
            1
          ],
          "activebgcolor": [
            0.22,
            0.19,
            0.28,
            1
          ],
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Apply clock correction",
              "parameter_shortname": "Correct",
              "parameter_type": 2,
              "parameter_enum": [
                "Off",
                "On"
              ],
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_initial_enable": 1,
              "parameter_initial": [
                1
              ]
            }
          }
        }
      },
      {
        "box": {
          "id": "obj-24",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            341,
            116,
            108,
            21
          ],
          "text": "Apply offset",
          "presentation": 1,
          "presentation_rect": [
            341,
            116,
            108,
            21
          ],
          "fontsize": 10,
          "textcolor": [
            0.94,
            0.94,
            0.97,
            1
          ],
          "fontface": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-25",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            472,
            9,
            157,
            15
          ],
          "text": "SYNC / HOST",
          "presentation": 1,
          "presentation_rect": [
            472,
            9,
            157,
            15
          ],
          "fontsize": 10,
          "textcolor": [
            0.35,
            0.91,
            0.87,
            1
          ],
          "fontface": 1,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-26",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            472,
            31,
            53,
            14
          ],
          "text": "BPM",
          "presentation": 1,
          "presentation_rect": [
            472,
            31,
            53,
            14
          ],
          "fontsize": 10,
          "textcolor": [
            0.7,
            0.66,
            0.77,
            1
          ],
          "fontface": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-27",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            534,
            29,
            91,
            21
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            534,
            29,
            91,
            21
          ],
          "ignoreclick": 1,
          "fontsize": 10,
          "bgcolor": [
            0.12,
            0.1,
            0.17,
            1
          ],
          "textcolor": [
            0.94,
            0.94,
            0.97,
            1
          ],
          "triangle": 0,
          "format": 0
        }
      },
      {
        "box": {
          "id": "obj-28",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            472,
            56,
            60,
            14
          ],
          "text": "Drift ms",
          "presentation": 1,
          "presentation_rect": [
            472,
            56,
            60,
            14
          ],
          "fontsize": 10,
          "textcolor": [
            0.7,
            0.66,
            0.77,
            1
          ],
          "fontface": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-29",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            534,
            54,
            91,
            21
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            534,
            54,
            91,
            21
          ],
          "ignoreclick": 1,
          "fontsize": 10,
          "bgcolor": [
            0.12,
            0.1,
            0.17,
            1
          ],
          "textcolor": [
            0.94,
            0.94,
            0.97,
            1
          ],
          "triangle": 0,
          "format": 0
        }
      },
      {
        "box": {
          "id": "obj-30",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            472,
            78,
            153,
            15
          ],
          "text": "VST latency (samples)",
          "presentation": 1,
          "presentation_rect": [
            472,
            78,
            153,
            15
          ],
          "fontsize": 10,
          "textcolor": [
            0.7,
            0.66,
            0.77,
            1
          ],
          "fontface": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-31",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            472,
            96,
            82,
            21
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "presentation": 1,
          "presentation_rect": [
            472,
            96,
            82,
            21
          ],
          "ignoreclick": 1,
          "fontsize": 10,
          "bgcolor": [
            0.12,
            0.1,
            0.17,
            1
          ],
          "textcolor": [
            0.94,
            0.94,
            0.97,
            1
          ],
          "triangle": 0,
          "format": 0
        }
      },
      {
        "box": {
          "id": "obj-32",
          "maxclass": "textbutton",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            558,
            96,
            67,
            21
          ],
          "outlettype": [
            "bang",
            "",
            "int"
          ],
          "text": "Query",
          "presentation": 1,
          "presentation_rect": [
            558,
            96,
            67,
            21
          ],
          "mode": 0,
          "outputmode": 1,
          "texton": "Query",
          "bgcolor": [
            0.18,
            0.16,
            0.25,
            1
          ],
          "bgoncolor": [
            0.28,
            0.4,
            0.42,
            1
          ],
          "textcolor": [
            0.94,
            0.94,
            0.97,
            1
          ],
          "fontsize": 10,
          "rounded": 4
        }
      },
      {
        "box": {
          "id": "obj-33",
          "maxclass": "textbutton",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            472,
            121,
            153,
            20
          ],
          "outlettype": [
            "bang",
            "",
            "int"
          ],
          "text": "Resync clock",
          "presentation": 1,
          "presentation_rect": [
            472,
            121,
            153,
            20
          ],
          "mode": 0,
          "outputmode": 1,
          "texton": "Resync clock",
          "bgcolor": [
            0.18,
            0.16,
            0.25,
            1
          ],
          "bgoncolor": [
            0.28,
            0.4,
            0.42,
            1
          ],
          "textcolor": [
            0.94,
            0.94,
            0.97,
            1
          ],
          "fontsize": 10,
          "rounded": 4
        }
      },
      {
        "box": {
          "id": "obj-34",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            208,
            139,
            416,
            14
          ],
          "text": "Waiting for scan",
          "presentation": 1,
          "presentation_rect": [
            208,
            139,
            416,
            14
          ],
          "fontsize": 9,
          "textcolor": [
            0.7,
            0.66,
            0.77,
            1
          ],
          "fontface": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-35",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            208,
            151,
            416,
            15
          ],
          "text": "Waiting for JavaScript READY",
          "presentation": 1,
          "presentation_rect": [
            208,
            151,
            416,
            15
          ],
          "fontsize": 9,
          "textcolor": [
            0.35,
            0.91,
            0.87,
            1
          ],
          "fontface": 0,
          "ignoreclick": 1
        }
      },
      {
        "box": {
          "id": "obj-36",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            20,
            235,
            72,
            22
          ],
          "outlettype": [
            "signal",
            "signal"
          ],
          "text": "plugin~"
        }
      },
      {
        "box": {
          "id": "obj-37",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 8,
          "patching_rect": [
            170,
            280,
            520,
            22
          ],
          "outlettype": [
            "signal",
            "signal",
            "",
            "",
            "",
            "",
            "",
            ""
          ],
          "text": "vst~ 2 2 @prefer VST3 @transport #0_syncfix @legacytransport 0 @bypass 1 @autosave 1"
        }
      },
      {
        "box": {
          "id": "obj-38",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "patching_rect": [
            20,
            335,
            142,
            22
          ],
          "outlettype": [
            "signal"
          ],
          "text": "selector~ 2 1 @ramptime 5"
        }
      },
      {
        "box": {
          "id": "obj-39",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "patching_rect": [
            175,
            335,
            142,
            22
          ],
          "outlettype": [
            "signal"
          ],
          "text": "selector~ 2 1 @ramptime 5"
        }
      },
      {
        "box": {
          "id": "obj-40",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            95,
            385,
            75,
            22
          ],
          "outlettype": [
            "signal",
            "signal"
          ],
          "text": "plugout~"
        }
      },
      {
        "box": {
          "id": "obj-41",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            330,
            235,
            55,
            22
          ],
          "outlettype": [
            "int",
            "int"
          ],
          "text": "t i i"
        }
      },
      {
        "box": {
          "id": "obj-42",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            330,
            260,
            45,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "+ 1"
        }
      },
      {
        "box": {
          "id": "obj-43",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            395,
            260,
            45,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "== 0"
        }
      },
      {
        "box": {
          "id": "obj-44",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            465,
            235,
            130,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "prepend bypass"
        }
      },
      {
        "box": {
          "id": "obj-45",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            730,
            220,
            55,
            22
          ],
          "outlettype": [
            "bang",
            "bang"
          ],
          "text": "t b b"
        }
      },
      {
        "box": {
          "id": "obj-46",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            800,
            250,
            29,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "0"
        }
      },
      {
        "box": {
          "id": "obj-47",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            730,
            250,
            50,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "plug"
        }
      },
      {
        "box": {
          "id": "obj-48",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            870,
            220,
            55,
            22
          ],
          "outlettype": [
            "bang",
            "bang"
          ],
          "text": "t b b"
        }
      },
      {
        "box": {
          "id": "obj-49",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            870,
            250,
            50,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "drop"
        }
      },
      {
        "box": {
          "id": "obj-50",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            823,
            315,
            55,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "set -1"
        }
      },
      {
        "box": {
          "id": "obj-51",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            730,
            345,
            40,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "t b"
        }
      },
      {
        "box": {
          "id": "obj-52",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            785,
            345,
            55,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "open"
        }
      },
      {
        "box": {
          "id": "obj-53",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            860,
            345,
            40,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "t b"
        }
      },
      {
        "box": {
          "id": "obj-54",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            915,
            345,
            70,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "get -10"
        }
      },
      {
        "box": {
          "id": "obj-55",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            730,
            380,
            95,
            22
          ],
          "outlettype": [
            "",
            ""
          ],
          "text": "route -10"
        }
      },
      {
        "box": {
          "id": "obj-56",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            850,
            380,
            130,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "prepend set"
        }
      },
      {
        "box": {
          "id": "obj-57",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            20,
            440,
            105,
            22
          ],
          "outlettype": [
            "bang",
            "int",
            "int"
          ],
          "text": "live.thisdevice"
        }
      },
      {
        "box": {
          "id": "obj-58",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            145,
            440,
            75,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "deferlow"
        }
      },
      {
        "box": {
          "id": "obj-59",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            245,
            440,
            75,
            22
          ],
          "outlettype": [
            "bang",
            "bang"
          ],
          "text": "t b b"
        }
      },
      {
        "box": {
          "id": "obj-60",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            325,
            440,
            35,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "0"
        }
      },
      {
        "box": {
          "id": "obj-61",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            365,
            440,
            85,
            22
          ],
          "outlettype": [
            "bang"
          ],
          "text": "delay 200"
        }
      },
      {
        "box": {
          "id": "obj-62",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            460,
            440,
            55,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "sfinit"
        }
      },
      {
        "box": {
          "id": "obj-63",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 5,
          "patching_rect": [
            530,
            480,
            110,
            22
          ],
          "outlettype": [
            "bang",
            "bang",
            "bang",
            "bang",
            "bang"
          ],
          "text": "t b b b b b"
        }
      },
      {
        "box": {
          "id": "obj-64",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            445,
            490,
            35,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "1"
        }
      },
      {
        "box": {
          "id": "obj-65",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            560,
            510,
            94,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "outputvalue"
        }
      },
      {
        "box": {
          "id": "obj-66",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            668,
            510,
            94,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "outputvalue"
        }
      },
      {
        "box": {
          "id": "obj-67",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            776,
            510,
            94,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "outputvalue"
        }
      },
      {
        "box": {
          "id": "obj-68",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            884,
            510,
            94,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "outputvalue"
        }
      },
      {
        "box": {
          "id": "obj-69",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20,
            490,
            90,
            22
          ],
          "outlettype": [
            "bang"
          ],
          "text": "qmetro 12"
        }
      },
      {
        "box": {
          "id": "obj-70",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            135,
            490,
            100,
            22
          ],
          "outlettype": [
            "bang"
          ],
          "text": "qmetro 1000"
        }
      },
      {
        "box": {
          "id": "obj-71",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            20,
            530,
            65,
            22
          ],
          "outlettype": [
            "bang",
            "bang",
            "bang"
          ],
          "text": "t b b b"
        }
      },
      {
        "box": {
          "id": "obj-72",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 9,
          "patching_rect": [
            160,
            570,
            110,
            22
          ],
          "outlettype": [
            "int",
            "int",
            "float",
            "float",
            "float",
            "list",
            "int",
            "float",
            "list"
          ],
          "text": "transport"
        }
      },
      {
        "box": {
          "id": "obj-73",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 9,
          "patching_rect": [
            420,
            570,
            340,
            22
          ],
          "outlettype": [
            "int",
            "int",
            "float",
            "float",
            "float",
            "list",
            "int",
            "float",
            "list"
          ],
          "text": "transport @name #0_syncfix @clocksource internal"
        }
      },
      {
        "box": {
          "id": "obj-74",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            20,
            570,
            55,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "step"
        }
      },
      {
        "box": {
          "id": "obj-75",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            320,
            755,
            235,
            22
          ],
          "outlettype": [
            "",
            "",
            ""
          ],
          "text": "js funkmastabuzz_syncfix_v02.js",
          "saved_object_attributes": {
            "filename": "funkmastabuzz_syncfix_v02.js",
            "parameter_enable": 0
          }
        }
      },
      {
        "box": {
          "id": "obj-76",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20,
            610,
            130,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "prepend hosttempo"
        }
      },
      {
        "box": {
          "id": "obj-77",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            160,
            610,
            130,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "prepend hostsig"
        }
      },
      {
        "box": {
          "id": "obj-78",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            300,
            610,
            130,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "prepend sfplay"
        }
      },
      {
        "box": {
          "id": "obj-79",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            440,
            610,
            130,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "prepend hostticks"
        }
      },
      {
        "box": {
          "id": "obj-80",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            600,
            610,
            130,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "prepend localticks"
        }
      },
      {
        "box": {
          "id": "obj-81",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            20,
            660,
            130,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "prepend automode"
        }
      },
      {
        "box": {
          "id": "obj-82",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            160,
            660,
            130,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "prepend adjust"
        }
      },
      {
        "box": {
          "id": "obj-83",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            300,
            660,
            130,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "prepend compensate"
        }
      },
      {
        "box": {
          "id": "obj-84",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            455,
            660,
            45,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "t b"
        }
      },
      {
        "box": {
          "id": "obj-85",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            515,
            660,
            60,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "scan"
        }
      },
      {
        "box": {
          "id": "obj-86",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            605,
            660,
            45,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "t b"
        }
      },
      {
        "box": {
          "id": "obj-87",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            665,
            660,
            60,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "resync"
        }
      },
      {
        "box": {
          "id": "obj-88",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 8,
          "patching_rect": [
            320,
            800,
            500,
            22
          ],
          "outlettype": [
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            ""
          ],
          "text": "route detected applied bpm error scanstatus clockstatus scriptready"
        }
      },
      {
        "box": {
          "id": "obj-89",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            10,
            845,
            130,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "prepend set"
        }
      },
      {
        "box": {
          "id": "obj-90",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            150,
            845,
            130,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "prepend set"
        }
      },
      {
        "box": {
          "id": "obj-91",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            290,
            845,
            130,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "prepend set"
        }
      },
      {
        "box": {
          "id": "obj-92",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            430,
            845,
            130,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "prepend set"
        }
      },
      {
        "box": {
          "id": "obj-93",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            570,
            845,
            130,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "prepend set"
        }
      },
      {
        "box": {
          "id": "obj-94",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            710,
            845,
            130,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "prepend set"
        }
      },
      {
        "box": {
          "id": "obj-95",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            875,
            475,
            60,
            22
          ],
          "outlettype": [
            ""
          ],
          "text": "set -1"
        }
      },
      {
        "box": {
          "id": "obj-96",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            20,
            885,
            800,
            42
          ],
          "text": "SyncFix experimental. This is a local clock wrapper, not a Live host patch. See README before use. Leave hosting zero-reported-latency effects for the initial test.",
          "linecount": 2
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "obj-36",
            0
          ],
          "destination": [
            "obj-38",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-36",
            0
          ],
          "destination": [
            "obj-37",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-37",
            0
          ],
          "destination": [
            "obj-38",
            2
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-38",
            0
          ],
          "destination": [
            "obj-40",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-36",
            1
          ],
          "destination": [
            "obj-39",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-36",
            1
          ],
          "destination": [
            "obj-37",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-37",
            1
          ],
          "destination": [
            "obj-39",
            2
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-39",
            0
          ],
          "destination": [
            "obj-40",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-7",
            0
          ],
          "destination": [
            "obj-41",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-41",
            1
          ],
          "destination": [
            "obj-43",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-43",
            0
          ],
          "destination": [
            "obj-44",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-44",
            0
          ],
          "destination": [
            "obj-37",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-41",
            0
          ],
          "destination": [
            "obj-42",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-42",
            0
          ],
          "destination": [
            "obj-38",
            0
          ],
          "order": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-42",
            0
          ],
          "destination": [
            "obj-39",
            0
          ],
          "order": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-5",
            1
          ],
          "destination": [
            "obj-45",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-45",
            1
          ],
          "destination": [
            "obj-46",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-46",
            0
          ],
          "destination": [
            "obj-7",
            0
          ],
          "order": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-45",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-47",
            0
          ],
          "destination": [
            "obj-37",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-10",
            1
          ],
          "destination": [
            "obj-48",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-48",
            1
          ],
          "destination": [
            "obj-46",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-48",
            0
          ],
          "destination": [
            "obj-49",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-49",
            0
          ],
          "destination": [
            "obj-37",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-46",
            0
          ],
          "destination": [
            "obj-50",
            0
          ],
          "order": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-50",
            0
          ],
          "destination": [
            "obj-31",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-6",
            1
          ],
          "destination": [
            "obj-51",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-51",
            0
          ],
          "destination": [
            "obj-52",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-52",
            0
          ],
          "destination": [
            "obj-37",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-32",
            1
          ],
          "destination": [
            "obj-53",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-53",
            0
          ],
          "destination": [
            "obj-54",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-54",
            0
          ],
          "destination": [
            "obj-37",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-37",
            3
          ],
          "destination": [
            "obj-55",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-55",
            0
          ],
          "destination": [
            "obj-56",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-56",
            0
          ],
          "destination": [
            "obj-31",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-57",
            0
          ],
          "destination": [
            "obj-58",
            0
          ],
          "order": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-58",
            0
          ],
          "destination": [
            "obj-59",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-59",
            1
          ],
          "destination": [
            "obj-60",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-59",
            0
          ],
          "destination": [
            "obj-61",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-61",
            0
          ],
          "destination": [
            "obj-62",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-63",
            4
          ],
          "destination": [
            "obj-65",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-65",
            0
          ],
          "destination": [
            "obj-12",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-63",
            3
          ],
          "destination": [
            "obj-66",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-66",
            0
          ],
          "destination": [
            "obj-19",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-63",
            2
          ],
          "destination": [
            "obj-67",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-67",
            0
          ],
          "destination": [
            "obj-23",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-63",
            1
          ],
          "destination": [
            "obj-68",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-68",
            0
          ],
          "destination": [
            "obj-7",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-63",
            0
          ],
          "destination": [
            "obj-64",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-64",
            0
          ],
          "destination": [
            "obj-69",
            0
          ],
          "order": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-64",
            0
          ],
          "destination": [
            "obj-70",
            0
          ],
          "order": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-60",
            0
          ],
          "destination": [
            "obj-69",
            0
          ],
          "order": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-60",
            0
          ],
          "destination": [
            "obj-70",
            0
          ],
          "order": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-69",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-71",
            2
          ],
          "destination": [
            "obj-73",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-71",
            1
          ],
          "destination": [
            "obj-72",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-71",
            0
          ],
          "destination": [
            "obj-74",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-74",
            0
          ],
          "destination": [
            "obj-75",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-62",
            0
          ],
          "destination": [
            "obj-75",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-75",
            0
          ],
          "destination": [
            "obj-73",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-75",
            1
          ],
          "destination": [
            "obj-73",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-72",
            4
          ],
          "destination": [
            "obj-76",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-76",
            0
          ],
          "destination": [
            "obj-75",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-72",
            5
          ],
          "destination": [
            "obj-77",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-77",
            0
          ],
          "destination": [
            "obj-75",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-72",
            6
          ],
          "destination": [
            "obj-78",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-78",
            0
          ],
          "destination": [
            "obj-75",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-72",
            7
          ],
          "destination": [
            "obj-79",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-79",
            0
          ],
          "destination": [
            "obj-75",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-73",
            7
          ],
          "destination": [
            "obj-80",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-80",
            0
          ],
          "destination": [
            "obj-75",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-12",
            0
          ],
          "destination": [
            "obj-81",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-81",
            0
          ],
          "destination": [
            "obj-75",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-19",
            0
          ],
          "destination": [
            "obj-82",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-82",
            0
          ],
          "destination": [
            "obj-75",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-23",
            0
          ],
          "destination": [
            "obj-83",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-83",
            0
          ],
          "destination": [
            "obj-75",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-17",
            1
          ],
          "destination": [
            "obj-84",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-84",
            0
          ],
          "destination": [
            "obj-85",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-85",
            0
          ],
          "destination": [
            "obj-75",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-33",
            1
          ],
          "destination": [
            "obj-86",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-86",
            0
          ],
          "destination": [
            "obj-87",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-87",
            0
          ],
          "destination": [
            "obj-75",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-70",
            0
          ],
          "destination": [
            "obj-85",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-75",
            2
          ],
          "destination": [
            "obj-88",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-88",
            6
          ],
          "destination": [
            "obj-63",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-88",
            0
          ],
          "destination": [
            "obj-89",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-89",
            0
          ],
          "destination": [
            "obj-15",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-88",
            1
          ],
          "destination": [
            "obj-90",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-90",
            0
          ],
          "destination": [
            "obj-22",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-88",
            2
          ],
          "destination": [
            "obj-91",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-91",
            0
          ],
          "destination": [
            "obj-27",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-88",
            3
          ],
          "destination": [
            "obj-92",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-92",
            0
          ],
          "destination": [
            "obj-29",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-88",
            4
          ],
          "destination": [
            "obj-93",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-93",
            0
          ],
          "destination": [
            "obj-34",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-88",
            5
          ],
          "destination": [
            "obj-94",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-94",
            0
          ],
          "destination": [
            "obj-35",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-57",
            0
          ],
          "destination": [
            "obj-95",
            0
          ],
          "order": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-95",
            0
          ],
          "destination": [
            "obj-31",
            0
          ]
        }
      }
    ],
    "parameters": {
      "obj-7": [
        "Process hosted effect",
        "Process",
        0
      ],
      "obj-12": [
        "Automatic local compensation",
        "Auto",
        0
      ],
      "obj-19": [
        "Manual offset ms",
        "Offset",
        0
      ],
      "obj-23": [
        "Apply clock correction",
        "Correct",
        0
      ],
      "parameterbanks": {},
      "inherited_shortname": 1
    },
    "latency": 0,
    "autosave": 0,
    "dependency_cache": [
      {
        "name": "funkmastabuzz_syncfix_v02.js",
        "type": "TEXT",
        "implicit": 1,
        "patcherrelativepath": "."
      }
    ]
  }
}
