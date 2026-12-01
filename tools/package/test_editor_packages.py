# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
"""The TextMate bundle and the Sublime Text package for cue scripts (package/Jamoma/misc/editors) say what is true of this Jamoma.

The snippets of both editors are the same, name only attributes and choices that the library has, and both syntax definitions use the same
patterns, which are tried here on the demo script.
"""

import pathlib
import plistlib
import re
import unittest
import xml.etree.ElementTree

ROOT = pathlib.Path(__file__).resolve().parents[2]
EDITORS = ROOT / "package/Jamoma/misc/editors"
TEXTMATE = EDITORS / "textmate/Jamoma.tmbundle"
SUBLIME = EDITORS / "sublime/Jamoma"
DEMO = ROOT / "package/Jamoma/patchers/models/data/cue_script/cue_script.demo.cuescript.txt"
GRAMMAR = TEXTMATE / "Syntaxes/Cue script.tmLanguage"
SCOPE = "source.osc-jamoma"
PRESET_GRAMMAR = TEXTMATE / "Syntaxes/Presets.tmLanguage"
PRESET_SUBLIME = SUBLIME / "Presets.sublime-syntax"


def source(path):
    return (ROOT / path).read_text(encoding="utf-8")


def quoted(text):
    return re.findall(r'"([^"]*)"', text)


def attribute_names():
    body = re.search(r"Data::attribute_names\(\)\s*\{[^{]*\{(.*?)\};", source("core/src/data.cpp"), re.S).group(1)
    return set(quoted(body))


def choices(attribute):
    """The values the inspector offers for an attribute (core/src/inspector.cpp, core/src/function_library.cpp, core/src/dataspace.cpp)."""
    inspector = source("core/src/inspector.cpp")
    if attribute == "dataspace":
        return set(quoted(re.search(r"Dataspace::names\(\) \{ return \{(.*?)\}; \}", source("core/src/dataspace.cpp")).group(1)))
    if attribute == "ramp/function":
        library = source("core/src/function_library.cpp")
        plain = quoted(re.search(r"std::vector<std::string> names\{(.*?)\};", library).group(1))
        families = quoted(re.search(r"for \(const char\* family : \{(.*?)\}\)", library).group(1))
        kinds = quoted(re.search(r"for \(const char\* kind : \{(.*?)\}\)", library).group(1))
        return {"none"} | set(plain) | {kind + family for family in families for kind in kinds}
    block = re.search(r'attribute == "%s"\) \{\s*return \{(.*?)\};' % re.escape(attribute), inspector, re.S).group(1)
    return set(quoted(block))


def ramp_settings():
    """The names of the settings of the ramp functions (parameter_names in core/src/function_library.cpp)."""
    lists = re.findall(r"parameter_names\(\) const override \{ return \{(.*?)\}; \}", source("core/src/function_library.cpp"))
    return {name for one in lists for name in quoted(one)}


def textmate_snippets():
    out = {}
    for path in sorted((TEXTMATE / "Snippets").glob("*.tmSnippet")):
        entry = plistlib.loads(path.read_bytes())
        out[entry["tabTrigger"]] = entry
    return out


def sublime_snippets():
    out = {}
    for path in sorted(SUBLIME.glob("*.sublime-snippet")):
        node = xml.etree.ElementTree.fromstring(path.read_text(encoding="utf-8"))
        entry = {child.tag: child.text for child in node}
        out[entry["tabTrigger"]] = entry
    return out


def plain(content):
    """A snippet's text with its fields replaced by what they hold."""
    return re.sub(r"\$\{\d+:([^}]*)\}|\$\d+", lambda m: m.group(1) or "", content)


def listed(content):
    """The names a comment line `# One of: a, b` offers, over all such lines."""
    names = []
    for line in re.findall(r"^#\s*(?:One of|Also):(.*)$", content, re.M):
        names += [name.strip() for name in line.split(",") if name.strip()]
    return names


def tokens(line, grammar=GRAMMAR):
    """The scopes of a line as a TextMate grammar of `match` rules gives them: the earliest match wins, of equals the first rule."""
    rules = plistlib.loads(grammar.read_bytes())["patterns"]
    found, at = [], 0
    while at < len(line):
        best = None
        for rule in rules:
            match = re.compile(rule["match"]).search(line, at)
            if match and (best is None or match.start() < best[0].start()):
                best = (match, rule)
        if best is None:
            break
        match, rule = best
        if "name" in rule:
            found.append((match.group(0), rule["name"]))
        for group, capture in sorted(rule.get("captures", {}).items()):
            found.append((match.group(int(group)), capture["name"]))
        at = max(match.end(), at + 1)
    return found


class SnippetTests(unittest.TestCase):
    def test_both_editors_have_the_same_snippets(self):
        textmate, sublime = textmate_snippets(), sublime_snippets()
        self.assertTrue(textmate)
        self.assertEqual({k: v["content"] for k, v in textmate.items()}, {k: v["content"] for k, v in sublime.items()})

    def test_snippets_work_only_in_cue_scripts(self):
        for entry in list(textmate_snippets().values()) + list(sublime_snippets().values()):
            self.assertEqual(entry.get("scope"), SCOPE, entry["tabTrigger"])

    def test_every_attribute_a_snippet_names_exists(self):
        """Snippets of attributes are typed after `address:`, so they write the name alone (no slash)."""
        known = attribute_names() | ramp_settings()
        self.assertIn("ramp/function", known)
        words = ("cue", "end", "wait", "ramp")  # snippets that write something else than an attribute
        named = {}
        for trigger, entry in textmate_snippets().items():
            if trigger not in words:
                named[trigger] = plain(entry["content"]).splitlines()[0].split()[0]
        self.assertTrue(named)
        self.assertEqual({k: v for k, v in named.items() if v not in known}, {})

    def test_nothing_in_the_package_writes_an_attribute_the_deprecated_way(self):
        old = re.compile(r"[A-Za-z0-9_~.*\]}]:/(?:%s)(?![A-Za-z])" % "|".join(map(re.escape, attribute_names())))
        found = []
        for path in sorted((ROOT / "package/Jamoma").rglob("*")):
            if path.suffix in (".maxpat", ".maxhelp", ".txt", ".md", ".xml", ".js", ".sublime-snippet", ".tmSnippet"):
                text = path.read_text(encoding="utf-8", errors="replace")
                found += [f"{path.name}: {line.strip()[:80]}" for line in text.splitlines() if old.search(line)]
        self.assertEqual(found, [])

    def test_there_is_a_snippet_for_every_setting_of_a_ramp_function(self):
        written = {plain(entry["content"]).split()[0] for entry in textmate_snippets().values()}
        # curveList, the points of the freehand function, is written by hand as it always was
        self.assertEqual(ramp_settings() - written, {"curveList"})
        self.assertEqual(sorted(listed(textmate_snippets()["sym"]["content"])), ["axis", "none", "point"])

    def test_the_choices_a_snippet_lists_are_the_librarys(self):
        snippets = textmate_snippets()
        for trigger, attribute in (("type", "type"), ("clip", "clipmode"), ("drive", "ramp/drive"), ("data", "dataspace"),
                                   ("func", "ramp/function")):
            offered = choices(attribute)
            if attribute == "ramp/drive":
                offered -= {"external"}  # the inspector lists it; no ramp runs with it, so a script must not be offered it
            self.assertEqual(sorted(listed(snippets[trigger]["content"])), sorted(offered), trigger)

    def test_file_names_can_be_checked_out_on_windows(self):
        bad = [p.name for p in EDITORS.rglob("*") if re.search(r'[:<>"|?*]', p.name)]
        self.assertEqual(bad, [])


class NameTests(unittest.TestCase):
    def test_sublime_text_shows_jamoma_with_cue_script_and_presets(self):
        # the menu takes its first level from the folder of the package, the second from the names of the syntaxes
        self.assertEqual(SUBLIME.name, "Jamoma")
        names = [re.search(r"^name: (.*)$", p.read_text(encoding="utf-8"), re.M).group(1) for p in sorted(SUBLIME.glob("*.sublime-syntax"))]
        self.assertEqual(names, ["Cue script", "Presets"])

    def test_textmate_names_the_bundle_jamoma_and_the_languages_after_it(self):
        # TextMate has one flat list of languages, so each name says that it is Jamoma's
        self.assertEqual(TEXTMATE.name, "Jamoma.tmbundle")
        self.assertEqual(plistlib.loads((TEXTMATE / "info.plist").read_bytes())["name"], "Jamoma")
        names = [plistlib.loads(p.read_bytes())["name"] for p in sorted((TEXTMATE / "Syntaxes").glob("*.tmLanguage"))]
        self.assertEqual(names, ["Jamoma: Cue script", "Jamoma: Presets"])


class SyntaxTests(unittest.TestCase):
    def test_the_demo_script_is_named_so_that_the_editors_know_it_and_the_patchers_read_it(self):
        named = []
        for suffix in ("maxpat", "maxhelp"):
            patcher = DEMO.parent / f"cue_script.model.{suffix}"
            named += re.findall(r'"script/read (cue_script[^"]*)"', patcher.read_text(encoding="utf-8"))
        self.assertEqual(named, [DEMO.name, DEMO.name])
        self.assertTrue(DEMO.is_file())
        self.assertTrue(DEMO.name.endswith(".cuescript.txt"))

    def test_both_editors_use_the_same_patterns(self):
        textmate = [rule["match"] for rule in plistlib.loads(GRAMMAR.read_bytes())["patterns"]]
        sublime = (SUBLIME / "Cue script.sublime-syntax").read_text(encoding="utf-8")
        self.assertEqual([m.replace("''", "'") for m in re.findall(r"^\s*- match: '(.*)'$", sublime, re.M)], textmate)

    def test_both_editors_know_a_script_by_its_name(self):
        textmate = plistlib.loads(GRAMMAR.read_bytes())["fileTypes"]
        sublime = (SUBLIME / "Cue script.sublime-syntax").read_text(encoding="utf-8")
        listed_names = re.search(r"^file_extensions:\n((?:  - .*\n)+)", sublime, re.M).group(1)
        self.assertEqual(textmate, ["cuescript.txt", "cuescript"])
        self.assertEqual(re.findall(r"  - (.*)", listed_names), textmate)

    def test_both_editors_know_a_script_by_its_first_line(self):
        textmate = plistlib.loads(GRAMMAR.read_bytes())["firstLineMatch"]
        sublime = (SUBLIME / "Cue script.sublime-syntax").read_text(encoding="utf-8")
        self.assertEqual(re.search(r"^first_line_match: '(.*)'$", sublime, re.M).group(1), textmate)
        for line in ("# OSC for Jamoma", "#OSC for Jamoma", "## OSC for Jamoma, a piece"):
            self.assertRegex(line, textmate)
        for line in ("# Notes on OSC", "CUE a", "/a 1 # OSC for Jamoma", "##############################"):
            self.assertNotRegex(line, textmate)

    def test_a_cue_and_a_wait(self):
        self.assertEqual(tokens("CUE sweep # (fold)"), [("CUE", "keyword.control.cue.osc-jamoma"),
                                                       ("sweep", "entity.name.function.cue.osc-jamoma"),
                                                       ("# (fold)", "comment.line.number-sign.osc-jamoma")])
        self.assertEqual(tokens("\tWAIT 6000"), [("WAIT", "keyword.control.wait.osc-jamoma"), ("6000", "constant.numeric.osc-jamoma")])

    def test_an_address_with_an_attribute_and_a_ramp(self):
        self.assertEqual(tokens("/a/gain~.1 0.5 linear ramp 2000"), [
            ("/a/gain~.1", "variable.other.address.osc-jamoma"), ("0.5", "constant.numeric.osc-jamoma"),
            ("ramp", "keyword.operator.ramp.osc-jamoma"), ("2000", "constant.numeric.osc-jamoma")])
        self.assertEqual(tokens("/a/gain:ramp/function easeInOutSine"), [
            ("/a/gain", "variable.other.address.osc-jamoma"), (":ramp/function", "entity.other.attribute-name.osc-jamoma")])

    def test_words_inside_other_words_are_left_alone(self):
        self.assertEqual(tokens("/global/ramp/CUE/WAIT cramped"), [("/global/ramp/CUE/WAIT", "variable.other.address.osc-jamoma")])

    def test_a_number_sign_inside_quotes_is_text(self):
        self.assertEqual(tokens('/a "b # c" # d'), [("/a", "variable.other.address.osc-jamoma"),
                                                    ('"b # c"', "string.quoted.double.osc-jamoma"),
                                                    ("# d", "comment.line.number-sign.osc-jamoma")])

    def test_every_line_of_the_demo_script_starts_with_something_known(self):
        wanted = ("keyword.control.cue", "keyword.control.wait", "variable.other.address", "comment.line")
        unknown = []
        for line in DEMO.read_text(encoding="utf-8").splitlines():
            if line.strip():
                found = tokens(line)
                if not found or not found[0][1].startswith(wanted) or not line.strip().startswith(found[0][0].strip()):
                    unknown.append(line)
        self.assertEqual([x for x in unknown if x.strip().startswith(("CUE", "WAIT", "/", "#"))], [])

    def test_both_editors_list_cues_and_presets_as_symbols(self):
        for folder in (TEXTMATE / "Preferences", SUBLIME):
            entries = [plistlib.loads(p.read_bytes()) for p in sorted(folder.glob("*.tmPreferences"))]
            self.assertEqual([(e["scope"], e["settings"]["showInSymbolList"]) for e in entries],
                             [("entity.name.function.cue.osc-jamoma", 1), ("entity.name.function.preset.jamoma-presets", 1)])


class PresetSyntaxTests(unittest.TestCase):
    def found(self, line):
        return [(text, scope.removesuffix(".jamoma-presets")) for text, scope in tokens(line, PRESET_GRAMMAR)]

    def test_both_editors_use_the_same_settings(self):
        textmate = plistlib.loads(PRESET_GRAMMAR.read_bytes())
        sublime = PRESET_SUBLIME.read_text(encoding="utf-8")
        self.assertEqual(textmate["fileTypes"], ["presets.txt"])
        self.assertIn("file_extensions:\n  - presets.txt\n", sublime)
        self.assertEqual(textmate["scopeName"], "source.jamoma-presets")
        self.assertIn("scope: source.jamoma-presets\n", sublime)
        self.assertEqual([m.replace("''", "'") for m in re.findall(r"^\s*- match: '(.*)'$", sublime, re.M)],
                         [rule["match"] for rule in textmate["patterns"]])
        self.assertIn(textmate["uuid"], plistlib.loads((TEXTMATE / "info.plist").read_bytes())["ordering"])

    def test_a_preset_and_its_description(self):
        self.assertEqual(self.found('- preset "A \\"loud\\" one"'), [
            ("-", "punctuation.definition.flag"), ("preset", "keyword.control.preset"),
            ('"A \\"loud\\" one"', "entity.name.function.preset")])
        self.assertEqual(self.found('- description "x # y"'), [
            ("-", "punctuation.definition.flag"), ("description", "keyword.other.flag"), ('"x # y"', "string.quoted.double")])

    def test_a_line_of_a_preset(self):
        self.assertEqual(self.found("   audio/gain -6.500000"), [
            ("audio/gain", "variable.other.address"), ("-6.500000", "constant.numeric")])
        self.assertEqual(self.found("bands.1/type:ramp/function lowpass"), [
            ("bands.1/type", "variable.other.address"), (":ramp/function", "entity.other.attribute-name")])
        self.assertEqual(self.found('   # "edit a comment"'), [('   # "edit a comment"', "comment.line.number-sign")])

    def test_wait_which_a_preset_cannot_hold_stands_out(self):
        self.assertEqual(self.found("WAIT 100")[0], ("WAIT", "invalid.illegal.wait"))

    def test_every_line_of_the_packages_preset_files_is_recognised(self):
        files = sorted((ROOT / "package/Jamoma").rglob("*.presets.txt"))
        self.assertTrue(files)
        wanted = ("punctuation.definition.flag", "variable.other.address", "comment.line")
        unknown = []
        for path in files:
            for line in path.read_text(encoding="utf-8").splitlines():
                found = self.found(line)
                if line.strip() and not (found and found[0][1].startswith(wanted)):
                    unknown.append(f"{path.name}: {line}")
        self.assertEqual(unknown, [])


if __name__ == "__main__":
    unittest.main()
