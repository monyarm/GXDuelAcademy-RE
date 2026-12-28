#!/usr/bin/env python3
"""Validate the committed data files and their cross-references.

Run with `python3 tools/validate_data.py`; prints any problems and exits non-zero.
The validation is intentionally schema-light: it checks identifiers, ordering,
required fields and references between data files without duplicating the
generators' full logic.
"""

import json
import glob
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import cards, characters, duels, eventids, eventlib, events, flags, jsonc, locations, paths, shop  # noqa: E402

SLUG = re.compile(r'^[a-z0-9_]+$')


def validate() -> list:
    errors = []

    def err(source, message):
        errors.append(f'{source}: {message}')

    en = events.enums()
    char_names = set(en['character'][1])
    expression_names = set(en['expression'][1])
    room_names = set(en['room'][1])
    song_names = set(en['song'][1])

    # characters.json
    roster = characters.load()
    if not isinstance(roster, list) or not roster:
        err('characters.json', 'expected a non-empty list')
    else:
        for i, c in enumerate(roster):
            if not isinstance(c, dict):
                err('characters.json', f'entry {i} is not an object')
                continue
            if c.get('id') != 5 + i:
                err('characters.json', f'entry {i} id {c.get("id")!r} != {5 + i}')
            for legacy in ('en', 'en_short', 'jp'):
                if legacy in c:
                    err('characters.json', f'entry {i} still has flat field {legacy!r}')
            names = c.get('names')
            if names is not None:
                if not isinstance(names, dict):
                    err('characters.json', f'entry {i} names is not an object')
                else:
                    bad = set(names) - {'en', 'short', 'jp'}
                    if bad:
                        err('characters.json', f'entry {i} unknown names keys {sorted(bad)}')
                    for key, value in names.items():
                        if not isinstance(value, str) or not value:
                            err('characters.json', f'entry {i} names.{key} is not a non-empty string')
            for key in ('duel_accept', 'duel_decline', 'bio', 'portrait'):
                if key in c and not isinstance(c[key], (str, list)):
                    err('characters.json', f'entry {i} {key} has bad type')
            if 'portrait_variants' in c and (
                    not isinstance(c['portrait_variants'], list)
                    or not all(isinstance(v, int) for v in c['portrait_variants'])):
                err('characters.json', f'entry {i} portrait_variants is not a list of ints')
            # Reserved entries can carry only an id (and sometimes dialogue/portrait data).

    # flags.jsonc
    flag_records = flags.load()
    seen_flags = set()
    for i, record in enumerate(flag_records):
        if not isinstance(record, dict) or record.get('id') != i:
            err('flags.jsonc', f'entry {i} has bad id {record.get("id") if isinstance(record, dict) else record!r}')
            continue
        name = record.get('name')
        if name is not None:
            if not isinstance(name, str) or not SLUG.match(name):
                err('flags.jsonc', f'flag {i} has bad name {name!r}')
            elif name in seen_flags:
                err('flags.jsonc', f'duplicate flag name {name!r}')
            seen_flags.add(name)
        desc = record.get('description')
        if desc is not None and not isinstance(desc, str):
            err('flags.jsonc', f'flag {i} description is not a string')

    # locations.jsonc
    loc_data = locations.load_data()
    loc_records = loc_data['locations']
    seen_displays = set()
    for i, row in enumerate(loc_records):
        if not isinstance(row, dict):
            err('locations.jsonc', f'entry {i} is not an object')
            continue
        if row.get('id') != i:
            err('locations.jsonc', f'entry {i} id {row.get("id")!r} != {i}')
        for key in ('area', 'name', 'display'):
            if not isinstance(row.get(key), str) or not row[key]:
                err('locations.jsonc', f'entry {i} {key} is not a non-empty string')
        if row.get('display') != f'{row.get("area")} ({row.get("name")})':
            err('locations.jsonc', f'entry {i} display does not match area/name')
        if row.get('display') in seen_displays:
            err('locations.jsonc', f'duplicate display {row.get("display")!r}')
        seen_displays.add(row.get('display'))
    for frame, entries in loc_data.get('room_frames', {}).items():
        if not isinstance(entries, list):
            err('locations.jsonc', f'room_frames.{frame} is not a list')
            continue
        for display in entries:
            if display not in seen_displays:
                err('locations.jsonc', f'room_frames.{frame} names unknown location {display!r}')
    for key, value in loc_data.get('names_jp', {}).items():
        if not isinstance(value, str):
            err('locations.jsonc', f'names_jp.{key} is not a string')
    for key, value in loc_data.get('extras', {}).items():
        if not isinstance(value, str):
            err('locations.jsonc', f'extras.{key} is not a string')

    # duels.json
    duel_list = duels.load()
    kinds = {
        'normal': lambda e: 'name' not in e and 'exam' not in e and 'pool' not in e and 'same_as' not in e,
        'story': lambda e: 'name' in e and 'exam' not in e and 'pool' not in e and 'same_as' not in e,
        'exam': lambda e: 'exam' in e and 'pool' not in e and 'same_as' not in e,
        'pool': lambda e: 'pool' in e and 'same_as' not in e,
        'same_as': lambda e: 'same_as' in e,
    }
    for i, e in enumerate(duel_list):
        if not isinstance(e, dict):
            err('duels.json', f'entry {i} is not an object')
            continue
        if e.get('id') != i:
            err('duels.json', f'entry {i} id {e.get("id")!r} != {i}')
        kind = e.get('kind')
        if kind not in kinds:
            err('duels.json', f'entry {i} has unknown kind {kind!r}')
        elif not kinds[kind](e):
            err('duels.json', f'entry {i} kind {kind!r} does not match its fields')
        for key in ('opponent', 'name', 'same_as'):
            if key in e and not isinstance(e[key], (str, int)):
                err('duels.json', f'entry {i} {key} has bad type')
        if isinstance(e.get('opponent'), str) and e['opponent'] not in char_names:
            err('duels.json', f'entry {i} unknown opponent {e["opponent"]!r}')
        if 'music' in e and e['music'] not in song_names:
            err('duels.json', f'entry {i} unknown music {e["music"]!r}')
        for key in ('both_players', 'scripted'):
            if key in e and not isinstance(e[key], bool):
                err('duels.json', f'entry {i} {key} is not a boolean')

    # shop packs
    packs = shop.packs()
    seen_packs = set()
    for i, pack in enumerate(packs):
        if pack.get('id') != i:
            err('shop/*.json', f'pack {pack.get("name")!r} id {pack.get("id")!r} != {i}')
        name = pack.get('name')
        if not isinstance(name, str) or name in seen_packs:
            err('shop/*.json', f'duplicate or missing pack name {name!r}')
        seen_packs.add(name)

    # pda_mails.json
    try:
        with open(os.path.join(paths.DATA_DIR, 'pda_mails.json'), encoding='utf-8') as f:
            mails = json.load(f)
    except (OSError, ValueError) as exc:
        err('pda_mails.json', f'cannot read: {exc}')
        mails = []
    mail_keys = {'character', 'expression', 'room', 'text', 'arrives'}
    arrives_keys = {'when', 'only_if', 'once', 'event', 'room', 'dorm', 'between', 'after_first_year'}
    if not isinstance(mails, list):
        err('pda_mails.json', 'expected a list')
    else:
        for i, mail in enumerate(mails):
            if not isinstance(mail, dict):
                err('pda_mails.json', f'mail {i} is not an object')
                continue
            if set(mail) - mail_keys:
                err('pda_mails.json', f'mail {i} has unknown keys {sorted(set(mail) - mail_keys)}')
            if 'character' not in mail or (isinstance(mail['character'], str) and mail['character'] not in char_names):
                err('pda_mails.json', f'mail {i} unknown character {mail.get("character")!r}')
            if 'expression' in mail and mail['expression'] not in expression_names:
                err('pda_mails.json', f'mail {i} unknown expression {mail["expression"]!r}')
            if 'room' in mail and isinstance(mail['room'], str) and mail['room'] not in room_names:
                err('pda_mails.json', f'mail {i} unknown room {mail["room"]!r}')
            if mail.get('text') is not None and not isinstance(mail['text'], int):
                err('pda_mails.json', f'mail {i} text is not an int or null')
            arrives = mail.get('arrives')
            if arrives is not None:
                if not isinstance(arrives, dict):
                    err('pda_mails.json', f'mail {i} arrives is not an object')
                else:
                    bad = set(arrives) - arrives_keys
                    if bad:
                        err('pda_mails.json', f'mail {i} unknown arrives keys {sorted(bad)}')
                    for key in ('room',):
                        if isinstance(arrives.get(key), str) and arrives[key] not in room_names:
                            err('pda_mails.json', f'mail {i} arrives unknown room {arrives[key]!r}')

    # npc_schedules.json
    try:
        with open(os.path.join(paths.DATA_DIR, 'npc_schedules.json'), encoding='utf-8') as f:
            schedules = json.load(f)
    except (OSError, ValueError) as exc:
        err('npc_schedules.json', f'cannot read: {exc}')
        schedules = {}
    if not isinstance(schedules, dict) or not isinstance(schedules.get('unused'), list) \
            or not isinstance(schedules.get('schedules'), dict):
        err('npc_schedules.json', 'expected {unused: [...], schedules: {...}}')
    else:
        for key, row in schedules['schedules'].items():
            parts = key.split('/')
            if len(parts) != 4 or parts[1] not in ('weekday', 'sunday'):
                err('npc_schedules.json', f'bad schedule key {key!r}')
            if not isinstance(row, dict):
                err('npc_schedules.json', f'schedule {key!r} is not an object')
                continue
            for character, room in row.items():
                if character not in char_names and not character.isdigit():
                    err('npc_schedules.json', f'schedule {key!r} unknown character {character!r}')
                if room not in room_names and not str(room).isdigit():
                    err('npc_schedules.json', f'schedule {key!r} unknown room {room!r}')

    # event data
    event_names = jsonc.load_jsonc(os.path.join(paths.DATA_DIR, 'event_names.jsonc'))
    seen_event_names = set()
    named_event_ids = set()
    for name, value in event_names.items():
        if not re.fullmatch(r'\d+', name) or int(name) >= events.COUNT:
            err('event_names.jsonc', f'bad event id {name!r}')
        else:
            named_event_ids.add(int(name))
        if not isinstance(value, str) or not SLUG.match(value):
            err('event_names.jsonc', f'bad event name {value!r}')
        elif value in seen_event_names:
            err('event_names.jsonc', f'duplicate event name {value!r}')
        seen_event_names.add(value)

    labels = jsonc.load_jsonc(os.path.join(paths.DATA_DIR, 'event_labels.jsonc'))
    for name, value in labels.items():
        if not re.fullmatch(r'\d+', name):
            err('event_labels.jsonc', f'bad script number {name!r}')
        elif int(name) in named_event_ids:
            err('event_labels.jsonc', f'script number {name} is a named event')
        if not isinstance(value, str) or not SLUG.match(value):
            err('event_labels.jsonc', f'bad label name {value!r}')

    ids = jsonc.load_jsonc(os.path.join(paths.DATA_DIR, 'event_ids.jsonc'))
    ids_keys = {'first_text', 'shared', 'next', 'repeat', 'cut', 'unreachable', 'numbers', 'texts'}
    ids_ok = isinstance(ids, dict) and set(ids) == ids_keys
    if not ids_ok:
        err('event_ids.jsonc', f'expected keys {sorted(ids_keys)}')
    else:
        if not isinstance(ids['first_text'], int) or ids['first_text'] < 0:
            err('event_ids.jsonc', 'first_text is not an integer')
            ids_ok = False
        for key, kind in (('shared', 'text ids'), ('next', 'text ids')):
            v = ids[key]
            if not isinstance(v, list) or not all(isinstance(x, int) and x >= 0 for x in v):
                err('event_ids.jsonc', f'{key} is not a list of {kind}')
                ids_ok = False
        repeat = ids['repeat']
        if not isinstance(repeat, dict) or set(repeat) != {'script', 'scripts', 'texts', 'times'} \
                or not all(isinstance(v, int) for v in repeat.values()):
            err('event_ids.jsonc', 'repeat needs integer script, scripts, texts and times')
            ids_ok = False
        elif repeat['script'] < 0 or repeat['scripts'] <= 0 or repeat['texts'] < 0 or repeat['times'] <= 0:
            err('event_ids.jsonc', 'repeat values are out of range')
            ids_ok = False
        cut = ids['cut']
        if not isinstance(cut, dict) or not all(
                re.fullmatch(r'\d+', k) and isinstance(v, list) and all(isinstance(x, int) and x >= 0 for x in v)
                for k, v in cut.items()):
            err('event_ids.jsonc', 'cut is not {event: [text ids]}')
            ids_ok = False
        else:
            for k in cut:
                if int(k) >= events.COUNT:
                    err('event_ids.jsonc', f'cut event {k} is outside 0..{events.COUNT - 1}')
                    ids_ok = False
        unreach = ids['unreachable']
        if not isinstance(unreach, dict) or not all(
                (re.fullmatch(r'\d+', k) or k == 'none') and isinstance(v, list)
                and all(isinstance(x, int) and x >= 0 for x in v)
                for k, v in unreach.items()):
            err('event_ids.jsonc', 'unreachable is not {event or "none": [script numbers]}')
            ids_ok = False
        for key in ('numbers', 'texts'):
            v = ids[key]
            if not isinstance(v, dict) or not all(
                    re.fullmatch(r'\d+', k) and isinstance(x, dict)
                    and all(re.fullmatch(r'\d+', a) and isinstance(b, int) for a, b in x.items())
                    for k, x in v.items()):
                err('event_ids.jsonc', f'{key} is not {{id: {{place: id}}}}')
                ids_ok = False
            elif key == 'numbers' and any(int(k) >= events.COUNT for k in v):
                err('event_ids.jsonc', f'numbers event is outside 0..{events.COUNT - 1}')
                ids_ok = False
        if ids_ok:
            numbers_given, texts_given = eventids._repeated(ids)
            if len(set(numbers_given.values())) != len(numbers_given):
                err('event_ids.jsonc', 'numbers assigns one script number twice')
            for num in numbers_given.values():
                if num in named_event_ids:
                    err('event_ids.jsonc', f'numbers script number {num} is a named event')

    raw_opcodes = jsonc.load_jsonc(os.path.join(paths.DATA_DIR, 'event_opcodes.jsonc'))
    types = set(en) | {'int', 'num', 'text', 'script', 'len'}
    for mode in ('step', 'immediate'):
        seen_ops = set()
        for op, spec in raw_opcodes.get(mode, {}).items():
            if not re.fullmatch(r'\d+', op) or int(op) > 0x7FF:
                err('event_opcodes.jsonc', f'{mode} opcode {op!r} is not a 11-bit number')
            if not isinstance(spec, dict):
                err('event_opcodes.jsonc', f'{mode} opcode {op} is not an object')
                continue
            name = spec.get('name')
            if not isinstance(name, str) or not re.fullmatch(r'[a-z][a-z0-9_]*\??', name):
                err('event_opcodes.jsonc', f'{mode} opcode {op} has bad name {name!r}')
            elif name in seen_ops:
                err('event_opcodes.jsonc', f'{mode} opcode name {name!r} is used twice')
            seen_ops.add(name)
            params = list(spec.get('params', [])) + ([spec['rest']] if 'rest' in spec else [])
            for param in params:
                fields = param['pack'] if isinstance(param, dict) else [param]
                if not isinstance(fields, list) or not fields:
                    err('event_opcodes.jsonc', f'{mode} {name}: bad param {param!r}')
                    continue
                for f in fields:
                    if isinstance(param, dict):
                        if not isinstance(f, list) or not 3 <= len(f) <= 4 or f[0] not in types \
                                or not all(isinstance(x, int) for x in f[1:]):
                            err('event_opcodes.jsonc', f'{mode} {name}: bad packed field {f!r}')
                        elif not (0 <= f[1] < 16 and 1 <= f[2] <= 16 and f[1] + f[2] <= 16):
                            err('event_opcodes.jsonc', f'{mode} {name}: bad packed field {f!r}')
                    elif f not in types:
                        err('event_opcodes.jsonc', f'{mode} {name}: unknown type {f!r}')

    try:
        eventlib.library()
    except AssertionError as exc:
        err('lib.evt', str(exc))

    event_files = sorted(p for p in glob.glob(os.path.join(paths.DATA_DIR, 'events', '*.evt'))
                         if os.path.basename(p) != 'lib.evt')
    if event_files and ids_ok:
        try:
            files = eventids.read('us')
            numbers_given, texts_given = eventids._repeated(ids)
            numbers = eventids.number(files, numbers_given)
            by_id = eventids.identify(numbers, texts_given, ids, set(), 'us')
        except BaseException as exc:
            err('events', str(exc))
        else:
            roots = {s.event for scripts in files for s in scripts if s.event is not None}
            for name in labels:
                if re.fullmatch(r'\d+', name):
                    n = int(name)
                    if n not in numbers:
                        err('event_labels.jsonc', f'script {n} is not an assigned script number')
                    elif numbers[n].event is not None:
                        err('event_labels.jsonc', f'script {n} is a root event')
            for (ev, place), num in numbers_given.items():
                if num not in numbers:
                    err('event_ids.jsonc', f'numbers script number {num} is not assigned')
                elif numbers[num].event is not None:
                    err('event_ids.jsonc', f'numbers script number {num} is a root event')
            for (num, place), tid in texts_given.items():
                if num not in numbers:
                    err('event_ids.jsonc', f'texts script number {num} is not assigned')
                if tid not in by_id:
                    err('event_ids.jsonc', f'texts id {tid} is not assigned')
            for k in cut:
                if int(k) not in roots:
                    err('event_ids.jsonc', f'cut event {k} is not an event script')
            for k, row in unreach.items():
                if k != 'none' and int(k) not in numbers:
                    err('event_ids.jsonc', f'unreachable target {k} is not an assigned script number')
                for n in row:
                    if n not in numbers:
                        err('event_ids.jsonc', f'unreachable script {n} is not assigned')
            for scripts in files:
                for s in scripts:
                    for name, params in s.commands:
                        if name == 'appointment' and params[0] not in roots:
                            err('events', f'{s.path}: schedule target event {params[0]} is not an event script')

    # cards.json sanity
    try:
        card_data = cards.load()
    except (OSError, ValueError) as exc:
        err('card.json', f'cannot read: {exc}')
        card_data = []
    if not isinstance(card_data, list) or not card_data:
        err('card.json', 'expected a non-empty list')
    else:
        seen_ordinals = set()
        for i, card in enumerate(card_data):
            if not isinstance(card, dict) or not isinstance(card.get('ordinal'), int):
                err('card.json', f'entry {i} has no integer ordinal')
                continue
            if card['ordinal'] in seen_ordinals:
                err('card.json', f'duplicate ordinal {card["ordinal"]}')
            seen_ordinals.add(card['ordinal'])

    return errors


def main() -> int:
    errors = validate()
    if errors:
        for error in errors:
            print(error)
        return 1
    print('data OK')
    return 0


if __name__ == '__main__':
    sys.exit(main())
