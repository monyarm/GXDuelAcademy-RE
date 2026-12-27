#!/usr/bin/env python3
"""Render an ordered data JSON file (src/data/misc/<name>.json) to C data."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import cdata, paths, slug  # noqa: E402


def _escape_snippet_line(s: str) -> str:
    out = []
    i = 0
    while i < len(s):
        if i + 3 < len(s) and s[i:i + 2] == '\\x':
            try:
                int(s[i + 2:i + 4], 16)
                out.append(s[i:i + 4])
                i += 4
                continue
            except ValueError:
                pass
        ch = s[i]
        if ch == '"':
            out.append('\\"')
        elif ord(ch) < 32 or ord(ch) > 126:
            out.append(f'\\x{ord(ch):02x}')
        else:
            out.append(ch)
        i += 1
    return ''.join(out)


def emit_snippet(cd: cdata.CData, rel: str) -> None:
    """The strings of one original source file: str_<file> is its name, str_<file>_<n> its line n."""
    label = 'str_' + slug.slugify(os.path.basename(rel))
    path = os.path.join(paths.SRC_DIR, 'asm', 'original_code', rel)
    with open(path, encoding='utf-8', errors='ignore') as f:
        lines = f.read().splitlines()
    cd.label(label).asciz_raw(_escape_snippet_line(rel)).balign(4)
    for n, line in enumerate(lines, 1):
        cd.label(f'{label}_{n}').asciz_raw(_escape_snippet_line(line)).balign(2)


def build_includes(owner: str) -> cdata.CData:
    if owner == 'lesson_titles.S':
        import format_lesson_titles
        return format_lesson_titles.titles_cdata()
    if owner == 'deck_screen_records.S':
        import format_deck_screens
        return format_deck_screens.records_cdata()
    raise ValueError(f'unknown data include {owner}')


def main() -> int:
    if len(sys.argv) != 3:
        raise SystemExit('usage: format_data_file.py <input.json> <output.c>')
    src, out = sys.argv[1], sys.argv[2]
    expected = os.path.splitext(os.path.basename(src))[0]
    with open(src, encoding='utf-8') as f:
        data = json.load(f)
    assert data.get('domain') == expected, f'{src}: domain {data.get("domain")!r} does not match filename {expected!r}'
    assert isinstance(data.get('description'), str) and data['description'], f'{src}: missing description'
    assert isinstance(data.get('rom_consumer'), str) and data['rom_consumer'], f'{src}: missing rom_consumer'
    assert isinstance(data.get('entries'), list), f'{src}: entries must be a list'

    def build(region):
        cd = cdata.CData()
        for entry in data['entries']:
            if 'include' in entry:
                cd.append(build_includes(entry['include']))
            elif 'c_snippet' in entry:
                emit_snippet(cd, entry['c_snippet'])
            else:
                cdata.emit_entry(cd, entry, region)
        return cd
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, 'w', encoding='utf-8') as f:
        stem = os.path.splitext(os.path.basename(out))[0]
        f.write(cdata.render_regions(build, 'format_data_file.py', anon_name=f'cdata_prefix_{stem}'))
    return 0


if __name__ == '__main__':
    sys.exit(main())
