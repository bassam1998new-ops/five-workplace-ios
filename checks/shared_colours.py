#!/usr/bin/env python3
"""Fails when a soft brand colour here differs from the one all Workplace apps share. Run: python3 checks/shared_colours.py

The shared colours come from tokens.json in the web repo. Every other colour belongs to this app's own design.
"""

import json
import re
import sys
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
THEME = "Packages/WPDesign/Sources/WPDesign/Tokens/WPTokenValues.swift"
SHARED = ("https://raw.githubusercontent.com/bassam1998new-ops/the-five-workplace/main/"
          "lib/wp/design/generated/shared-colours.json")
NOT_USED_HERE = {"lime", "cloud"}


def colours_in(theme):
    """Each named colour of the theme file with every value it is given."""
    found = {}
    for names, value in re.findall(r"case ([^:]+): WPColorValue\(hex: 0x([0-9A-F]{6})\)", theme):
        for name in re.findall(r"\w+", names):
            found.setdefault(name, set()).add(value)
    return found


def problems_in(theme, shared):
    found = colours_in(theme)
    problems = []
    for name, value in shared.items():
        if name not in found:
            if name not in NOT_USED_HERE:
                problems.append(f"{THEME}: {name} is missing")
        elif found[name] != {value.lstrip("#").upper()}:
            here = ", ".join(sorted("#" + one for one in found[name]))
            problems.append(f"{THEME}: {name} is {here}, all apps share {value}")
    return problems


def main():
    with urllib.request.urlopen(SHARED, timeout=20) as answer:
        shared = json.load(answer)["colours"]
    problems = problems_in((ROOT / THEME).read_text(encoding="utf-8"), shared)
    print("\n".join(problems) or "The shared brand colours are the same")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
