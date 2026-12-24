"""Numbers of the scripts and ids of their texts, derived for all .evt files together; the
exceptions are in src/data/event_ids.jsonc.

A branch takes the next free number after the script before it in its file (eventfile.parse gives
their order); a text, in the order of the script numbers, the next free id after the text before it.
A text equal to a shared one takes that id.  The texts nothing shows ("cut:") come last."""

import functools
import glob
import os

from gxda import eventfile, eventlib, events, jsonc, paths, rom, textpool

PATH = os.path.join(paths.DATA_DIR, 'event_ids.jsonc')

def _repeated(ids: dict) -> tuple[dict, dict]:
    """The exceptions as {(event, place): number} and {(script, place): text id}, with those of a
    repeated stretch carried over to its copies."""
    numbers = {(int(e), int(k)): n for e, row in ids['numbers'].items() for k, n in row.items()}
    texts = {(int(s), int(k)): i for s, row in ids['texts'].items() for k, i in row.items()}
    r = ids['repeat']
    inside = range(r['script'], r['script'] + r['scripts'])
    for t in range(1, r['times']):
        for (e, k), n in list(numbers.items()):
            if e in inside:
                numbers.setdefault((e + t * r['scripts'], k), n + t * r['scripts'])
        for (s, k), i in list(texts.items()):
            if s in inside:
                texts.setdefault((s + t * r['scripts'], k), i if i in ids['shared'] else i + t * r['texts'])
    return numbers, texts


def number(files: list, given: dict) -> dict:
    """Sets the `number` of every Script; {number: Script}.  `files`: lists of Scripts."""
    files = sorted(files, key=lambda scripts: scripts[0].event)
    fixed = {}
    for scripts in files:
        for s in scripts:
            s.number = s.event
            if s.event is not None:
                assert s.event not in fixed, f'event {s.event} is in two files'
                fixed[s.event] = s
    for scripts in files:
        for k, s in enumerate(scripts):
            n = given.get((scripts[0].event, k))
            if s.event is None and n is not None and n not in fixed:
                s.number, fixed[n] = n, s
    numbers = dict(fixed)
    for scripts in files:
        last = 0
        for s in scripts:
            if s.number is None:
                s.number = last + 1
                while s.number in numbers:
                    s.number += 1
                numbers[s.number] = s
            last = s.number
    return dict(sorted(numbers.items()))


def identify(numbers: dict, given: dict, ids: dict, taken: set, region: str = 'us') -> dict:
    """Sets the `id` of every Text; {id: Text}.  `taken`: ids of other owners."""
    cut = {i for row in ids['cut'].values() for i in row}
    reserved, by_id, by_text, last = taken | cut | set(given.values()), {}, {}, ids['first_text'] - 1
    for n, script in numbers.items():
        for k, text in enumerate(script.texts()):
            code, i = text.code(region), given.get((n, k))
            if i in by_id and by_id[i].code(region) != code:
                i = None                    # the text was edited: it gets an id of its own
            if i is None and code in by_text:
                text.id = by_text[code]
                continue
            if i is None:
                i = last + 1
                while i in reserved or i in by_id:
                    i += 1
            text.id = i
            by_id.setdefault(i, text)
            if i in ids['shared']:
                by_text.setdefault(code, i)
            else:
                last = i
    for script in numbers.values():
        rest = iter(ids['cut'].get(str(script.event), []))
        for text in script.cut:
            text.id = next(rest, None) or next(i for i in range(ids['first_text'], 1 << 16) if i not in reserved and i not in by_id)
            by_id[text.id] = text
    return by_id


def close(numbers: dict, ids: dict):
    """Adds the `end` that the original has after a jump, or after branches for every case, although
    nothing reaches it; or what `ids` says stands there: "none", or a jump to that script."""
    given = {n: k for k, row in ids['unreachable'].items() for n in row}
    for n, s in numbers.items():
        if s.falls or s.tail or s.commands[-1][0] == 'end':
            continue
        after = given.get(n, 'end')
        if after != 'none':
            s.commands.append(['goto', [numbers[int(after)]]] if after != 'end' and int(after) in numbers else ['end', []])


def assign(files: list, ids: dict, taken: set, region: str = 'us') -> tuple[dict, dict]:
    """({script number: Script}, {text id: Text})."""
    given_numbers, given_texts = _repeated(ids)
    numbers = number(files, given_numbers)
    by_id = identify(numbers, given_texts, ids, taken, region)
    close(numbers, ids)
    return numbers, by_id


def exceptions(files: list, want: dict, ids: dict, taken: set, fixed: set, region: str) -> dict:
    """The event_ids.jsonc that makes `assign` give the original ids: `want` = {id(Script): (number,
    [text ids])}, on top of those `ids` has.  `fixed`: ids other data names."""
    out = ids
    files = sorted(files, key=lambda scripts: scripts[0].event)

    def first_wrong_number():
        number(files, _repeated(out)[0])
        for scripts in files:
            for k, s in enumerate(scripts):
                if s.number != want[id(s)][0]:
                    return 'numbers', scripts[0].event, k, want[id(s)][0]

    def first_wrong_text():
        for n, s in numbers.items():
            for k, (t, i) in enumerate(zip(s.texts(), want[id(s)][1], strict=True)):
                if t.id != i:
                    return 'texts', n, k, i
    while (w := first_wrong_number()):
        out[w[0]].setdefault(str(w[1]), {})[str(w[2])] = w[3]
    numbers = number(files, _repeated(out)[0])
    for n, s in numbers.items():
        for k, i in enumerate(want[id(s)][1]):
            if i in fixed:
                out['texts'].setdefault(str(n), {})[str(k)] = i
    while True:
        identify(numbers, _repeated(out)[1], out, taken, region)
        if not (w := first_wrong_text()):
            break
        out[w[0]].setdefault(str(w[1]), {})[str(w[2])] = w[3]
    for key in ('numbers', 'texts'):
        out[key] = {n: out[key][n] for n in sorted(out[key], key=int)}
    return out


def read(region: str) -> list:
    """The .evt files of a base region, parsed."""
    files = []
    for path in sorted(glob.glob(os.path.join(events.directory(region), '*.evt'))):
        if os.path.abspath(path) == eventlib.PATH:
            continue
        with open(path, encoding='utf-8') as f:
            src = f.read()
        stem = os.path.splitext(os.path.basename(path))[0]
        if src.startswith('.entries') or stem.isdigit() and eventfile.file_name(int(stem)) != stem:
            raise SystemExit(f'{path} is in an old format; export the events again:\n'
                             f'  python3 tools/export_events.py --force --region {region}')
        files.append(eventfile.parse(src, os.path.relpath(path, paths.ROOT)))
    return files


def other_ids(region: str) -> set:
    """Text ids the events must leave alone."""
    import export_text_pool
    return textpool.run_ids(region) | export_text_pool.mail_ids()


@functools.cache
def build(region: str) -> tuple[dict, dict]:
    """({script number: Script}, {text id: code}) of a region.  Next to another base region, JP has
    only the texts (events/jp/<event>.txt); one without a translation keeps the base text."""
    base = rom.base_region() if region == 'jp' else region
    files, ids = read(base), jsonc.load_jsonc(PATH)
    numbers, by_id = assign(files, ids, other_ids(base), base)
    texts = {i: t.code(region) for i, t in by_id.items()}
    if base != region:
        for scripts in files:
            for text, translated in eventfile.translation(scripts, region):
                code = translated.code(region)
                texts[text.id] = code
    ordered = sorted(texts)
    for i, after in zip(ordered, ordered[1:]):
        if i in ids['next'] and texts[i] == texts[after]:
            del texts[i]                    # shows the next id's string
    return numbers, texts
