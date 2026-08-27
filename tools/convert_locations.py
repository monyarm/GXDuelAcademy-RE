#!/usr/bin/env python3
"""Convert location PNGs to assembler-ready binaries."""

import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import locations, paths  # noqa: E402


def main() -> None:
    tool = os.path.join(paths.ROOT, 'tools', 'pngtobin')
    directory = os.path.join(paths.PNG_DIR, 'locations')
    for name in locations.art_names():
        png = os.path.join(directory, f'{name}.png')
        binary = os.path.join(directory, f'{name}.8bpp')
        palette = os.path.join(directory, f'{name}.gbapal')
        if (not os.path.exists(binary) or not os.path.exists(palette) or
                os.path.getmtime(png) > min(os.path.getmtime(binary),
                                            os.path.getmtime(palette))):
            subprocess.run([tool, png, '8', '64'], cwd=paths.ROOT, check=True)


if __name__ == '__main__':
    main()
