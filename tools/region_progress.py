#!/usr/bin/env python3
"""Per-object build progress against a target region ROM.

Reads the linker map of a region build, extracts each object's `.rom` bytes
and `.rel.rom` relocations, and checks whether the object's unmasked bytes
occur in the target ROM (relocation bytes are wildcards, since addresses and
branch displacements depend on layout).  This gives an object-by-object
benchmark before the full ROM is byte-identical.
"""

import argparse
import collections
import json
import os
import re
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths  # noqa: E402

MAP_LINE = re.compile(r'^ \.rom\s+(0x[0-9a-fA-F]+)\s+(0x[0-9a-fA-F]+)\s+(\S+)$')
RELOC_WIDTH = {
    2: 4,      # R_ARM_ABS32
    10: 4,     # R_ARM_THM_CALL
    40: 4,     # R_ARM_V4BX
    102: 2,    # R_ARM_THM_JUMP11
    103: 2,    # R_ARM_THM_JUMP8
}


def parse_elf_object(path: str):
    """Return (.rom bytes, [(offset, width, type), ...]) for an ELF32 LE object."""
    with open(path, 'rb') as f:
        data = f.read()
    if data[:4] != b'\x7fELF' or data[4] != 1 or data[5] != 1:
        raise ValueError(f'{path}: not an ELF32 little-endian object')
    shoff = struct.unpack_from('<I', data, 0x20)[0]
    shentsize = struct.unpack_from('<H', data, 0x2e)[0]
    shnum = struct.unpack_from('<H', data, 0x30)[0]
    shstrndx = struct.unpack_from('<H', data, 0x32)[0]

    sections = []
    for i in range(shnum):
        off = shoff + i * shentsize
        name, typ, flags, addr, soff, size, link, info, align, entsize = \
            struct.unpack_from('<IIIIIIIIII', data, off)
        sections.append((name, typ, soff, size, link, info, entsize))

    _, _, str_off, str_size, _, _, _ = sections[shstrndx]
    strtab = data[str_off:str_off + str_size]

    def sname(idx):
        end = strtab.find(b'\0', idx)
        return strtab[idx:end].decode('ascii', 'replace')

    names = [sname(s[0]) for s in sections]
    try:
        rom_idx = names.index('.rom')
    except ValueError as e:
        raise ValueError(f'{path}: no .rom section') from e
    _, _, rom_off, rom_size, _, _, _ = sections[rom_idx]
    rom = data[rom_off:rom_off + rom_size]

    relocs = []
    for i, name in enumerate(names):
        if name != '.rel.rom':
            continue
        _, typ, soff, size, _, _, entsize = sections[i]
        if typ == 9:            # SHT_REL
            step = entsize or 8
            for off in range(soff, soff + size, step):
                r_off, r_info = struct.unpack_from('<II', data, off)
                r_type = r_info & 0xff
                relocs.append((r_off, RELOC_WIDTH.get(r_type, 4), r_type))
        elif typ == 4:          # SHT_RELA
            step = entsize or 12
            for off in range(soff, soff + size, step):
                r_off, r_info, _ = struct.unpack_from('<III', data, off)
                r_type = r_info & 0xff
                relocs.append((r_off, RELOC_WIDTH.get(r_type, 4), r_type))
    return rom, relocs


def mask_bytes(size: int, relocs):
    mask = bytearray(size)
    for off, width, _ in relocs:
        for i in range(off, min(off + width, size)):
            mask[i] = 1
    return mask


def _find_exact(target: bytes, rom: bytes, hint: int):
    j = target.find(rom, hint)
    if j < 0 and hint > 0:
        j = target.find(rom, 0, hint)
    return j


def match_masked(target: bytes, rom: bytes, relocs, hint: int = 0):
    """Return (matched, exact, all_reloc, next_hint).  Unmasked bytes must match.

    Objects are checked in link order; using the previous match as the search
    start makes the common monotonic case scan the ROM once rather than once
    per object.  A match before the hint is still found by wrapping around.
    """
    n = len(rom)
    if n == 0:
        return True, True, False, hint
    mask = mask_bytes(n, relocs)
    segs = []
    i = 0
    while i < n:
        if mask[i]:
            i += 1
            continue
        j = i
        while j < n and not mask[j]:
            j += 1
        segs.append((i, j))
        i = j
    if not segs:
        j = _find_exact(target, rom, hint)
        if j >= 0:
            return True, True, False, j
        return None, False, True, hint  # fully relocated table: cannot anchor
    start, end = max(segs, key=lambda se: se[1] - se[0])
    anchor = rom[start:end]
    tlen = len(target)
    for lo, hi in ((hint, tlen), (0, hint)):
        pos = lo
        while pos < hi:
            j = target.find(anchor, pos, hi)
            if j < 0:
                break
            cand = j - start
            if cand >= 0 and cand + n <= tlen:
                ok = True
                for s, e in segs:
                    if target[cand + s:cand + e] != rom[s:e]:
                        ok = False
                        break
                if ok:
                    exact = target[cand:cand + n] == rom
                    return True, exact, False, cand
            pos = j + 1
    return False, False, False, hint


def kind_of(path: str) -> str:
    if '/func/' in path or '/c/' in path:
        return 'function'
    return 'data'


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('region', nargs='?', default='jp')
    parser.add_argument('--rom', help='target region ROM (default roms/<region>.gba)')
    parser.add_argument('--map', help='linker map (default tmp/rebuilt_<region>.map)')
    parser.add_argument('--top', type=int, default=25,
                        help='number of largest unmatched objects to list (default 25)')
    parser.add_argument('--all', action='store_true', help='list every unmatched object')
    parser.add_argument('--json', help='write per-object results as JSON')
    args = parser.parse_args()

    rom_path = args.rom or os.path.join(paths.ROMS_DIR, f'{args.region}.gba')
    map_path = args.map or os.path.join(paths.ROOT, 'tmp', f'rebuilt_{args.region}.map')
    if not os.path.exists(rom_path):
        print(f'target ROM not found: {rom_path}', file=sys.stderr)
        return 2
    if not os.path.exists(map_path):
        print(f'region map not found: {map_path} (build tmp/rebuilt_{args.region}.raw first)',
              file=sys.stderr)
        return 2
    target = open(rom_path, 'rb').read()

    objects = []
    for line in open(map_path, encoding='utf-8'):
        m = MAP_LINE.match(line)
        if m:
            addr = int(m.group(1), 16)
            size = int(m.group(2), 16)
            path = m.group(3)
            if path.startswith('tmp/'):
                objects.append((addr, size, path))

    stats = collections.defaultdict(lambda: collections.Counter())
    rows = []
    hint = 0
    for addr, map_size, path in objects:
        full = os.path.join(paths.ROOT, path)
        if not os.path.exists(full):
            print(f'missing object: {path}', file=sys.stderr)
            return 1
        rom_bytes, relocs = parse_elf_object(full)
        if len(rom_bytes) != map_size:
            # trust the object unless it is empty in the map
            pass
        kind = kind_of(path)
        matched, exact, all_reloc, hint = match_masked(target, rom_bytes, relocs, hint)
        stats[kind]['total'] += 1
        stats[kind]['total_bytes'] += len(rom_bytes)
        if all_reloc:
            stats[kind]['reloc_only'] += 1
            stats[kind]['reloc_only_bytes'] += len(rom_bytes)
        elif matched:
            stats[kind]['matched'] += 1
            stats[kind]['matched_bytes'] += len(rom_bytes)
            if exact:
                stats[kind]['exact'] += 1
            else:
                stats[kind]['masked'] += 1
        else:
            stats[kind]['unmatched'] += 1
            stats[kind]['unmatched_bytes'] += len(rom_bytes)
        rows.append({
            'path': path, 'offset': addr - 0x08000000, 'size': len(rom_bytes),
            'kind': kind, 'status': 'reloc_only' if all_reloc else
                      ('matched_exact' if exact else ('matched_masked' if matched else 'unmatched')),
            'jp_offset': hint if (matched and not all_reloc) else None,
        })

    print(f'{args.region.upper()} object progress against {os.path.relpath(rom_path, paths.ROOT)}')
    for kind in ('function', 'data'):
        s = stats[kind]
        checked = s['matched'] + s['unmatched']
        total = s['total']
        pct = (100.0 * s['matched'] / checked) if checked else 100.0
        print(f'{kind:8s}: {s["matched"]}/{checked} matched ({pct:5.1f}%), '
              f'{s["matched_bytes"]}/{s["matched_bytes"] + s["unmatched_bytes"]} bytes, '
              f'{s["exact"]} exact, {s["masked"]} masked-only, '
              f'{s["reloc_only"]} reloc-only ({s["reloc_only_bytes"]} bytes), '
              f'{s["unmatched"]} unmatched ({s["unmatched_bytes"]} bytes)')
    total_checked = sum(stats[k]['matched'] + stats[k]['unmatched'] for k in ('function', 'data'))
    total_matched = sum(stats[k]['matched'] for k in ('function', 'data'))
    print(f'overall : {total_matched}/{total_checked} matched '
          f'({100.0 * total_matched / total_checked if total_checked else 100.0:.1f}%), '
          f'{sum(stats[k]["total_bytes"] for k in ("function", "data"))} bytes total')

    unmatched = [r for r in rows if r['status'] == 'unmatched']
    unmatched.sort(key=lambda r: (-r['size'], r['offset']))
    shown = unmatched if args.all else unmatched[:args.top]
    if shown:
        print(f'unmatched objects ({len(unmatched)}, showing {len(shown)}):')
        for r in shown:
            print(f'  {r["size"]:8d}  {r["offset"]:08X}  {r["path"]}')
    reloc_only = [r for r in rows if r['status'] == 'reloc_only']
    if reloc_only:
        print(f'reloc-only tables ({len(reloc_only)}, not byte-checkable):')
        for r in reloc_only:
            print(f'  {r["size"]:8d}  {r["offset"]:08X}  {r["path"]}')

    if args.json:
        with open(args.json, 'w', encoding='utf-8') as f:
            json.dump(rows, f, indent=1)
    return 0 if not unmatched else 1


if __name__ == '__main__':
    sys.exit(main())
