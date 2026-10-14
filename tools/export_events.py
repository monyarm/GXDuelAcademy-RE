#!/usr/bin/env python3
"""Export the event scripts as src/data/events/<first index>.evt (gitignored,
ROM-derived; format in gxda/events.py).  Never overwrites unless --force;
checks that every file encodes back to the ROM bytes."""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import events, rom  # noqa: E402


def main() -> int:
    force = '--force' in sys.argv
    if os.path.isdir(events.DIR) and os.listdir(events.DIR) and not force:
        return 0
    os.makedirs(events.DIR, exist_ok=True)
    spec, en = events.registry(), events.enums()
    out = bytearray()
    for ev in events.decode():
        path = os.path.join(events.DIR, f"{ev['entries'][0]:04d}.evt")
        text = events.to_text(ev, spec, en)
        assert events.parse(text, spec, en, path) == ev, path
        out += events.encode(ev)
        with open(path, 'w', encoding='utf-8') as f:
            f.write(text)
    assert bytes(out) == rom.read(events.STREAM, events.END - events.STREAM)
    print(f'Exported events -> {events.DIR}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
