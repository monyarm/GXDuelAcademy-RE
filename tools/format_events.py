#!/usr/bin/env python3
"""Compile src/data/events/*.evt (gxda/eventfile.py, numbers and text ids: gxda/eventids.py) into
tmp/generated/c_src/events.c: the event offset table (file 0x13EB200) and the command stream after
it.  A number without a script shows script 0, which only ends."""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, eventcheck, eventfile, eventids, events, eventtext, paths, rom  # noqa: E402

import export_events  # noqa: E402


def commands(script) -> list:
    """The script's commands as events.encode takes them; "cut" texts have none."""
    return [(*eventfile.keys()[name], [p.number if isinstance(p, eventfile.Script)
                                       else p.id if isinstance(p, eventfile.Text) else p for p in params])
            for name, params in script.commands if name != 'cut']


def main() -> int:
    region = rom.current_region()
    export_events.export_region(region)     # re-extract when the folder is missing
    numbers, _ = eventids.build(region)
    for message in eventcheck.warnings(eventids.read(rom.base_region() if region == 'jp' else region)):
        print(f'warning: {message}')
    assert 0 in numbers, 'event 0 is missing'
    scripts = cdata.CData().label('event_scripts')
    for n, s in numbers.items():
        scripts.label(f'event_{n:04d}').bytes(events.encode({'commands': commands(s)}))
        for text in (p[0] for name, p in s.commands if name == 'say'):
            if (rows := eventtext.overlong(text.code(region))):
                print(f'{text.where}: warning: {rows} rows without a pause, the box shows {eventtext.ROWS}')
    offsets = [scripts.label_offset(f'event_{n if n in numbers else 0:04d}') // 2
               for n in range(max(events.COUNT, max(numbers) + 1))]
    assert max(offsets) < 0x10000, 'the event scripts are longer than 128 KiB'
    cd = cdata.CData().label('event_script_table').hwords16(offsets)
    cd.append(scripts)
    asmout.write_file(paths.generated('c_src/events.c'),
                      cd.render('format_events.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())
