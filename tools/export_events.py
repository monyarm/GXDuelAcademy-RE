#!/usr/bin/env python3
"""Export the event scripts (gitignored, ROM-derived; format: gxda/eventfile.py and
docs/RE/research/event_format.md): src/data/events/<event>.evt from the US or EU ROM.  JP has the same
scripts: next to another base region only its texts are written, src/data/events/jp/<event>.txt; a
checkout with only the JP ROM gets src/data/events/jp/<event>.evt.  Never overwrites unless
--force; checks that the files build back to the ROM's scripts and texts.

`--ids` rewrites the committed src/data/event_ids.jsonc from the US and JP ROMs."""

import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import eventfile, eventids, events, eventtext, jsonc, paths, rom, textpool  # noqa: E402
from gxda.eventfile import Script, Text  # noqa: E402

FIRST_EVENT_TEXT = 1200     # the ids below are UI texts, with owners of their own
CODE_TEXTS = {4522}         # an event's text that code reads too (str_gave_card_as_present, eventPickGiftCard.S)


def _text(i: int, region: str) -> str:
    return textpool.rom_text(textpool.real_ids(region)[textpool.resolve(i, region)], region)


def _speech(i: int, speaker: int, region: str) -> Text:
    return Text(eventtext.decode(_text(i, region), speaker, region), speaker)


def _line(i: int, region: str) -> Text:
    return Text([('', eventtext.inline(_text(i, region), region), '')])


def _translated(text: Text, i: int, region: str, speech: bool) -> Text:
    return _speech(i, text.speaker, region) if speech else _line(i, region)


def unused_texts(decoded: list, spec: dict, region: str) -> dict:
    """{text id: ids of the event strings after it that no script uses}."""
    used, out, last = {i for ev in decoded for i in events.used_texts(ev, spec)}, {}, None
    others = eventids.other_ids(region)
    for i in textpool.real_ids(region):
        if i in used:
            last = i
        elif i >= FIRST_EVENT_TEXT and i not in others:
            out.setdefault(last, []).append(i)
    return out


def scripts_of(region: str) -> dict:
    """{number: Script} of the ROM; other scripts as '@<number>', and every Text with its `id`."""
    spec, decoded = events.registry(), events.decode(region)
    first = {i: ev['entries'][0] for ev in decoded for i in ev['entries']}
    unused, out = unused_texts(decoded, spec, region), {}
    characters = events.enums()['character'][0]

    def cut(i):
        faces = re.findall(r'#>0_(\d\d)', _text(i, region))
        text = _speech(i, int(faces[0]) if faces and int(faces[0]) in characters else 0, region)
        text.id = i
        return text
    for ev in decoded:
        s = out[ev['entries'][0]] = Script('', ev['entries'][0])
        names = [('!' if imm else '') + spec[imm, op]['name'] for imm, op, _ in ev['commands']]
        for name, (imm, op, params) in zip(names, ev['commands']):
            values = []
            for t, v in zip(events.types(spec[imm, op], len(params)), params):
                if t == 'text':
                    text = _speech(v, params[1], region) if name == 'say' else _line(v, region)
                    text.id = v
                    values.append(text)
                    s.cut += map(cut, unused.pop(v, []))
                elif t == 'script' or (name == 'appointment' and not values):
                    values.append(f'@{first[v]}' if v else 0)
                else:
                    values.append(v)
            s.commands.append([name, values])
        s.falls, s.tail = not any(eventfile._ends(*c) for c in s.commands), []
        *_, before, last = [[]] + s.commands
        if before and eventfile._ends(*before) and last[0] in ('end', 'goto'):
            s.tail = [s.commands.pop()]
    return out


def unreachable(scripts: dict) -> dict:
    """The "unreachable" of event_ids.jsonc: {"none" or a script: the scripts with that after their end}."""
    out = {}
    for n, s in scripts.items():
        if s.tail and s.tail[0][0] == 'goto':
            out.setdefault(s.tail[0][1][0][1:], []).append(n)
        elif not s.tail and s.commands[-1][0] != 'end' and not s.falls and eventfile._ends(*s.commands[-1]):
            out.setdefault('none', []).append(n)
    return out


def grouped(scripts: dict) -> list:
    """The scripts that lead to each other, in lists by number."""
    group = {n: n for n in scripts}

    def find(n):
        while group[n] != n:
            n = group[n]
        return n
    for n, s in scripts.items():
        for p in (p for _, params in s.commands for p in params if isinstance(p, str)):
            low, high = sorted((find(n), find(int(p[1:]))))
            group[high] = low
    out = {}
    for n in scripts:
        out.setdefault(find(n), []).append(scripts[n])
    return list(out.values())


def sources(region: str) -> tuple[dict, dict]:
    """({first event: .evt source}, {number: the original Script, with numbers for the others})."""
    scripts, original = scripts_of(region), {}
    for n, s in scripts.items():
        original[n] = [(name, [int(p[1:]) if isinstance(p, str) else p for p in params]) for name, params in s.commands + s.tail]
    texts = map(eventfile.dump, grouped(scripts))
    return {eventfile.parse(t, 'export')[0].event: t for t in texts}, original


def matched(files: list, original: dict) -> dict:
    """{id(parsed Script): (its ROM number, the ROM ids of its texts)}."""
    out, todo = {}, [(s, s.event) for scripts in files for s in scripts if s.event is not None]
    while todo:
        s, n = todo.pop()
        if id(s) in out:
            continue
        theirs = original[n][:len(s.commands)]      # without what follows the end
        assert [c[0] for c in s.commands] == [c[0] for c in theirs], f'script {n}: {s.path}'
        out[id(s)] = n, [p.id for _, params in original[n] for p in params if isinstance(p, Text)]
        for (_, mine), (_, other) in zip(s.commands, theirs):
            todo += [(p, q) for p, q in zip(mine, other, strict=True) if isinstance(p, Script)]
    return out


def write_ids() -> int:
    spec, uses = events.registry(), {}
    for ev in events.decode('us'):
        for i in events.used_texts(ev, spec):
            uses[i] = uses.get(i, 0) + 1
    import export_text_pool
    files, want, taken = {}, {}, eventids.other_ids('us')
    for region in ('us', 'jp'):
        src, original = sources(region)
        files[region] = [eventfile.parse(s, f'{eventfile.file_name(n)}.evt') for n, s in src.items()]
        want[region] = matched(files[region], original)
    ids = {'first_text': FIRST_EVENT_TEXT, 'shared': sorted(i for i, n in uses.items() if n > 1),
           'next': sorted(i for i in uses if i and i not in textpool.real_ids('us')),
           'repeat': {'script': 10, 'scripts': 20, 'texts': 30, 'times': 14},
           'cut': {},
           'unreachable': unreachable(scripts_of('us')), 'numbers': {}, 'texts': {}}
    for group in grouped(scripts_of('us')):
        if (cut := sorted(t.id for s in group for t in s.cut)):
            ids['cut'][str(group[0].event)] = cut
    for region in ('us', 'jp', 'us', 'jp'):     # the second round finds nothing more
        ids = eventids.exceptions(files[region], want[region], ids, taken, export_text_pool.mail_ids() | CODE_TEXTS, region)
    with open(eventids.PATH, encoding='utf-8') as f:
        head = f.read().split('\n{', 1)[0]
    rows = ',\n'.join(f'  {json.dumps(k)}: ' + ('{\n' + ',\n'.join(f'    {json.dumps(n)}: {json.dumps(row)}' for n, row in v.items()) + '\n  }'
                                               if k in ('cut', 'unreachable', 'numbers', 'texts') else json.dumps(v)) for k, v in ids.items())
    with open(eventids.PATH, 'w', encoding='utf-8') as f:
        f.write(f'{head}\n{{\n{rows}\n}}\n')
    print(f'{eventids.PATH}: {sum(map(len, ids["numbers"].values()))} numbers, {sum(map(len, ids["texts"].values()))} texts')
    return 0


def export_region(region: str = 'us', force: bool = False) -> int:
    texts_only = region == 'jp' and rom.base_region() != 'jp'
    directory, suffix = events.directory(region), '.txt' if texts_only else '.evt'
    old = [f for f in os.listdir(directory) if f.endswith(suffix) and f != 'lib.evt'] if os.path.isdir(directory) else []
    if old and not force:
        return 0
    source_region = rom.base_region() if texts_only else region
    src, original = sources(source_region)
    files = {n: eventfile.parse(s, f'{eventfile.file_name(n)}.evt') for n, s in src.items()}
    numbers, by_id = eventids.assign(list(files.values()), jsonc.load_jsonc(eventids.PATH), eventids.other_ids(source_region), source_region)
    got = {n: [(name, [p.number if isinstance(p, Script) else p for p in params]) for name, params in s.commands] for n, s in numbers.items()}
    plain = lambda all_: {n: [(name, [('text', p.id) if isinstance(p, Text) else p for p in params]) for name, params in c] for n, c in all_.items()}
    assert plain(got) == plain(original), 'the scripts do not build back'
    assert all(t.code(source_region) == _text(i, source_region) for i, t in by_id.items()), 'the texts do not build back'
    if texts_only:
        for n, scripts in files.items():
            translated = {}
            for s in scripts:
                texts = [(t, name == 'say') for name, params in s.commands for t in params if isinstance(t, Text)]
                for t, speech in texts + [(t, True) for t in s.cut]:
                    translated[id(t)] = new = _translated(t, t.id, region, speech)
                    assert new.code(region) == _text(t.id, region), f'text {t.id}'
            src[n] = eventfile.dump_texts(scripts, translated) if translated else ''
    os.makedirs(directory, exist_ok=True)
    for f in os.listdir(directory):
        path = os.path.join(directory, f)
        if f != 'lib.evt' and f.endswith(suffix) or (f.endswith('.evt') and open(path, encoding='utf-8').read(8) == '.entries'):
            os.remove(path)         # --force: also those with other numbers, or in the old format
    for n, text in src.items():
        if text:
            with open(os.path.join(directory, eventfile.file_name(n) + suffix), 'w', encoding='utf-8') as f:
                f.write(text)
    print(f'Exported {region} events -> {directory}')
    return 0


def main() -> int:
    argv = sys.argv[1:]
    if '--ids' in argv:
        return write_ids()
    region = argv[argv.index('--region') + 1] if '--region' in argv else 'us'
    return export_region(region, '--force' in argv)


if __name__ == '__main__':
    sys.exit(main())
