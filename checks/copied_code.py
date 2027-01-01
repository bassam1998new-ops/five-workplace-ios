#!/usr/bin/env python3
"""Finds blocks that were copied within the app's code. Run: python3 checks/copied_code.py

Tests may repeat a setup so that each one reads on its own; the app's own code may not.
"""

import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
JSCPD = "jscpd@5.4.3"


def copied_code(*folders):
    return subprocess.run(["npx", "--yes", JSCPD, "--config", ".jscpd.json", *folders],
                          cwd=ROOT, capture_output=True, text=True, check=False)


def main():
    result = copied_code("FiveWorkplace", "Packages")
    print(result.stdout, result.stderr)
    return result.returncode


if __name__ == "__main__":
    sys.exit(main())
