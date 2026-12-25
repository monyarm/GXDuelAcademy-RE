#!/usr/bin/env python3
"""Attribute differing ROM bytes to functions, and report symbol address shifts.

Compares rebuilt_<region>.gba against roms/<region>.gba and maps each differing
byte to the nearest preceding symbol in tmp/rebuilt_<region>.elf (US falls back
to tmp/rebuilt.elf).  Also reports placeholder functions whose linked address
differs from the address in their name (F_08XXXXXX), which shows where a layout
change starts and ends.

Usage: python3 tools/funcdiff.py [region ...] [--max-symbols N] [--max-offsets N]
       python3 tools/funcdiff.py --orig ROM --rebuilt ROM [--elf ELF] [--no-shifts]
"""

import argparse
import bisect
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths  # noqa: E402

CHUNK = 4096
REGS = ('us', 'eu', 'jp')
PLACEHOLDER = re.compile(r'^_?F_([0-9A-Fa-f]{8})$')


def load_symbols(elf_path):
    """[(file_offset, name)] of code symbols in ROM order."""
    out = subprocess.run(['arm-none-eabi-nm', '-n', elf_path],
                         capture_output=True, text=True, check=True).stdout
    symbols = []
    for line in out.splitlines():
        parts = line.split()
        if len(parts) != 3 or parts[1] not in 'Tt':
            continue
        try:
            addr = int(parts[0], 16)
        except ValueError:
            continue
        name = parts[2]
        if not (paths.ROM_BASE <= addr < 0x0A000000):
            continue
        if '.L' in name or '$' in name:
            continue
        symbols.append((addr - paths.ROM_BASE, name))
    symbols.sort()
    return symbols


def differing_offsets(orig, rebuilt, chunk=CHUNK):
    """Yield file offsets of differing bytes (and the tail if lengths differ)."""
    n = min(len(orig), len(rebuilt))
    for start in range(0, n, chunk):
        a = orig[start:start + chunk]
        b = rebuilt[start:start + chunk]
        if a != b:
            for i in range(len(a)):
                if a[i] != b[i]:
                    yield start + i
    if len(orig) != len(rebuilt):
        yield from range(n, max(len(orig), len(rebuilt)))


def attribute_diffs(orig, rebuilt, symbols, max_offsets=8):
    """Map differing bytes to symbols.

    Returns (total_bytes, [{name, start, count, offsets}], unattributed) in
    first-difference order; offsets are the first few in each symbol.
    """
    starts = [s[0] for s in symbols]
    by_name = {}
    order = []
    unattributed = 0
    total = 0
    lengths_differ = len(orig) != len(rebuilt)
    for off in differing_offsets(orig, rebuilt):
        total += 1
        if lengths_differ and off >= min(len(orig), len(rebuilt)):
            unattributed += 1
            continue
        idx = bisect.bisect_right(starts, off) - 1
        if idx < 0:
            unattributed += 1
            continue
        start, name = symbols[idx]
        entry = by_name.get(name)
        if entry is None:
            entry = {'name': name, 'start': start, 'count': 0, 'offsets': []}
            by_name[name] = entry
            order.append(entry)
        entry['count'] += 1
        if len(entry['offsets']) < max_offsets:
            entry['offsets'].append(off)
    return total, order, unattributed


def shift_events(symbols):
    """Transitions of (linked offset - offset encoded in F_08XXXXXX name)."""
    events = []
    last_delta = 0
    last_name = None
    for off, name in symbols:
        m = PLACEHOLDER.match(name)
        if not m:
            continue
        expected = int(m.group(1), 16) - paths.ROM_BASE
        delta = off - expected
        if delta != last_delta:
            events.append((name, off, expected, delta, last_delta, last_name))
            last_delta = delta
        last_name = name
    return events


def find_elf(region):
    path = os.path.join(paths.ROOT, 'tmp', f'rebuilt_{region}.elf')
    if region == 'us' and not os.path.exists(path):
        path = os.path.join(paths.ROOT, 'tmp', 'rebuilt.elf')
    return path if os.path.exists(path) else None


def report(region, orig_path, rebuilt_path, elf_path, max_symbols,
           max_offsets, shifts):
    for path, what in ((orig_path, 'original'), (rebuilt_path, 'rebuilt')):
        if not os.path.exists(path):
            print(f'{region}: missing {what} ROM {path}')
            return 1
    with open(orig_path, 'rb') as f:
        orig = f.read()
    with open(rebuilt_path, 'rb') as f:
        rebuilt = f.read()
    symbols = load_symbols(elf_path) if elf_path else []
    status = 0
    if orig == rebuilt:
        print(f'{region}: Perfect match ({len(orig)} bytes)')
    else:
        status = 1
        total, entries, unattributed = attribute_diffs(
            orig, rebuilt, symbols, max_offsets)
        print(f'{region}: {total} differing bytes '
              f'({len(orig)} vs {len(rebuilt)}): '
              f'{len(entries)} symbol(s)'
              + (f', {unattributed} unattributed' if unattributed else ''))
        for entry in entries[:max_symbols]:
            offs = ' '.join(f'{o:08X}' for o in entry['offsets'])
            more = ' ...' if entry['count'] > len(entry['offsets']) else ''
            print(f"  {entry['name']} @ {entry['start']:08X}: "
                  f"{entry['count']} byte(s) at {offs}{more}")
        if len(entries) > max_symbols:
            print(f'  ... {len(entries) - max_symbols} more symbol(s)')
    if shifts and symbols:
        events = shift_events(symbols)
        if events:
            print(f'{region}: function address shifts')
            for name, off, expected, delta, old, prev in events:
                since = f' (was {old:+d} since {prev})' if prev else ''
                print(f'  {name}: linked {paths.ROM_BASE + off:08X}, '
                      f'name {paths.ROM_BASE + expected:08X}, '
                      f'{delta:+d} bytes{since}')
    return status


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument('regions', nargs='*', choices=REGS,
                    help='regions to check (default: built ones)')
    ap.add_argument('--orig')
    ap.add_argument('--rebuilt')
    ap.add_argument('--elf', help='symbol ELF for --orig/--rebuilt')
    ap.add_argument('--max-symbols', type=int, default=20)
    ap.add_argument('--max-offsets', type=int, default=8)
    ap.add_argument('--no-shifts', action='store_true')
    args = ap.parse_args()

    if args.orig or args.rebuilt:
        if not (args.orig and args.rebuilt):
            ap.error('--orig and --rebuilt must be given together')
        if not os.path.exists(args.orig):
            ap.error(f'no such ROM: {args.orig}')
        if not os.path.exists(args.rebuilt):
            ap.error(f'no such ROM: {args.rebuilt}')
        if args.elf and not os.path.exists(args.elf):
            ap.error(f'no such ELF: {args.elf}')
        return report('rom', args.orig, args.rebuilt, args.elf,
                      args.max_symbols, args.max_offsets, not args.no_shifts)

    regions = args.regions or [
        r for r in REGS
        if os.path.exists(os.path.join(paths.ROMS_DIR, f'{r}.gba'))
        and os.path.exists(os.path.join(paths.ROOT, f'rebuilt_{r}.gba'))]
    if not regions:
        ap.error('no rebuilt ROMs found; build one first or pass --rebuilt')
    status = 0
    for region in regions:
        orig = os.path.join(paths.ROMS_DIR, f'{region}.gba')
        rebuilt = os.path.join(paths.ROOT, f'rebuilt_{region}.gba')
        if not os.path.exists(rebuilt):
            print(f'{region}: no rebuilt_{region}.gba')
            status = 1
            continue
        status |= report(region, orig, rebuilt, find_elf(region),
                         args.max_symbols, args.max_offsets,
                         not args.no_shifts and region == 'us')
    return status


if __name__ == '__main__':
    sys.exit(main())
