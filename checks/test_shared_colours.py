#!/usr/bin/env python3
"""Proves that the shared colour check fails on another value and on a missing colour."""

import unittest

import shared_colours as check

THEME = """
case .butter: WPColorValue(hex: 0xF6D06A)
case .mint: WPColorValue(hex: 0xCBE9D3)
"""


class SharedColoursTest(unittest.TestCase):
    def test_same_colours_pass(self):
        self.assertEqual(check.problems_in(THEME, {"butter": "#F6D06A", "mint": "#CBE9D3"}), [])

    def test_another_value_fails(self):
        problems = check.problems_in(THEME, {"butter": "#F6D06B", "mint": "#CBE9D3"})
        self.assertEqual(problems, [f"{check.THEME}: butter is #F6D06A, all apps share #F6D06B"])

    def test_a_missing_colour_fails(self):
        self.assertEqual(check.problems_in(THEME, {"sky": "#C3D9F1"}), [f"{check.THEME}: sky is missing"])

    def test_a_colour_this_app_does_not_use_may_be_missing(self):
        self.assertEqual(check.problems_in(THEME, {"lime": "#D5E39C"}), [])


if __name__ == "__main__":
    unittest.main()
