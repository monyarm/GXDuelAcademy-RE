#!/usr/bin/env python3
"""Generate pda_mails.c (file 0x17F2F94) from src/data/pda_mails.json (layout in
export_pda_mails.py; text ids become text pool labels), and include/mail_rules.h: MAIL_RULES, the
statements of ChooseMail for the mails with `arrives`, in the order of the list:

  when     tests (TESTS below) that must all hold
  once     the flag that keeps the mail from coming again; set when `when` held, even if `only_if` did not
  only_if  more tests, or `between` ([month, first day, last day], with `after_first_year`: not in the
           first one), where the flag stays clear until it holds
  event    the event the mail tells about; none: it is only a hint
  room     where to find the character, if not the mail's own `room`
  dorm     neighbours that differ only in it are one mail, told by someone else in each dorm

A test's list needs all of its values, except any_flag."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, paths, textpool  # noqa: E402
from gxda.events import enums  # noqa: E402

from export_calendar import OUT as CALENDAR  # noqa: E402
from export_pda_mails import OUT as JSON  # noqa: E402


def _wins(item):
    wins, characters = item
    return ' + '.join(f'GetDuelStatByType(CHARACTER_{c.upper()}, DUEL_STAT_WINS)' for c in characters) + f' > {wins}u'


TESTS = {
    'flag': lambda f: f'GetFlag(FLAG_{f.upper()}) == 1',
    'any_flag': lambda f: f'GetFlag(FLAG_{f.upper()}) == 1',
    'not_flag': lambda f: f'!GetFlag(FLAG_{f.upper()})',
    'met': lambda c: f'SaveData.characters[CHARACTER_{c.upper()}].met',
    'present': lambda c: f'SaveData.characters[CHARACTER_{c.upper()}].present',
    'not_present': lambda c: f'!SaveData.characters[CHARACTER_{c.upper()}].present',
    'dorm': lambda d: f'dorm == DORM_{d.upper()}',
    'dorm_up_to': lambda d: f'dorm <= DORM_{d.upper()}',
    'rank': lambda n: f'rank == {n}',
    'rank_up_to': lambda n: f'rank <= {n}',
    'rank_above': lambda n: f'rank > {n}',
    'after_day': lambda n: f'SaveData.today > {n}',
    'up_to_day': lambda n: f'SaveData.today <= {n}',
    'weekday': lambda d: f'WEEKDAY(SaveData.today) == {d.upper()}',
    'timer_over': lambda c: f'SaveData.counters[COUNTER_{c.upper()}].running && SaveData.counters[COUNTER_{c.upper()}].count == 0',
    'counter_up_to': lambda i: f'SaveData.counters[COUNTER_{i[0].upper()}].count <= {i[1]}u',
    'wins_above': _wins,
}


def tests(rule: dict) -> list:
    out = []
    for name, value in rule.items():
        if name == 'from_date':         # [school year, month, day]
            out.append(f'SaveData.today >= DateToDays({", ".join(map(str, value))})')
            continue
        values = list(value.items()) if isinstance(value, dict) else value if isinstance(value, list) else [value]
        parts = [TESTS[name](v) for v in values]
        out += [f'({" || ".join(parts)})'] if name == 'any_flag' else parts
    return out


def rule(first: int, group: list, months: list) -> list:
    """The C lines of a mail, or of the mails first, first + 1, ... of the dorms."""
    arrives = group[0]['arrives']
    when, only, once = arrives.get('when', {}), dict(arrives.get('only_if', {})), arrives['once']
    clear = when.get('not_flag', [])
    head = ['event == 0', *tests(when)]
    if once not in (clear if isinstance(clear, list) else [clear]):
        head += tests({'not_flag': once})
    lines = [f'if ({" && ".join(head)}) {{']
    event = f"EVENT_{arrives['event'].upper()}" if 'event' in arrives else '1'
    room = f"ROOM_{arrives.get('room', group[0]['room']).upper()}"
    if 'dorm' in arrives:
        tell = [f'event = {event};', f'out->room = {room};', 'switch (SaveData.player.dorm) {']
        for n, mail in enumerate(group, first):
            assert mail['arrives'] == arrives | {'dorm': mail['arrives']['dorm']} and mail['room'] == group[0]['room']
            tell += [f"case DORM_{mail['arrives']['dorm'].upper()}:", f'    out->mail = {n};',
                     f"    out->character = CHARACTER_{mail['character'].upper()};", '    break;']
        tell.append('}')
    else:
        tell = [f'event = {event};', f"TELL({first}, CHARACTER_{group[0]['character'].upper()}, {room});"]
    done = f'SetFlag(FLAG_{once.upper()});'
    if 'between' in only:
        month, start, end = only.pop('between')
        date = ['date.year != 0'] * only.pop('after_first_year', False)
        date += [f'date.month == {months.index(month) + 1}', f'date.day >= {start}', f'date.day <= {end}', *tests(only)]
        lines += ['    struct Date date;', '', '    DaysToDate(SaveData.today, &date);', f'    if ({" && ".join(date)}) {{',
                  *(f'        {t}' for t in [*tell, done]), '    }']
    elif only:
        lines += [f'    if ({" && ".join(tests(only))}) {{', *(f'        {t}' for t in tell), '    }', f'    {done}']
    else:
        lines += [f'    {t}' for t in [*tell, done]]
    return [*lines, '}']


def rules(mails: list, months: list) -> str:
    lines, n = ['#define MAIL_RULES'], 0
    while n < len(mails):
        end = n + 1
        if 'arrives' in mails[n]:
            if 'dorm' in mails[n]['arrives']:
                while end < len(mails) and 'dorm' in mails[end].get('arrives', ()):
                    end += 1
            lines += rule(n, mails[n:end], months)
        n = end
    return '\n'.join(['/* Generated by tools/format_pda_mails.py -- do not edit manually */', '#ifndef MAIL_RULES_H', '#define MAIL_RULES_H', '',
                      *(f'#include "{h}"' for h in ('characters.h', 'counters.h', 'event_ids.h', 'flags.h', 'rooms.h', 'game/calendar.h',
                                                    'structs/SaveData.h')), '',
                      ' \\\n    '.join(lines), '', '#endif', ''])


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        mails = json.load(f)
    with open(CALENDAR, encoding='utf-8') as f:
        months = list(json.load(f)['months'])
    chars, expressions, rooms = (enums()[k][1] for k in ('character', 'expression', 'room'))
    w = cdata.CData().label('pda_mails')
    for m in mails:
        w.hwords16([chars[m['character']], expressions[m['expression']]]).words32([rooms[m['room']]])
        if m['text'] is not None:
            label = textpool.label(m['text'])
            w.expr_words([f'(u32){label}'], [label])
        else:
            w.words32([0])
    asmout.write_file(paths.generated('c_src/pda_mails.c'),
                      w.render('format_pda_mails.py'))
    asmout.write_file(paths.generated('include/mail_rules.h'), rules(mails, months))
    return 0


if __name__ == '__main__':
    sys.exit(main())
