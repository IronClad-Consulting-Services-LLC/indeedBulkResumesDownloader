#!/usr/bin/env python3
"""Build a standalone executable with PyInstaller."""

from __future__ import annotations

import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
SPEC = ROOT / "indeed_downloader.spec"


def main() -> int:
    cmd = [
        sys.executable,
        "-m",
        "PyInstaller",
        "--clean",
        "--noconfirm",
        str(SPEC),
    ]
    print("Running:", " ".join(cmd))
    subprocess.check_call(cmd, cwd=ROOT)
    dist = ROOT / "dist"
    print(f"\nBuild complete. Output in: {dist}")
    for path in sorted(dist.glob("IndeedCVDownloader*")):
        print(f"  - {path.name}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
