#!/usr/bin/env python3
"""Extract the starter decks into committed src/data/decks/starter/*.ydk
(explicit reset tool; `make export-starter-decks` passes --force).

ROM (file offsets): 0x17F451C four slots {u32 deck slot, u32 list, u32
entries, u32 name string} read by _F_080E15CC (fills the player's deck
slots and their names at new game); the lists are {u32 card ordinal, u32
copies} pairs from 0x17F3D44 on.  The block between the Wind and STATIC
lists (0x17F40EC..0x17F43D4) is referenced by nothing: unused.ydk.
Each .ydk header: `# gxda-starter slot=<n> name=<label of the name
string>` (the lists are stored in slot order), or `# gxda-starter unused
after=<slot>`; a card is repeated once per copy (`#alt=0` = zero copies).
Never overwrites unless --force."""

import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import cards, paths, rom  # noqa: E402

DIR = os.path.join(paths.DATA_DIR, 'decks', 'starter')
TABLE, SLOTS = 0x17F451C, 4
LISTS_START = 0x17F3D44
# name string bus address -> label (the attribute names come from
# format_types.py, STATIC is labeled in system_string.S)
NAME_LABELS = {0x0946BD48: 'attr_name_fire', 0x0946BD42: 'attr_name_water',
               0x0946BD54: 'attr_name_wind', 0x0946C498: 'deck_name_static'}


def tokens() -> dict:
    return {int(c['ordinal']): c['passcode'] for c in cards.load()}


def write(path: str, header: str, start: int, end: int, names: dict, pcs: dict) -> None:
    lines = [header, '#main']
    for a in range(start, end, 8):
        o, n = struct.unpack('<2I', rom.read(a, 8))
        tok = pcs.get(o, f'ORD:{o}')
        lines.append(f'# {names.get(o, "?")}')
        lines += [f'{tok} #alt=0'] if n == 0 else [tok] * n
    with open(path, 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines) + '\n')


def slots() -> list:
    return [struct.unpack('<4I', rom.read(TABLE + 16 * i, 16)) for i in range(SLOTS)]


def main() -> int:
    if os.path.isdir(DIR) and '--force' not in sys.argv:
        return 0
    os.makedirs(DIR, exist_ok=True)
    pcs = tokens()
    names = {int(c['ordinal']): c['name'] for c in cards.load()}
    used = []
    for slot, lst, n, name in slots():
        assert not used or paths.off(lst) > used[-1][0], 'lists not in slot order'
        start = paths.off(lst)
        label = NAME_LABELS[name]
        write(os.path.join(DIR, f'{label.split("_")[-1]}.ydk'), f'# gxda-starter slot={slot} name={label}',
              start, start + 8 * n, names, pcs)
        used.append((start, start + 8 * n, slot))
    # the gap between the lists nothing points at
    gaps = [(a[1], b[0], a[2]) for a, b in zip(used, used[1:]) if a[1] < b[0]]
    assert used[0][0] == LISTS_START and len(gaps) == 1, gaps
    start, end, after = gaps[0]
    write(os.path.join(DIR, 'unused.ydk'), f'# gxda-starter unused after={after}', start, end, names, pcs)
    print(f'Extracted {DIR}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
