#!/usr/bin/env python3
"""Rules that SwiftLint and SwiftFormat do not have. Run: python3 checks/rules.py

- unfinished work: marker words, code that only stops the app, skipped tests, filler text
- comments that do not say why (the same list as the web repo)
- colours, sizes and text styles typed in a page instead of named in WPDesign
- text without an English and an Arabic translation
- a tab that uses another tab, and a lint rule switched off without a reason

Each pattern is written so that this file does not match itself.
"""

import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TEXT_FILES = {".swift", ".py", ".sh", ".yml", ".yaml", ".xcstrings", ".plist"}
PAGE_FOLDERS = ("FiveWorkplace/", "Packages/WPShell/", "Packages/WPNow/", "Packages/WPOffice/",
                "Packages/WPChat/", "Packages/WPWork/",
                "Packages/WPAgents/")

UNFINISHED = [
    ("marker", r"\b(?:[T]ODO|[F]IXME|[X]XX|[H]ACK)\b"),
    ("stub", r"(?i)\bnot[\s_-]?[i]mplemented\b"),
    ("filler text", r"(?i)\b[l]orem\s+ipsum\b"),
]
UNFINISHED_SWIFT = [
    ("stops the app", r"\b(?:fatalError|preconditionFailure|assertionFailure)\("),
    ("skipped test", r"\b(?:XCTSkip\w*|XCTExpectFailure|withKnownIssue)\b"),
    ("skipped test", r"@(?:Test|Suite)\(.*\.(?:disabled|enabled)\("),
]
COMMENTS = [
    ("commented-out code", r"^(?:let|var|func|struct|class|enum|import|return|if|guard|for|switch)\b.*[{}()=]"),
    ("commented-out code", r"^\.?\w+(?:\.\w+)*\(.*\)$"),
    ("tells steps", r"(?i)^(?:step\s*\d+\b|now\b|first,|then\b|next,|finally\b)"),
    ("tells history", r"(?i)^(?:changed|updated|added|removed|fixed|refactored|renamed|replaced|previously)\b"),
    ("tells history", r"(?i)^(?:new|old)\s*(?:[:-]|$)"),
    ("talks to the reader", r"(?i)^(?:note:|nb:|as you can see|let's|we\s|here we|here's|you can|you'll|"
                            r"don't forget|remember to|keep in mind|please\b)"),
    ("banner", r"^[=\-*#~_/]{4,}|[=\-*#~_]{8,}|^MARK:"),
]
PAGE_VALUES = [
    ("typed colour", r"\b(?:Color|UIColor)\(|\b(?:Color|UIColor)\.(?!clear\b)\w|#colorLiteral"),
    ("typed colour", r"\.(?:foregroundStyle|foregroundColor|tint|background|fill|stroke)\(\s*\.(?:red|orange|yellow|"
                     r"green|mint|teal|cyan|blue|indigo|purple|pink|brown|white|gray|black|primary|secondary)\b"),
    ("typed text style", r"\.font\("),
    ("typed size", r"\b(?:spacing|cornerRadius|radius|lineWidth|width|height|(?:min|max|ideal)(?:Width|Height)):"
                   r"\s*-?\d*\.?\d*[1-9]"),
    ("typed size", r"\.padding\([^)]*\d"),
]
# The app puts the packages together; a package itself knows only the design.
OTHER_PACKAGE = (r"^\s*(?:@\w+\s+)*(?:(?:public|internal|private)\s+)?import\s+(?:\w+\s+)?(WP\w+)"
                 r"|\.package\(path:\s*\"\.\./(WP\w+)")
LINT_OFF = r"//\s*swiftlint:disable(?!.*\s-\s+\w+)"
LITERAL = r'\bText\(\s*"((?:[^"\\]|\\.)*)"'
PLACEHOLDER = r"%(?:\d+\$)?(?:lld|@|lf|d)"


def comment_of(line):
    """The text of a plain comment. Doc comments describe an interface and are not judged."""
    found = re.match(r"^(?:[^\"]|\"(?:[^\"\\]|\\.)*\")*?(?<![:/])//(?!/)\s?(.*)$", line)
    return found.group(1).strip() if found else None


def foreign_package(path, line):
    """Whether a line of a package uses a package other than itself and the design."""
    found = re.search(OTHER_PACKAGE, line)
    own = module_of(path).removeprefix("Packages/")
    return path.startswith("Packages/") and found and (found.group(1) or found.group(2)) not in {own, "WPDesign"}


def check_text(path, text):
    """Every finding in one file as (line number, rule, line)."""
    findings = []
    is_swift = path.endswith(".swift")
    patterns = UNFINISHED + (UNFINISHED_SWIFT if is_swift else [])
    if is_swift and path.startswith(PAGE_FOLDERS):
        patterns = patterns + PAGE_VALUES
    for number, line in enumerate(text.splitlines(), 1):
        findings += [(number, rule, line.strip()) for rule, pattern in patterns if re.search(pattern, line)]
        if is_swift and foreign_package(path, line):
            findings.append((number, "tab uses another tab", line.strip()))
        if is_swift and re.search(LINT_OFF, line):
            findings.append((number, "lint off without a reason", line.strip()))
        comment = comment_of(line) if is_swift else None
        if comment and not comment.startswith(("swift-tools-version", "swiftlint:disable")):
            findings += [(number, rule, line.strip()) for rule, pattern in COMMENTS if re.search(pattern, comment)]
    return findings


def check_catalog(text):
    """Every text of a catalog that lacks a language or a placeholder."""
    problems = []
    for key, entry in json.loads(text)["strings"].items():
        for language in ("en", "ar"):
            unit = entry.get("localizations", {}).get(language, {}).get("stringUnit", {})
            if unit.get("state") != "translated" or not unit.get("value"):
                problems.append(f"{key!r} has no {language} text")
            elif len(re.findall(PLACEHOLDER, unit["value"])) != len(re.findall(PLACEHOLDER, key)):
                problems.append(f"{key!r} has other placeholders in {language}")
    return problems


def missing_texts(swift_text, keys):
    """Texts in the code that no catalog holds."""
    missing = []
    for literal in re.findall(LITERAL, swift_text):
        pieces = re.split(r"\\\((?:[^()]|\([^()]*\))*\)", literal)
        pattern = PLACEHOLDER.join(re.escape(piece) for piece in pieces)
        if not any(re.fullmatch(pattern, key) for key in keys):
            missing.append(literal)
    return missing


def tracked_files():
    listed = subprocess.run(["git", "ls-files", "-z", "--cached", "--others", "--exclude-standard"],
                            cwd=ROOT, check=True, capture_output=True, text=True).stdout
    return [name for name in listed.split("\0")
            if name and Path(name).suffix in TEXT_FILES and not name.startswith("checks/samples/")]


def module_of(path):
    parts = path.split("/")
    return "/".join(parts[:2]) if parts[0] == "Packages" else parts[0]


def main():
    problems = []
    texts = {name: (ROOT / name).read_text(encoding="utf-8") for name in tracked_files() if (ROOT / name).exists()}
    keys = {}
    for name, text in texts.items():
        problems += [f"{name}:{line}: {rule}: {found}" for line, rule, found in check_text(name, text)]
        if name.endswith(".xcstrings"):
            problems += [f"{name}: {found}" for found in check_catalog(text)]
            keys.setdefault(module_of(name), set()).update(json.loads(text)["strings"])
    swift = {name: text for name, text in texts.items() if name.endswith(".swift")}
    for name, text in swift.items():
        problems += [f"{name}: no translation for {found!r}"
                     for found in missing_texts(text, keys.get(module_of(name), set()))]
    if not swift or not keys:
        problems.append("nothing was checked: no Swift file or no text catalog was found")
    print("\n".join(problems) or f"{len(texts)} files checked, no problems")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
