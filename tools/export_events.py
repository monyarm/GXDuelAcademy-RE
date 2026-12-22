#!/usr/bin/env python3
"""Export the event scripts as src/data/events/<first index>.evt for a region
(src/data/events/jp/ for jp; gitignored, ROM-derived; format in
gxda/events.py).  Never overwrites unless --force; checks that every file
encodes back to the region ROM bytes."""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import events, rom  # noqa: E402


def export_region(region: str = 'us', force: bool = False) -> int:
    directory = events.directory(region)
    if os.path.isdir(directory) and os.listdir(directory) and not force:
        return 0
    os.makedirs(directory, exist_ok=True)
    spec, en = events.registry(), events.enums()
    table, stream, end = events.layout(region)
    texts = lambda tid: events.text(tid, region)
    out = bytearray()
    for ev in events.decode(region):
        path = os.path.join(directory, f"{ev['entries'][0]:04d}.evt")
        text = events.to_text(ev, spec, en, texts=texts)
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
