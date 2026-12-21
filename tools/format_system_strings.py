#!/usr/bin/env python3
"""Generate the system strings assembly from the per-domain JSON data in
src/data/strings/*.json.

Each domain file is an ordered object with an "entries" list.  Entry forms:
  {"label": "name"}         emitted as `name:`
  {"asciz": "raw"}          emitted as `.asciz "raw"` followed by `.balign 2`
  {"sjis": "raw"}           encoded the way tools/preprocessor.py does and
                            emitted as `.byte ...` plus `.balign 2`
  {"include": "file.S"}     emitted as `.include "file.S"`
  {"bytes": [0, ...]}       emitted as `.byte ...`
  {"space": N}              emitted as `.space N`
  {"balign": N}             emitted as `.balign N`

The sorted file names define the ROM order.  The output is raw GAS source
(no custom preprocessor directives), so it can be assembled directly from
tmp/generated/data/text/system_string.S.
"""

import glob
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths  # noqa: E402

DATA_DIR = os.path.join(paths.DATA_DIR, 'strings')
OUTPUT = paths.generated(os.path.join('data', 'text', 'system_string.S'))

def sjis_bytes(text: str) -> bytes:
    text = text.replace('\\"', '"')
    out = bytearray()
    i = 0
    while i < len(text):
        if text[i] == '\\' and i + 1 < len(text):
            if text[i + 1] == 'x' and i + 3 < len(text):
                try:
                    out.append(int(text[i + 2:i + 4], 16))
                    i += 4
                    continue
                except ValueError:
                    pass
        out.extend(text[i].encode('shift_jis', errors='replace'))
        i += 1
    out.append(0)
    return bytes(out)


def emit_entry(w: asmout.Writer, entry: dict) -> None:
    keys = set(entry) - {'comment'}
    if len(keys) != 1:
        raise ValueError(f'entry must have exactly one form: {entry!r}')
    key = next(iter(keys))
    value = entry[key]

    if key == 'label':
        assert isinstance(value, str) and value
        w.label(value)
    elif key == 'asciz':
        assert isinstance(value, str)
        w.raw(f'    .asciz "{value}"')
        w.raw('    .balign 2')
    elif key == 'sjis':
        assert isinstance(value, str)
        data = sjis_bytes(value)
        for i in range(0, len(data), 16):
            chunk = ', '.join(f'0x{b:02x}' for b in data[i:i + 16])
            w.raw(f'    .byte {chunk}')
        w.raw('    .balign 2')
    elif key == 'include':
        assert isinstance(value, str) and value
        w.raw(f'    .include "{value}"')
    elif key == 'bytes':
        assert isinstance(value, list)
        if value:
            chunk = ', '.join(f'0x{b:02x}' for b in value)
            w.raw(f'    .byte {chunk}')
    elif key == 'space':
        assert isinstance(value, int) and value >= 0
        w.raw(f'    .space {value}')
    elif key == 'balign':
        assert isinstance(value, int) and value > 0
        w.raw(f'    .balign {value}')
    else:
        raise ValueError(f'unknown entry form {key!r}')


def main() -> int:
    files = sorted(glob.glob(os.path.join(DATA_DIR, '*.json')))
    assert files, f'no string domain JSON files under {DATA_DIR}'
    w = asmout.Writer().raw(asmout.header('format_system_strings.py'))
    for path in files:
        with open(path, encoding='utf-8') as f:
            data = json.load(f)
        assert isinstance(data, dict), path
        entries = data.get('entries')
        assert isinstance(entries, list), path
        for entry in entries:
            assert isinstance(entry, dict), (path, entry)
            emit_entry(w, entry)
    asmout.write_file(OUTPUT, w.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())
