#!/usr/bin/env python3
"""Compile src/data/events/*.evt (gxda/events.py) into tmp/generated/events.S:
the event offset table (file 0x13EB200) and the command stream after it."""

import glob
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, events, paths, rom  # noqa: E402

import export_events  # noqa: E402


def main() -> int:
    region = rom.current_region()
    export_events.export_region(region)     # re-extract when the folder is missing
    spec, en = events.registry(), events.enums()
    evs = []
    for path in sorted(glob.glob(os.path.join(events.directory(region), '*.evt'))):
        with open(path, encoding='utf-8') as f:
            evs.append(events.parse(f.read(), spec, en, path))
    start = {}
    for k, ev in enumerate(evs):
        for i in ev['entries']:
            assert i not in start, f'event index {i} listed twice'
            start[i] = k
    assert sorted(start) == list(range(events.COUNT)), 'event indices must cover 0..%d' % (events.COUNT - 1)
    scripts = cdata.CData().label('event_scripts')
    for ev in evs:
        scripts.label(f"event_{ev['entries'][0]:04d}").bytes(events.encode(ev))
    offsets = [scripts.label_offset(f"event_{evs[start[i]]['entries'][0]:04d}") // 2
               for i in range(events.COUNT)]
    cd = cdata.CData().label('event_script_table').hwords16(offsets)
    cd.append(scripts)
    asmout.write_file(paths.generated('c_src/events.c'),
                      cd.render('format_events.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())
