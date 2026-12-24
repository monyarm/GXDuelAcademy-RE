#!/usr/bin/env python3
"""Generate the debug strings/mixed data object as C data from
src/data/debug_strings.json and the generated include builders it names. {"c": "room_menus"} marks
the place of src/c/data/room_menus.c: the entries behind it are an object of their own."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import cdata, paths  # noqa: E402

from format_data_file import emit_snippet  # noqa: E402
import format_event_tables  # noqa: E402
import format_npc_schedules  # noqa: E402

INPUT = os.path.join(paths.DATA_DIR, 'debug_strings.json')
OUTPUT = paths.generated('c_src/data/text/debug_strings{}.c')

INCLUDES = {
    'event_position_table.S': format_event_tables.position_cdata,
    'event_handler_tables.S': format_event_tables.handler_cdata,
    'npc_schedule_selector.S': format_npc_schedules.selector_cdata,
}


def main() -> int:
    with open(INPUT, encoding='utf-8') as f:
        data = json.load(f)

    parts = [[]]
    for entry in data['entries']:
        if 'c' in entry:
            parts.append([])
        else:
            parts[-1].append(entry)

    def build(region, entries):
        cd = cdata.CData()
        for entry in entries:
            if 'include' in entry:
                owner = entry['include']
                assert owner in INCLUDES, f'unknown debug_strings include {owner}'
                cd.append(INCLUDES[owner]())
            elif 'c_snippet' in entry:
                emit_snippet(cd, entry['c_snippet'])
            else:
                cdata.emit_entry(cd, entry, region)
        return cd
    os.makedirs(os.path.dirname(OUTPUT), exist_ok=True)
    for k, entries in enumerate(parts, 1):
        with open(OUTPUT.format(f'_{k}' if k > 1 else ''), 'w', encoding='utf-8') as f:
            f.write(cdata.render_regions(lambda region: build(region, entries), 'format_debug_strings.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())
