#!/usr/bin/env python3
"""Verify lossless round-trip: bin -> png -> bin.

Usage:
  python tools/roundtrip_check.py <path-to-bin-or-4bpp> <width>

The tool copies the input bin/4bpp, its .gbapal, and optional .bitcorr
into a temp directory, runs bintopng and pngtobin, then compares the
original bin and palette bytes to the regenerated outputs.
"""
from __future__ import annotations

import filecmp
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path


def main() -> int:
    if len(sys.argv) != 3:
        print("Usage: python tools/roundtrip_check.py <bin-or-4bpp> <width>")
        return 1

    bin_path = Path(sys.argv[1]).resolve()
    width = sys.argv[2]

    if not bin_path.exists():
        print(f"Input file not found: {bin_path}")
        return 1

    # Normalize names to .bin in temp.
    base_name = bin_path.stem
    pal_path = bin_path.with_suffix(".gbapal")
    bitcorr_path = bin_path.with_suffix(".bitcorr")

    if not pal_path.exists():
        print(f"Palette file not found: {pal_path}")
        return 1

    with tempfile.TemporaryDirectory() as tmpdir:
        tmpdir_path = Path(tmpdir)
        tmp_bin = tmpdir_path / f"{base_name}.bin"
        tmp_pal = tmpdir_path / f"{base_name}.gbapal"
        tmp_png = tmpdir_path / f"{base_name}.png"

        shutil.copy2(bin_path, tmp_bin)
        shutil.copy2(pal_path, tmp_pal)
        if bitcorr_path.exists():
            shutil.copy2(bitcorr_path, tmpdir_path / f"{base_name}.bitcorr")

        def run_cmd(cmd: list[str]) -> None:
            result = subprocess.run(cmd, capture_output=True, text=True)
            if result.returncode != 0:
                if result.stdout:
                    print(result.stdout, end="")
                if result.stderr:
                    print(result.stderr, end="")
                raise subprocess.CalledProcessError(result.returncode, cmd)

        run_cmd(["./tools/bintopng.nim", str(tmp_bin), str(width)])
        run_cmd(["./tools/pngtobin.nim", str(tmp_png)])
        run_cmd(["./tools/bintopng.nim", str(tmp_bin), str(width)])
        run_cmd(["./tools/pngtobin.nim", str(tmp_png)])

        # Compare original vs regenerated
        bin_same = filecmp.cmp(tmp_bin, tmpdir_path / f"{base_name}.4bpp", shallow=False)
        pal_same = filecmp.cmp(tmp_pal, tmpdir_path / f"{base_name}.gbapal", shallow=False)

        if bin_same and pal_same:
            print("Round-trip OK: bin and palette match.")
            return 0

        print("Round-trip mismatch:")
        print(f"  Bin match: {bin_same}")
        print(f"  Pal match: {pal_same}")
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
