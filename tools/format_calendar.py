#!/usr/bin/env python3
"""Generate the calendar strings and tables from src/data/calendar.json.

System string pool order: weekday names (calendar_weekdays.S, the copy
the tables use), AM/PM/Night and a format string, then
calendar_strings.S: a second, unreferenced copy of the weekday names, the
month names, weekday and month abbreviations.  calendar_tables.S holds
the month lengths and the months / months_short / weekdays /
weekdays_short pointer tables (file 0x17F3B34)."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, paths, strtab  # noqa: E402

from export_calendar import OUT as JSON, short  # noqa: E402


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        data = json.load(f)
    months, weekdays = data['months'], data['weekdays']
    groups = {
        'weekday': list(weekdays),
        'month': list(months),
        'weekday_short': [short(n) for n in weekdays],
        'month_short': [e.get('short', short(n)) for n, e in months.items()],
    }
    head = asmout.header('format_calendar.py')
    os.makedirs(paths.generated('include/cdata'), exist_ok=True)

    w = cdata.CData()
    strtab.emit_strings(w, 'calendar_weekday', groups['weekday'])
    asmout.write_file(paths.generated('include/cdata/calendar_weekdays.inc'), w.render('format_calendar.py', include_header=False))

    w = cdata.CData()
    strtab.emit_strings(w, 'calendar_weekday_copy', groups['weekday'])
    for g in ('month', 'weekday_short', 'month_short'):
        strtab.emit_strings(w, f'calendar_{g}', groups[g])
    asmout.write_file(paths.generated('include/cdata/calendar_strings.inc'), w.render('format_calendar.py', include_header=False))

    t = cdata.CData()
    t.label('calendar_month_days').hwords16([e['days'] for e in months.values()])
    for g in ('month', 'month_short', 'weekday', 'weekday_short'):
        labels = [f'calendar_{g}_{i}' for i in range(len(groups[g]))]
        t.label(f'calendar_{g}_table').expr_words(
            [f'(u32){x}' for x in labels], labels)
    asmout.write_file(paths.generated('c_src/calendar_tables.c'),
                      t.render('format_calendar.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())
