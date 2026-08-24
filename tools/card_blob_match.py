#!/usr/bin/env python3
"""Search documented card layouts using GX's own card order and stat table."""

import json
import struct
import sys
from pathlib import Path


CARD_STATS_BUS = 0x08F243CC
CARD_STATS_FILE = CARD_STATS_BUS - 0x08000000
CARD_COUNT = 1201


def words(data):
    return list(struct.unpack(f"<{CARD_COUNT}I", data[CARD_STATS_FILE:CARD_STATS_FILE + CARD_COUNT * 4]))


def decode(value):
    return {
        "def": value & 0x1FF,
        "atk": (value >> 9) & 0x1FF,
        "category": (value >> 18) & 3,
        "type": (value >> 20) & 0x1F,
        "level": (value >> 25) & 0xF,
        "attribute": (value >> 29) & 7,
    }


def search(rom, blob, alignment=1):
    found = []
    offset = rom.find(blob)
    while offset >= 0:
        if offset % alignment == 0:
            found.append(offset)
        offset = rom.find(blob, offset + 1)
    return found


def masked_search(rom, values, mask, limit=8):
    found = []
    for offset in range(0, len(rom) - len(values) * 4 + 1, 4):
        ok = True
        for index, expected in enumerate(values):
            actual = struct.unpack_from("<I", rom, offset + index * 4)[0]
            if (actual & mask) != (expected & mask):
                ok = False
                break
        if ok:
            found.append(offset)
            if len(found) == limit:
                break
    return found


def run_field_search(rom, records, name, values, width, stride=1):
    raw = b"".join(value.to_bytes(width, "little") for value in values)
    print(f"{name} full: " + ",".join(f"0x{x:06x}" for x in search(rom, raw, stride)[:8]))
    for count in (4, 8, 16, 32, 64):
        blob = raw[:count * width]
        found = search(rom, blob, stride)[:8]
        print(f"{name} chunk {count}: " + ",".join(f"0x{x:06x}" for x in found))


def main():
    if len(sys.argv) != 3:
        raise SystemExit("usage: card_blob_match.py GX_ROM GX_CARD_JSON")
    rom = Path(sys.argv[1]).read_bytes()
    cards = json.loads(Path(sys.argv[2]).read_text())
    packed = words(rom)
    decoded = [decode(value) for value in packed]

    print(f"GX cards: {len(cards)}; packed entries: {len(packed)}")
    print(f"CARD_STATS: file 0x{CARD_STATS_FILE:06x}, bus 0x{CARD_STATS_BUS:08x}, stride 4")
    for index in range(1, 9):
        print(index, cards[index - 1]["name"], f"{packed[index]:08x}", decoded[index])

    raw = b"".join(struct.pack("<I", value) for value in packed)
    print(f"packed full: " + ",".join(f"0x{x:06x}" for x in search(rom, raw, 4)[:8]))
    for count in (1, 2, 4, 8, 16, 32, 64, 128):
        found = search(rom, raw[:count * 4], 4)[:8]
        print(f"packed chunk {count}: " + ",".join(f"0x{x:06x}" for x in found))

    for label, mask in {
        "DEF": 0x000001FF,
        "ATK": 0x0003FE00,
        "level": 0x1E000000,
        "type": 0x01F00000,
        "metadata": 0xFFFF0000,
        "ATK_DEF": 0x0003FFFF,
        "all": 0xFFFFFFFF,
    }.items():
        found = masked_search(rom, packed[:32], mask)
        print(f"masked {label} first32: " + ",".join(f"0x{x:06x}" for x in found))

    fields = {
        "DEF u16": ([item["def"] * 10 for item in decoded[1:]], 2, 1),
        "ATK u16": ([item["atk"] * 10 for item in decoded[1:]], 2, 1),
        "level u8": ([item["level"] for item in decoded[1:]], 1, 1),
        "attribute u8": ([item["attribute"] for item in decoded[1:]], 1, 1),
        "type u8": ([item["type"] for item in decoded[1:]], 1, 1),
        "category u8": ([item["category"] for item in decoded[1:]], 1, 1),
    }
    for name, (values, width, stride) in fields.items():
        run_field_search(rom, decoded, name, values, width, stride)

    print("packed variants first16:")
    variants = {
        "byte-swapped": b"".join(struct.pack("<I", value)[::-1] for value in packed[:16]),
        "halfword-swapped": b"".join(struct.pack("<I", value)[2:4] + struct.pack("<I", value)[:2] for value in packed[:16]),
        "high-half": b"".join(struct.pack("<H", (value >> 16) & 0xFFFF) for value in packed[:16]),
        "low-half": b"".join(struct.pack("<H", value & 0xFFFF) for value in packed[:16]),
    }
    for name, blob in variants.items():
        print(f"{name}: " + ",".join(f"0x{x:06x}" for x in search(rom, blob)[:8]))


if __name__ == "__main__":
    main()
