#!/usr/bin/env python3
"""Export the event scripts as src/data/events/<first index>.evt for a region
(src/data/events/jp/ for jp; gitignored, ROM-derived; format in
gxda/events.py).  Never overwrites unless --force; checks that every file
encodes back to the region ROM bytes."""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import events, rom, textpool  # noqa: E402

FIRST_EVENT_TEXT = 1200     # the ids below are UI texts, with owners of their own


def unused_texts(decoded: list, spec: dict, region: str) -> dict:
    """{index in `decoded`: ids of the event strings no script uses}: each goes to the event that uses
    the nearest lower id."""
    import export_text_pool
    users = {}
    for k, ev in enumerate(decoded):
        for i in events.used_texts(ev, spec):
            users.setdefault(i, k)
    out, k = {}, None
    others = textpool.run_ids(region) | export_text_pool.mail_ids()
    for i in textpool.real_ids(region):
        if i in users:
            k = users[i]
        elif i >= FIRST_EVENT_TEXT and i not in others:
            out.setdefault(k, []).append(i)
    return out


def export_region(region: str = 'us', force: bool = False) -> int:
    directory = events.directory(region)
    if os.path.isdir(directory) and os.listdir(directory) and not force:
        return 0
    os.makedirs(directory, exist_ok=True)
    spec, en = events.registry(), events.enums()
    table, stream, end = events.layout(region)
    texts = lambda tid: events.text(tid, region)
    out = bytearray()
    decoded = events.decode(region)
    unused = unused_texts(decoded, spec, region)
    for k, ev in enumerate(decoded):
        path = os.path.join(directory, f"{ev['entries'][0]:04d}.evt")
        text = events.to_text(ev, spec, en, texts=texts, unused=unused.get(k, ()))
        assert events.parse(text, spec, en, path) == ev, path
        out += events.encode(ev)
        with open(path, 'w', encoding='utf-8') as f:
            f.write(text)
    assert bytes(out) == rom.read_region(region, stream, end - stream)
    print(f'Exported {region} events -> {directory}')
    return 0


def main() -> int:
    argv = sys.argv[1:]
    force = '--force' in argv
    region = 'us'
    if '--region' in argv:
        region = argv[argv.index('--region') + 1]
    return export_region(region, force)


if __name__ == '__main__':
    sys.exit(main())
