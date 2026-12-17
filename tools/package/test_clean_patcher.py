# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""Tests for clean_patcher.py: imported patchers use the default colours, Arial, and no font size 13."""

import unittest

import clean_patcher as cp


def box(maxclass="newobj", text=None, **keys):
    """A box entry."""
    b = {"id": "obj-1", "maxclass": maxclass, **keys}
    if text is not None:
        b["text"] = text
    return {"box": b}


def cleaned(*boxes, **patcher_keys):
    """A patcher with these boxes, cleaned."""
    p = {"boxes": list(boxes), "lines": [], **patcher_keys}
    cp.clean(p)
    return p


class HelpFontSizeTests(unittest.TestCase):
    def test_help_patchers_get_12_for_a_default_size_of_10_also_in_subpatchers(self):
        inner = {"boxes": [], "lines": [], "default_fontsize": 10.0}
        p = {"boxes": [box("newobj", "p sub", patcher=inner)], "lines": [], "default_fontsize": 10.0}
        cp.clean(p, help_patcher=True)
        self.assertEqual((p["default_fontsize"], inner["default_fontsize"]), (12.0, 12.0))

    def test_other_patchers_get_12_for_a_default_size_of_10_or_11_too(self):
        self.assertEqual(cleaned(default_fontsize=10.0)["default_fontsize"], 12.0)
        self.assertEqual(cleaned(default_fontsize=11.0)["default_fontsize"], 12.0)


def tab(text, x, *boxes):
    """A subpatcher entry shown as a tab at x."""
    inner = {"boxes": list(boxes), "lines": [], "showontab": 1}
    return box("newobj", text, patcher=inner, patching_rect=[x, 100.0, 50.0, 22.0])


def headers(patcher):
    """(script, argument) of every header in a patcher."""
    return [(e["box"]["filename"], e["box"]["jsarguments"][0]) for e in patcher["boxes"] if e["box"]["maxclass"] == "jsui"]


def old_header(**keys):
    """The bpatcher header of the old help patchers."""
    return box("bpatcher", name="j.maxhelpui.maxpat", patching_rect=[0.0, 0.0, 600.0, 70.0], **keys)


class HeaderTests(unittest.TestCase):
    def test_a_help_patcher_without_tabs_gets_helpdetails_for_the_old_header(self):
        p = {"boxes": [old_header()], "lines": []}
        cp.clean(p, help_patcher=True, help_name="a.model")
        self.assertEqual(headers(p), [("helpdetails.js", "a.model")])

    def test_the_leftmost_tab_gets_helpdetails_and_the_others_helpname_but_not_the_question_mark(self):
        p = {"boxes": [tab("p ?", 300.0), tab("p More", 100.0, old_header()), tab("p Basic", 10.0, old_header())], "lines": []}
        cp.clean(p, help_patcher=True, help_name="j.x")
        inner = {e["box"]["text"]: e["box"]["patcher"] for e in p["boxes"]}
        self.assertEqual(headers(inner["p Basic"]), [("helpdetails.js", "j.x")])
        self.assertEqual(headers(inner["p More"]), [("helpname.js", "j.x")])
        self.assertEqual(headers(inner["p ?"]), [])
        self.assertEqual(headers(p), [])

    def test_wrong_and_extra_headers_are_put_right(self):
        details = box("jsui", filename="helpdetails.js", jsarguments=["j.x"], patching_rect=[10.0, 10.0, 500.0, 100.0])
        stray = box("jsui", filename="helpname.js", jsarguments=["hi"], patching_rect=[10.0, 10.0, 50.0, 58.0])
        stray["box"]["id"] = "obj-2"
        p = {"boxes": [tab("p Basic", 10.0, old_header(), stray), tab("p More", 100.0, details)], "lines": []}
        cp.clean(p, help_patcher=True, help_name="j.x")
        self.assertEqual(headers(p["boxes"][0]["box"]["patcher"]), [("helpdetails.js", "j.x")])
        self.assertEqual(headers(p["boxes"][1]["box"]["patcher"]), [("helpname.js", "j.x")])

    def test_a_pane_without_header_gets_one_and_its_content_moves_below_it(self):
        comment = box("comment", "here", patching_rect=[20.0, 30.0, 100.0, 20.0])
        comment["box"]["id"] = "obj-5"
        more = tab("p More", 100.0, comment)
        more["box"]["patcher"]["lines"] = [{"patchline": {"source": ["obj-5", 0], "destination": ["obj-5", 0], "midpoints": [1.0, 40.0]}}]
        p = {"boxes": [tab("p Basic", 10.0), more], "lines": []}
        cp.clean(p, help_patcher=True, help_name="j.x")
        pane = more["box"]["patcher"]
        self.assertEqual(headers(pane), [("helpname.js", "j.x")])
        self.assertEqual(comment["box"]["patching_rect"], [20.0, 75.0, 100.0, 20.0])
        self.assertEqual(pane["lines"][0]["patchline"]["midpoints"], [1.0, 85.0])
        self.assertEqual(len({e["box"]["id"] for e in pane["boxes"]}), len(pane["boxes"]))

    def test_the_old_header_leaves_the_dependency_list(self):
        p = {"boxes": [old_header()], "lines": [], "dependency_cache": [{"name": "j.maxhelpui.maxpat"}, {"name": "j.maxhelpuiResize.js"}, {"name": "j.x.mxo"}]}
        cp.clean(p, help_patcher=True, help_name="j.x")
        self.assertEqual(p["dependency_cache"], [{"name": "j.x.mxo"}])


class ModuleNameTests(unittest.TestCase):
    def test_a_bpatcher_of_an_old_jmod_name_loads_the_module(self):
        p = cleaned(box("bpatcher", name="jmod.filter~.maxpat", args=["f"]), dependency_cache=[{"name": "jmod.filter~.maxpat"}, {"name": "j.x.mxo"}])
        self.assertEqual(p["boxes"][0]["box"]["name"], "filter~.module.maxpat")
        self.assertEqual([d["name"] for d in p["dependency_cache"]], ["filter~.module.maxpat", "j.x.mxo"])

    def test_an_object_of_an_old_jmod_name_becomes_the_module_also_in_subpatchers(self):
        inner = {"boxes": [box("newobj", "jmod.degrade~ crush @x 1")], "lines": []}
        p = cleaned(box("newobj", "p sub", patcher=inner))
        self.assertEqual(inner["boxes"][0]["box"]["text"], "degrade~.module crush @x 1")

    def test_a_name_that_already_ends_with_module_is_not_doubled(self):
        p = cleaned(box("bpatcher", name="jmod.qmetro.module.maxpat"))
        self.assertEqual(p["boxes"][0]["box"]["name"], "qmetro.module.maxpat")

    def test_other_texts_stay(self):
        p = cleaned(box("comment", "jmod.filter~ was its name"), box("newobj", "print jmod.x"))
        self.assertEqual([e["box"]["text"] for e in p["boxes"]], ["jmod.filter~ was its name", "print jmod.x"])


class ColourTests(unittest.TestCase):
    def test_comments_objects_messages_and_panels_lose_their_colours(self):
        c = [1.0, 0.0, 0.0, 1.0]
        p = cleaned(box("comment", "x", textcolor=c, bgcolor=c), box("newobj", "print", color=c, textcolor=c, bgcolor=c),
                    box("message", "y", bgcolor=c, bgcolor2=c, bgfillcolor_type="gradient", bgfillcolor_color1=c, bgfillcolor_angle=270.0,
                        bgfillcolor_autogradient=0, bgfillcolor_proportion=0.4),
                    box("panel", bgcolor=c, bordercolor=c), box("textbutton", "z", textovercolor=c, usebgoncolor=1, usetextovercolor=1, bgoncolor=c))
        for e in p["boxes"]:
            self.assertEqual([k for k in e["box"] if "color" in k], [], e["box"])

    def test_jamoma_objects_lose_their_colours_too(self):
        c = [0.1, 0.2, 0.3, 1.0]
        p = cleaned(box("newobj", "j.parameter a", color=c), box("j.meter~", bgcolor=c, headercolor=c),
                    box("bpatcher", name="j.maxhelpui.maxpat", bgcolor=c))
        for e in p["boxes"]:
            self.assertEqual([k for k in e["box"] if "color" in k], [], e["box"])

    def test_patch_cords_keep_their_colours(self):
        c = [0.9, 0.5, 0.0, 0.9]
        p = {"boxes": [], "lines": [{"patchline": {"source": ["a", 0], "destination": ["b", 0], "color": c}}]}
        cp.clean(p)
        self.assertEqual(p["lines"][0]["patchline"]["color"], c)

    def test_filter_graphs_keep_their_colours(self):
        c = [0.1, 0.1, 0.1, 0.0]
        p = cleaned(box("filtergraph~", bgcolor=c, curvecolor=c))
        self.assertEqual((p["boxes"][0]["box"]["bgcolor"], p["boxes"][0]["box"]["curvecolor"]), (c, c))

    def test_textsliders_get_the_default_colours(self):
        c = [0.6, 0.0, 0.4, 0.7]
        p = cleaned(box("j.textslider", bordercolor=c, knobcolor=c, range=[0.0, 127.0]))
        self.assertEqual(p["boxes"][0]["box"], {"id": "obj-1", "maxclass": "j.textslider", "range": [0.0, 127.0]})

    def test_panels_of_models_get_the_default_colours(self):
        c = [0.93, 0.93, 0.93, 1.0]
        p = cleaned(box("j.ui", bgcolor=c, headercolor=c, textcolor=c, bordercolor=c, highlightcolor=c, background=1))
        self.assertEqual(p["boxes"][0]["box"], {"id": "obj-1", "maxclass": "j.ui", "background": 1})

    def test_patcher_backgrounds_become_the_default_also_in_subpatchers(self):
        c = [0.5, 0.5, 0.5, 1.0]
        inner = {"boxes": [box("comment", "in", textcolor=c)], "lines": [], "bgcolor": c, "editing_bgcolor": c}
        p = cleaned(box("newobj", "p sub", patcher=inner), bgcolor=c, editing_bgcolor=c, default_bgcolor=c)
        self.assertEqual([k for k in p if "color" in k], [])
        self.assertEqual([k for k in inner if "color" in k], [])
        self.assertNotIn("textcolor", inner["boxes"][0]["box"])

    def test_nothing_else_changes(self):
        p = cleaned(box("comment", "x", linecount=2, patching_rect=[1, 2, 3, 4]))
        self.assertEqual(p["boxes"][0]["box"], {"id": "obj-1", "maxclass": "comment", "text": "x", "linecount": 2, "patching_rect": [1, 2, 3, 4]})


class FontTests(unittest.TestCase):
    def test_all_fonts_become_arial_also_on_jamoma_objects(self):
        p = cleaned(box("comment", "x", fontname="Lato Regular"), box("newobj", "j.model m", fontname="Verdana"), default_fontname="Helvetica Neue")
        self.assertEqual([e["box"]["fontname"] for e in p["boxes"]], ["Arial", "Arial"])
        self.assertEqual(p["default_fontname"], "Arial")

    def test_bold_font_variants_become_arial_bold(self):
        p = cleaned(box("comment", "x", fontname="Lato Black"), box("comment", "y", fontname="Arial Bold"), box("comment", "z", fontname="Helvetica Neue Bold"),
                    box("comment", "w", fontname="Lato Heavy"))
        for e in p["boxes"]:
            self.assertEqual((e["box"]["fontname"], e["box"]["fontface"]), ("Arial", 1))

    def test_sizes_10_and_11_become_12_in_text_boxes_and_the_default(self):
        p = cleaned(box("newobj", "a", fontsize=10.0), box("message", "b", fontsize=11.0), box("comment", "c", fontsize=10.0),
                    box("number", fontsize=10.0), box("flonum", fontsize=11.0), box("umenu", fontsize=10.0), default_fontsize=10.0)
        self.assertEqual([e["box"]["fontsize"] for e in p["boxes"]], [12.0] * 6)
        self.assertEqual(p["default_fontsize"], 12.0)

    def test_sizes_of_other_boxes_stay(self):
        p = cleaned(box("textbutton", fontsize=10.0), box("j.ui", fontsize=10.0))
        self.assertEqual([e["box"]["fontsize"] for e in p["boxes"]], [10.0, 10.0])

    def test_size_13_becomes_12_and_other_sizes_stay(self):
        p = cleaned(box("comment", "a", fontsize=13.0), box("comment", "b", fontsize=13), box("comment", "c", fontsize=18.0), default_fontsize=13.0)
        self.assertEqual([e["box"]["fontsize"] for e in p["boxes"]], [12.0, 12.0, 18.0])
        self.assertEqual(p["default_fontsize"], 12.0)


if __name__ == "__main__":
    unittest.main()
