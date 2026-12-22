#!/usr/bin/env python3
"""Generate a region's flat linker script and the list of the objects it builds itself.

Reads src/linker.ld, recursively inlines every INCLUDE (the code/data layout
fragments and generated run fragments), and redirects each object the region
builds itself (gxda.regions) from tmp/obj/<path>.o to tmp/region_obj/<region>/<path>.o.
All other objects are the shared base objects.  The list goes to OUT's .mk
(`REGION_OVERRIDES_<region> := ...`), which the Makefile includes.
"""

import argparse
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import jsonc, paths, regions as region_objects  # noqa: E402

INCLUDE_RE = re.compile(r'^\s*INCLUDE\s+(\S+)\s*$')
SORT_RE = re.compile(r'^\s*SORT_BY_NAME\((tmp/obj/\S+?\*\.o)\)\(\.rom\)')


def flatten(script: str, out: list, cfg: dict = None) -> None:
    cfg = cfg or {}
    base = os.path.basename(script)
    align = cfg.get('align_overrides', {}).get(base)
    gaps = cfg.get('gap_overrides', {})
    for line in open(script, encoding='utf-8'):
        m = INCLUDE_RE.match(line)
        if m:
            inc = m.group(1)
            flatten(os.path.join(paths.ROOT, inc), out, cfg)
            continue
        m = SORT_RE.match(line)
        if m:
            pattern = m.group(1)
            d, prefix = os.path.split(pattern[len('tmp/obj/'):-len('*.o')])
            listing = sorted(
                f[:-2] for f in os.listdir(os.path.join(paths.ASM_DIR, d))
                if f.endswith('.S'))
            for stem in listing:
                if stem.startswith(prefix):
                    out.append(f'tmp/obj/{d}/{stem}.o(.rom)\n')
            continue
        if align is not None:
            line = re.sub(r'\bALIGN\(16\)', f'ALIGN({align})', line)
        gm = re.search(r'\.\s*\+=\s*(0x[0-9A-Fa-f]+);', line)
        if gm and gm.group(1).lower() in gaps:
            line = re.sub(r'(?<=\+=\s)' + re.escape(gm.group(1)) + r'(?=;)', gaps[gm.group(1).lower()].upper(), line)
        out.append(line)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('region')
    parser.add_argument('out')
    parser.add_argument('--config', default=os.path.join(paths.DATA_DIR, 'regions.jsonc'))
    args = parser.parse_args()

    regions = jsonc.load_jsonc(args.config)
    if args.region not in regions:
        print(f'unknown region {args.region!r}; known: {", ".join(regions)}', file=sys.stderr)
        return 2
    objects = [p[len('tmp/obj/'):-2] for p in paths.rom_object_paths()]
    overrides = region_objects.overrides(args.region, objects)

    cfg = dict(regions[args.region])
    cfg['gap_overrides'] = {k.lower(): v for k, v in cfg.get('gap_overrides', {}).items()}
    lines = []
    flatten(paths.LINKER_SCRIPT, lines, cfg)
    text = ''.join(lines)

    for obj in overrides:
        old = f'tmp/obj/{obj}.o'
        new = f'tmp/region_obj/{args.region}/{obj}.o'
        pattern = re.compile(r'(?<![\w/])' + re.escape(old) + r'(?=[()\s])')
        text, n = pattern.subn(new, text)
        if n == 0:
            print(f'object override not found in linker layout: {obj}', file=sys.stderr)
            return 1
    for obj, al in cfg.get('align_before', {}).items():
        needle = f'{obj}.o(.rom)'
        lines2 = []
        for line in text.splitlines(True):
            if needle in line and not line.lstrip().startswith('.'):
                lines2.append(f'. = ALIGN({al});\n')
            lines2.append(line)
        text = ''.join(lines2)
    for obj, pad in cfg.get('pad_before', {}).items():
        needle = f'{obj}.o(.rom)'
        lines2 = []
        for line in text.splitlines(True):
            if needle in line and not line.lstrip().startswith('.'):
                lines2.append(f'. += 0x{(int(pad, 0) if isinstance(pad, str) else pad):X};\n')
            lines2.append(line)
        text = ''.join(lines2)

    for name, expr in cfg.get('symbol_aliases', {}).items():
        text += f'{name} = {expr};\n'

    os.makedirs(os.path.dirname(os.path.abspath(args.out)), exist_ok=True)
    with open(args.out, 'w', encoding='utf-8') as f:
        f.write(text)
    with open(os.path.splitext(args.out)[0] + '.mk', 'w', encoding='utf-8') as f:
        f.write(f'REGION_OVERRIDES_{args.region} := {" ".join(overrides)}\n')
    return 0


if __name__ == '__main__':
    sys.exit(main())
