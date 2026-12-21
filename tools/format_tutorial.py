#!/usr/bin/env python3
"""Generate tutorial.S (file 0x17EFDBC..0x17F0BB4) from
src/data/tutorial.json; layout in export_tutorial.py.  Labels:
tutorial_hand_positions, tutorial_script_<k>, tutorial_scripts (pointer
table), tutorial_cards."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, paths  # noqa: E402
from gxda.events import enums  # noqa: E402

from export_tutorial import OPS, OUT as JSON  # noqa: E402


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        d = json.load(f)
    card = enums()['card_ordinal'][1]
    w = cdata.CData().label('tutorial_hand_positions')
    for mode, x, y in d['hand_positions']:
        w.words32([mode]).hwords16([x, y])
    for k, script in enumerate(d['scripts']):
        w.label(f'tutorial_script_{k}')
        for op, *args in script:
            a, b, c = (args + [0, 0, 0])[:3]
            w.bytes([OPS.index(op), 0]).hwords16([a, b, c])
    labels = [f'tutorial_script_{k}' for k in range(len(d['scripts']))]
    w.label('tutorial_scripts').expr_words([f'(u32){x}' for x in labels], labels)
    w.label('tutorial_cards')
    for r in d['cards']:
        c = card[r['card']] if isinstance(r['card'], str) else r['card']
        w.bytes([r.get('group', 0), 0]).hwords16([c]).bytes([r.get('flags', 0), 0, 0, 0])
    asmout.write_file(paths.generated('c_src/tutorial.c'),
                      w.render('format_tutorial.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())
