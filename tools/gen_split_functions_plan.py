#!/usr/bin/env python3
"""Generate the "split referenced functions" plan from the current tree state.

Every pass of this decompilation decodes the functions the current sources
call directly, which in turn references further raw functions still emitted
by ``.incbin`` slices.  That backlog is re-derivable from the tree, so instead
of hand-writing the plan each round this tool scans the current state and
emits the next plan.

The tool reports, for each ``F_XXXXXXXX`` referenced by a ``bl`` in the
function sources but not yet decoded into a ``_F_XXXXXXXX.S`` file:
- the target bus address (and its matched layout label / slice),
- the calling file(s),
- the current ``.incbin`` slice that owns its bytes.

It writes a markdown plan (same template as the original hand-written one) so
the iterative work stays reproducible.

Usage:
  python3 tools/gen_split_functions_plan.py                               # stdout
  python3 tools/gen_split_functions_plan.py --out docs/superpowers/plans/split-referenced-functions.md
  python3 tools/gen_split_functions_plan.py --json                        # machine list

(``PLAN.md`` at the repo root is the separate cross-game duel-code analysis,
not a target for this generator.)
"""

import argparse
import glob
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths  # noqa: E402

FUNC_DIR = os.path.join(paths.ASM_DIR, 'func')

# All function-source files we scan for call targets.
# 'bl <name>' or 'bl 0x......' in a func file.
BL_RE = re.compile(r'\bbl\s+([A-Za-z_][A-Za-z0-9_]*|0x[0-9A-Fa-f]+)')
# A global label definition in a data source: 'Name:' at column zero.
LABEL_RE = re.compile(r'^([A-Za-z_][A-Za-z0-9_]*):\s*(?:@.*)?$')
# .incbin "original.gba", <off>, <size>  (off is a hex file offset; size may be
# a literal or a parenthesised expression, e.g. (0x0DE6C8 - 0x0DE6B8)).
INCBIN_RE = re.compile(
    r'\.incbin\s+"[^"]*",\s*(0x[0-9A-Fa-f]+)\s*,\s*(.*?)(?:\s+@.*)?$')
ROM_OFF_RE = re.compile(r'(0x[0-9A-Fa-f]+)')


def is_raw(addr_name):
    """True if neither an _F_<addr>.S function source nor an F_<addr>.c exists."""
    return f'_{addr_name}' not in paths.func_sources() and not glob.glob(
        os.path.join(paths.C_DIR, '**', f'{addr_name}.c'), recursive=True)


def parse_main_labels():
    """Return {label: (file_offset, slice_text)} for every .incbin-backed
    label in the layout's data sources.  A label precedes one or more .incbin
    lines; we record the slice starting at the label's file offset."""
    labels = {}
    current_label = None
    for path in paths.layout_files():
        fh = open(path, encoding='utf-8')
        for raw in fh:
            line = raw.rstrip('\n')
            m = LABEL_RE.match(line)
            if m:
                # Only remember labels that are about to own incbin bytes.
                current_label = m.group(1)
                continue
            m = INCBIN_RE.match(line.strip())
            if m:
                off = int(m.group(1), 16)
                size_text = m.group(2).strip()
                if current_label:
                    labels.setdefault(current_label, (off, size_text))
    return labels


def collect_targets():
    """Scan every func *.S for 'bl <t>', group callers per target.

    Returns {target_name: {'addr': int|None, 'callers': set}}.
    """
    targets = {}
    for stem, rel in sorted(paths.func_sources().items()):
        fn = stem + '.S'
        path = os.path.join(FUNC_DIR, rel + '.S')
        with open(path, encoding='utf-8') as fh:
            for line in fh:
                for m in BL_RE.finditer(line):
                    t = m.group(1)
                    entry = targets.setdefault(
                        t, {'addr': None, 'callers': set()})
                    entry['callers'].add(fn)
                    if t.startswith('F_') and entry['addr'] is None:
                        entry['addr'] = int(t[2:], 16) - paths.ROM_BASE
    return targets


def raw_backlog(labels_by_name):
    """Return the raw targets (referenced but not decoded), sorted by address.

    Each element: {name, addr_bus, addr_off, slice_off, slice_size, callers}.
    """
    backlog = []
    for name, info in sorted(collect_targets().items(),
                             key=lambda kv: (kv[1]['addr'] is None, kv[1]['addr'])):
        m = re.fullmatch(r'F_([0-9A-Fa-f]{8})', name)
        if not m:
            continue  # semantic labels (IncrementDP etc.) are already decoded
        if not is_raw(name):
            continue  # already decoded into _F_XXXXXXXX.S
        addr_bus = int(m.group(1), 16)
        slice_off, slice_size = labels_by_name.get(name, (None, None))
        backlog.append({
            'name': name,
            'addr_bus': addr_bus,
            'addr_off': addr_bus - paths.ROM_BASE,
            'slice_off': slice_off,
            'slice_size': slice_size,
            'callers': sorted(info['callers']),
        })
    return backlog


def render_plan(backlog, script):
    lines = []
    a = lines.append
    a('# Split Referenced Functions Implementation Plan')
    a('')
    a('> **For agentic workers:** REQUIRED SUB-SKILL: Use '
      'superpowers:subagent-driven-development (recommended) or '
      'superpowers:executing-plans to implement this plan task-by-task. '
      'Steps use checkbox (`- [ ]`) syntax for tracking.')
    a('')
    a('**Goal:** Disassemble every function directly referenced by the current '
      'function sources, move each raw function body into an address-named '
      'assembly file, and preserve a byte-identical ROM.')
    a('')
    a('**Architecture:** `src/linker.ld` is the authoritative ROM layout. Each '
      'newly split dependency owns its exact contiguous ROM range in '
      '`src/asm/func/_F_XXXXXXXX.S`; `src/linker.ld` lists its object at the '
      'original cursor and retains separate `.incbin` slices for surrounding '
      'bytes. Existing DP functions remain in their current files.')
    a('')
    a('**Tech Stack:** ARM/Thumb GBA assembly, GNU ARM binutils, Ghidra, Python '
      'ROM tooling, Make.')
    a('')
    a('**Spec:** `AGENTS.md`, especially the `Assembly Functions` and '
      '`Build And Verify` sections.')
    a('')
    a('## Global Constraints')
    a('')
    a('- The rebuilt ROM must remain byte-for-byte identical to `original.gba`.')
    a('- Every replaced byte range has exactly one source owner.')
    a('- Use ROM file offsets for `.incbin` ranges; convert to GBA bus addresses '
      'only for Ghidra analysis.')
    a('- Preserve ARM/Thumb mode, instruction widths, alignment, literal-pool '
      'placement, and embedded data.')
    a('- Use `.ltorg` (or explicit `.word`) only where the original ROM contains '
      'the corresponding literal pool, including mid-function pools and their '
      'alignment pads.')
    a('- Keep existing DP files named `incrementDP.S`, `decrementDP.S`, '
      '`setDP.S`, and `calculateDP.S`.')
    a('- Name new dependency files `_F_XXXXXXXX.S` with uppercase hexadecimal '
      'digits.')
    a('- Use one fresh subagent per function, strictly sequentially; do not '
      'dispatch the next worker until the previous worker\'s verification '
      'passes.')
    a('- Run `make verify` after every worker\'s change.')
    a('- Do not commit `tmp/`, `rebuilt.gba`, or other generated artifacts.')
    a('')
    a('## Function Inventory')
    a('')
    a('The current function sources reference the following raw functions. '
      'Each is still emitted by a `.incbin` slice and is not yet decoded into '
      '`_F_XXXXXXXX.S`. Generated by `tools/gen_split_functions_plan.py`.')
    a('')
    a('| Target | Current caller(s) | Current candidate slice |')
    a('|---|---|---|')
    for b in backlog:
        slice_off = b['slice_off']
        if slice_off is None:
            slice_text = '*unchanged / not a raw slice*'
        else:
            size = b['slice_size']
            slice_text = f'`0x{slice_off:06X}, {size}`' if size else (
                f'`0x{slice_off:06X}`')
        callers = ', '.join(b['callers'])
        a(f'| `{b["name"]}` | `{callers}` | {slice_text} |')
    a('')
    a('The listed sizes are current raw layout slices, not assumed function '
      'boundaries. Every worker must confirm the actual end in Ghidra and '
      'split any surrounding bytes into residual `.incbin` ranges.')
    a('')
    a('## Shared Worker Protocol')
    a('')
    a('Every function task below uses this exact sequence, with only the target '
      'address and file changing:')
    a('')
    a('1. Before the first worker, run `make disassemble` if `tmp/rom.s` does '
      'not already exist. Then dispatch one fresh implementation subagent for '
      'the target. The subagent must inspect `src/linker.ld`, all current '
      'function callers, `tmp/rom.s`, the original ROM, and the checked-in '
      'Ghidra project.')
    a('2. Confirm the target\'s entry mode, exact first byte and first byte '
      'after the function, all reachable branches, literal pools, jump tables, '
      'inline data, and any adjacent function.')
    a('3. Create `src/asm/func/_F_XXXXXXXX.S` with `.file`, the correct `.arm` '
      'or `.thumb` directive, the `F_XXXXXXXX` entry label, decoded '
      'instructions, and explicitly owned raw directives for bytes that cannot '
      'safely be decoded.')
    a('4. Replace the target\'s raw portion in its data source with '
      '`.include "func/_F_XXXXXXXX.S"`. Remove a duplicate function label from '
      'the layout; preserve only necessary labels for surrounding non-function '
      'data.')
    a('5. Ensure the new file emits exactly the bytes assigned to it. If the '
      'old `.incbin` contained bytes before or after the function, leave those '
      'bytes in separate `.incbin` ranges at the original cursor positions.')
    a('6. The subagent runs `make verify` and reports the result and the '
      'verified file-offset range.')
    a('7. The coordinator reviews the diff, checks ownership and style against '
      'the existing DP files, reruns `make verify`, and dispatches the next '
      'worker only after it passes.')
    a('')
    a('Do not recursively expand the target list when a newly decoded '
      'dependency calls another raw function. Record such calls using existing '
      '`F_XXXXXXXX` symbols, but keep this plan scoped to the raw functions the '
      'current sources reference. Re-run this generator after a pass completes '
      'to refresh the backlog.')
    a('')
    a('## Tasks')
    a('')
    for i, b in enumerate(backlog, start=1):
        a(f'### Task {i}: Split `{b["name"]}`')
        a('')
        a('**Files:**')
        a('- Create: `src/asm/func/_F_%s.S`' % b['name'][2:])
        a('- Modify: `src/linker.ld`')
        a(f'- Inspect: ' + ', '.join(f'`src/asm/func/{c}`' for c in b['callers']))
        a('')
        a(f'- [ ] Use the shared worker protocol for `{b["name"]}` at bus '
          f'`0x{b["addr_bus"]:08X}` (file `0x{b["addr_off"]:06X}`).')
        a('- [ ] Analyze the full current candidate slice; do not assume the '
          'slice size is the function end. Confirm the true end in Ghidra and '
          'split any residual bytes into a separate `.incbin`.')
        a('- [ ] Preserve the exact boundary against the neighbouring label(s) '
          'and any literal pool or padding.')
        a('- [ ] Run `make verify` before the next task.')
        a('')
    a('### Task %d: Final Ownership and Regression Review' % (len(backlog) + 1))
    a('')
    a('**Files:**')
    a('- Inspect: `src/linker.ld`')
    a('- Inspect: `src/asm/func/*.S`')
    a('- Inspect: `AGENTS.md`')
    a('- Inspect: `RE/GX.gpr`, `RE/GX.rep`')
    a('')
    a('- [ ] Confirm each new `_F_XXXXXXXX.S` file is included exactly once.')
    a('- [ ] Confirm each include is at the original ROM cursor and every '
      'residual `.incbin` begins immediately after the preceding owned range.')
    a('- [ ] Check that no function file absorbs a neighboring function, literal '
      'pool, jump table, padding region, or generated data without explicit '
      'ownership.')
    a('- [ ] Run `make verify` and require `tools/romdiff.py` to report no '
      'differences.')
    a('')
    a(f'<!-- generated by {script} -->')
    return '\n'.join(lines)


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--out', metavar='PATH',
                    help='write the plan to PATH instead of stdout')
    ap.add_argument('--json', action='store_true',
                    help='emit the raw backlog as JSON')
    args = ap.parse_args(argv)

    labels = parse_main_labels()
    backlog = raw_backlog(labels)

    if args.json:
        import json
        print(json.dumps(backlog, indent=2))
        return 0

    if not backlog:
        print('No raw referenced functions remain; the tree is fully decoded '
              'for the current function sources.', file=sys.stderr)
        return 0

    plan = render_plan(backlog, os.path.basename(__file__))
    if args.out:
        with open(args.out, 'w', encoding='utf-8') as fh:
            fh.write(plan)
        print(f'Wrote {len(backlog)} task(s) to {args.out}',
              file=sys.stderr)
    else:
        print(plan)
    return 0


if __name__ == '__main__':
    main()
