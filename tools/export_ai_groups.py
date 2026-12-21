#!/usr/bin/env python3
"""Extract the AI card lists into committed src/data/ai_groups/<name>.json
(see tools/gxda/ai_lists.py).  Explicit reset tool; never overwrites unless
--force."""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import ai_lists  # noqa: E402

if __name__ == '__main__':
    print(f'Extracted {ai_lists.export("--force" in sys.argv)} AI card lists')
