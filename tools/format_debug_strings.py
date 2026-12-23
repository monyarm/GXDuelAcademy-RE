#!/usr/bin/env python3
"""Generate the debug strings/mixed data object as C data from
src/data/debug_strings.json and the generated include builders it names."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import cdata, paths  # noqa: E402

from format_data_file import emit_snippet  # noqa: E402
import format_event_tables  # noqa: E402
import format_npc_schedules  # noqa: E402
import format_rank_texts  # noqa: E402
import format_room_menus  # noqa: E402
import format_student_ranking  # noqa: E402

INPUT = os.path.join(paths.DATA_DIR, 'debug_strings.json')
OUTPUT = paths.generated('c_src/data/text/debug_strings.c')

INCLUDES = {
    'event_position_table.S': format_event_tables.position_cdata,
    'event_handler_tables.S': format_event_tables.handler_cdata,
    'room_menus.S': format_room_menus.build_cdata,
    'rank_texts.S': format_rank_texts.build_cdata,
    'student_ranking.S': format_student_ranking.build_cdata,
    'npc_schedule_selector.S': format_npc_schedules.selector_cdata,
}


def main() -> int:
    with open(INPUT, encoding='utf-8') as f:
        data = json.load(f)

    def build(region):
        cd = cdata.CData()
        for entry in data['entries']:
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
    with open(OUTPUT, 'w', encoding='utf-8') as f:
        f.write(cdata.render_regions(build, 'format_debug_strings.py'))
    print(f'Generated {OUTPUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
