#!/usr/bin/env python3
"""Generate pda_mails.S (file 0x17F2F94) from src/data/pda_mails.json;
layout in export_pda_mails.py (text ids become text pool labels)."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, paths, textpool  # noqa: E402
from gxda.events import enums  # noqa: E402

from export_pda_mails import OUT as JSON  # noqa: E402


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        mails = json.load(f)
    chars = enums()['character'][1]
    w = cdata.CData().label('pda_mails')
    for m in mails:
        ch = chars[m['character']] if isinstance(m['character'], str) else m['character']
        w.hwords16([ch, m['kind']]).words32([m['value']])
        if m['text'] is not None:
            label = textpool.label(m['text'])
            w.expr_words([f'(u32){label}'], [label])
        else:
            w.words32([0])
    asmout.write_file(paths.generated('c_src/pda_mails.c'),
                      w.render('format_pda_mails.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())
