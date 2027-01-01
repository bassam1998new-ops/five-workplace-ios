#!/usr/bin/env python3
"""Proves that each rule fails on its bad sample. Run: python3 checks/test_rules.py"""

import json
import tempfile
import unittest
from pathlib import Path

import rules
from copied_code import copied_code

SAMPLES = Path(__file__).resolve().parent / "samples"
PAGE = "Packages/WPChat/Sources/WPChat/Sample.swift"
PART = "Packages/WPDesign/Sources/WPDesign/Parts/Sample.swift"


def sample(name):
    return (SAMPLES / f"{name}.swift.sample").read_text(encoding="utf-8")


def catalog(key, **values):
    languages = {name: {"stringUnit": {"state": "translated", "value": value}} for name, value in values.items()}
    return json.dumps({"strings": {key: {"localizations": languages}}})


class RulesTest(unittest.TestCase):
    def assert_every_line_fails(self, name):
        text = sample(name)
        found = {line for line, _, _ in rules.check_text(PAGE, text)}
        self.assertEqual(found, set(range(1, len(text.splitlines()) + 1)))

    def test_unfinished_work_fails(self):
        self.assert_every_line_fails("bad/unfinished")

    def test_comments_that_do_not_say_why_fail(self):
        self.assert_every_line_fails("bad/comments")

    def test_values_typed_in_a_page_fail(self):
        self.assert_every_line_fails("bad/page")

    def test_a_tab_that_uses_another_tab_fails(self):
        self.assert_every_line_fails("bad/packages")
        self.assertEqual(rules.check_text(PAGE, "import SwiftUI\nimport WPDesign\n@testable import WPChat"), [])
        self.assertEqual(rules.check_text("FiveWorkplace/AppView.swift", "import WPWork"), [])

    def test_lint_switched_off_without_a_reason_fails(self):
        self.assert_every_line_fails("bad/lint-off")
        reason = "// swiftlint:disable:next force_unwrapping - the address is typed here and always valid"
        self.assertEqual(rules.check_text(PAGE, reason), [])

    def test_copied_code_fails(self):
        with tempfile.TemporaryDirectory() as folder:
            one, two = (Path(folder) / name for name in ("One.swift", "Two.swift"))
            one.write_text(sample("bad/copied"), encoding="utf-8")
            self.assertEqual(copied_code(folder).returncode, 0)
            two.write_text(sample("bad/copied"), encoding="utf-8")
            found = copied_code(folder)
        self.assertNotEqual(found.returncode, 0)
        self.assertIn("Found 1 clones", found.stdout)

    def test_parts_may_hold_their_own_measurements(self):
        self.assertEqual(rules.check_text(PART, sample("bad/page")), [])

    def test_good_page_passes(self):
        self.assertEqual(rules.check_text(PAGE, sample("good/page")), [])

    def test_text_without_arabic_fails(self):
        self.assertTrue(rules.check_catalog(catalog("Close", en="Close")))
        self.assertEqual(rules.check_catalog(catalog("Close", en="Close", ar="إغلاق")), [])

    def test_lost_placeholder_fails(self):
        self.assertTrue(rules.check_catalog(catalog("New: %lld", en="New: %lld", ar="جديد")))

    def test_text_outside_the_catalog_fails(self):
        keys = {"Close", "New: %lld"}
        self.assertEqual(rules.missing_texts('Text("Open")', keys), ["Open"])
        self.assertEqual(rules.missing_texts(r'Text("Close") Text("New: \(count(of: x))")', keys), [])
        self.assertEqual(rules.missing_texts('Text(verbatim: "Open")', keys), [])


if __name__ == "__main__":
    unittest.main()
