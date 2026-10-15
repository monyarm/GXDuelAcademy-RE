#!/usr/bin/env python3
"""Generate ai_groups_pre.S (file 0x17DFF3C) and ai_groups_post.S
(0x17E1444..0x17E15F0) from src/data/ai_groups/*.json (extracted first
when missing); see tools/gxda/ai_lists.py."""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import ai_lists, asmout, paths  # noqa: E402

if __name__ == '__main__':
    ai_lists.export()
    for name, text in ai_lists.emit().items():
        asmout.write_file(paths.generated(name), text)
