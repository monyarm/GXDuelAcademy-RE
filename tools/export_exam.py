#!/usr/bin/env python3
"""Extract the written exam questions into src/data/exam.json (gitignored,
ROM-derived): a list in question-id order.

ROM (file offsets): 0x1430BE0 u32 offsets of each question from exam_data
(zero-padded to 16 bytes), 0x1430F10 exam_data, one record per question:
  u8 '1' ('!' / '2' on two records: "variant"), u8 type, u16 cards[4]
  (%1..%4 placeholders), u16 answer cards[4], u16 question text offset (0 =
  none), u16 answer text offsets[4], then the question text and answer texts
  (each .asciz padded to 2 bytes), offsets relative to the record.
Types: 0x20 dummy, 0x21 text answers, 0x22 card answers, 0x23 number
answers (still text), 0x12 card answers without question text.  The first
answer is the correct one.  A question text "^NNN" reuses question NNN's
text.  Cards are card_ordinal slugs (plain numbers when not a card).  Never
overwrites unless --force."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom, strtab, textcodec  # noqa: E402
from gxda.events import enums  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'exam.json')
OFFSETS, DATA = 0x1430BE0, 0x1430F10
JP_OFFSETS, JP_DATA = 0x1462D20, 0x1463050
JP_OUT = os.path.join(paths.DATA_DIR, 'regions', 'jp', 'exam.json')
TYPES = {0x20: 'dummy', 0x21: 'text', 0x22: 'card', 0x23: 'number', 0x12: 'card'}
HEADER = struct.Struct('<2s13H')


def text(a: int):
    return strtab.split_lines(strtab.read_string(a | 0x08000000))


def extract(path=None) -> list:
    cards = enums()['card_ordinal'][0]
    jp = path is not None
    if jp:
        data = open(path, 'rb').read()
        offsets_off, data_off = JP_OFFSETS, JP_DATA

        def read(off, size):
            return data[off:off + size]

        def text_fn(a: int):
            raw = read(a, 0x400)
            return strtab.split_lines(textcodec.decode_glyphs(raw[:raw.index(b'\0')]))
    else:
        read = rom.read
        offsets_off, data_off = OFFSETS, DATA
        text_fn = text

    def card(v):
        return cards.get(v, v)

    def trim(vals):
        vals = list(vals)
        while vals and not vals[-1]:
            vals.pop()
        return vals
    n = (data_off - offsets_off) // 4
    offs = [o for i, o in enumerate(struct.unpack(f'<{n}I', read(offsets_off, 4 * n))) if o or i == 0]
    out = []
    for o in offs:
        a = data_off + o
        head, *f = HEADER.unpack(read(a, HEADER.size))
        q = {}
        if head[:1] != b'1':
            q['variant'] = head[:1].decode()
        q['type'] = TYPES[head[1]]
        if f[8]:
            q['question'] = text_fn(a + f[8])
        if trim(f[:4]):
            q['cards'] = [card(v) for v in trim(f[:4])]
        q['answers'] = [text_fn(a + x) for x in f[9:] if x] or [card(v) for v in trim(f[4:8])]
        assert not (any(f[9:]) and any(f[4:8])) and (head[1] == 0x12) == (not f[8])
        out.append(q)
    return out


def main() -> int:
    force = '--force' in sys.argv
    if '--region' in sys.argv:
        region = sys.argv[sys.argv.index('--region') + 1]
        if region != 'jp':
            if os.path.exists(OUT) and not force:
                return 0
            data = extract()
            with open(OUT, 'w', encoding='utf-8') as f:
                json.dump(data, f, ensure_ascii=False, indent=1)
                f.write('\n')
            print(f'Extracted {OUT}')
            return 0
        if not os.path.exists(OUT) or not force:
            return 0
        with open(OUT, encoding='utf-8') as f:
            base = json.load(f)
        jp = extract(os.path.join(paths.ROMS_DIR, 'jp.gba'))
        assert len(base) == len(jp)
        for q, jq in zip(base, jp):
            q.pop('question_jp', None)
            q.pop('answers_jp', None)
            if jq.get('question') != q.get('question') and 'question' in jq:
                q['question_jp'] = jq['question']
            if jq.get('answers') != q.get('answers') and 'answers' in jq:
                q['answers_jp'] = jq['answers']
        with open(OUT, 'w', encoding='utf-8') as f:
            json.dump(base, f, ensure_ascii=False, indent=2)
            f.write('\n')
        print(f'Merged {region} exam into {OUT}')
        return 0
    if force and os.path.exists(OUT):
        with open(OUT, encoding='utf-8') as f:
            old = json.load(f)
        jp = {i: (q.get('question_jp'), q.get('answers_jp'))
              for i, q in enumerate(old)
              if isinstance(q, dict)}
        fresh = extract()
        for i, q in enumerate(fresh):
            if i in jp:
                if jp[i][0] is not None:
                    q['question_jp'] = jp[i][0]
                if jp[i][1] is not None:
                    q['answers_jp'] = jp[i][1]
        with open(OUT, 'w', encoding='utf-8') as f:
            json.dump(fresh, f, ensure_ascii=False, indent=2)
            f.write('\n')
        print(f'Extracted {OUT}')
        return 0
    if os.path.exists(OUT) and not force:
        return 0
    if rom.current_region() == 'jp':
        data = extract(os.path.join(paths.ROMS_DIR, 'jp.gba'))
    else:
        data = extract()
    with open(OUT, 'w', encoding='utf-8') as f:
        json.dump(data, f, ensure_ascii=False, indent=1)
        f.write('\n')
    print(f'Extracted {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
