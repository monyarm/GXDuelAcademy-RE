#!/usr/bin/env python3
"""Extract the built-in sound effects into src/data/sfx_direct.json
(committed source data, ROM-derived): one entry per sound id 0.. (ids with bit 13 set
come from the archive instead, _F_080F091C), each playing the
sample of the direct PCM bank with its number (src/audio/direct/<name>.wav) once:

  {"name": name, "volume": v, "params": [priority, channels, a, b]}

ROM (file offsets): 0xF2710, 36-byte records {u32 track[8], u8 params[4]}
(only track 4 used; params[0] is compared with the priority of the playing
channel, params[1] is a channel mask, a and b unknown), then one 7-byte
track per record: 00 68 sample 80 volume 01 FF; zero padding to 16 bytes.
The record count follows from the first track pointer.  Never overwrites
an existing file unless --force, which keeps the names."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom, sound  # noqa: E402

OUT = sound.EFFECTS
TABLE, RECORD, TRACK, SLOT = 0xF2710, 36, 7, 4


def track(sample: int, volume: int) -> bytes:
    return bytes([0x00, 0x68, sample, 0x80, volume, 0x01, 0xFF])


def extract() -> list:
    names = sound.effect_names() if os.path.exists(OUT) else []
    region = rom.current_region()
    offs = __import__('gxda.region_offsets', fromlist=['']).offsets_for(region)
    table_off = offs.map_offset(TABLE)
    first = struct.unpack('<I', rom.read_region(region, table_off + 4 * SLOT, 4))[0] - paths.ROM_BASE
    out = []
    for k in range((first - table_off) // RECORD):
        rec = rom.read_region(region, table_off + RECORD * k, RECORD)
        ptrs = struct.unpack_from('<8I', rec)
        assert ptrs[SLOT] - paths.ROM_BASE == first + TRACK * k and not any(ptrs[:SLOT] + ptrs[SLOT + 1:]), k
        t = rom.read_region(region, first + TRACK * k, TRACK)
        assert t == track(k, t[4]), k
        out.append({'name': names[k] if k < len(names) else f'sfx_{k:02d}', 'volume': t[4], 'params': list(rec[32:])})
    return out


def main() -> int:
    if os.path.exists(OUT) and '--force' not in sys.argv:
        return 0
    entries = extract()
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('[\n' + ',\n'.join(' ' + json.dumps(e) for e in entries) + '\n]\n')
    return 0


if __name__ == '__main__':
    sys.exit(main())
