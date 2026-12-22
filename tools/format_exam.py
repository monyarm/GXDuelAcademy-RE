#!/usr/bin/env python3
"""Generate exam_questions.S (file 0x1430BE0..0x14345A4: exam_offset_table + exam_data)
from src/data/exam.json; record layout in export_exam.py; the JP branch uses the
questions' `_jp` fields."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, paths, strtab  # noqa: E402
from gxda.events import enums  # noqa: E402

from export_exam import OUT as JSON, TYPES  # noqa: E402

CODES = {name: code for code, name in TYPES.items() if code != 0x12}


def build(exam: list, region: str) -> cdata.CData:
    """The offset table and records; JP texts are the `_jp` fields where a question has them."""
    cards = enums()['card_ordinal'][1]

    def card(v):
        return cards[v] if isinstance(v, str) else v

    def field(q, name):
        return q.get(f'{name}_jp', q.get(name)) if region == 'jp' else q.get(name)
    data_cd = cdata.CData().label('exam_data')
    for i, q in enumerate(exam):
        lab = f'exam_q_{i}'
        card_answers = q['type'] == 'card'
        question, answers = field(q, 'question'), field(q, 'answers') or []
        texts = ([] if question is None else [question]) + ([] if card_answers else answers)
        code = 0x12 if question is None else CODES[q['type']]
        strings = cdata.CData()
        strtab.emit_strings(strings, f'{lab}_text', texts, region)
        refs = [28 + strings.label_offset(f'{lab}_text_{k}') for k in range(len(texts))]
        q_ref = [0] if question is None else [refs.pop(0)]
        data_cd.label(lab).bytes([ord(q.get('variant', '1')), code])
        data_cd.hwords16([card(v) for v in (q.get('cards', []) + [0] * 4)[:4]])
        data_cd.hwords16([card(v) for v in ((answers if card_answers else []) + [0] * 4)[:4]])
        data_cd.hwords16(q_ref + (refs + [0] * 4)[:4])
        data_cd.append(strings)
    base = data_cd.label_offset('exam_data')
    offsets = [data_cd.label_offset(f'exam_q_{i}') - base for i in range(len(exam))]
    cd = cdata.CData().label('exam_offset_table').words32(offsets)
    return cd.balign(16).append(data_cd)


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        exam = json.load(f)
    out = paths.generated('c_src/exam_questions.c')
    asmout.write_file(out, cdata.render_regions(lambda region: build(exam, region), 'format_exam.py'))
    print(f'Generated {out}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
