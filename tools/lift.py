#!/usr/bin/env python3
"""Bulk-decompile the Thumb function sources with asmlift.

For every src/asm/func/*.S (after the build's preprocessing, from
tmp/preprocessed/asm/func; run `make` first):
  1. convert it to agbcc-style text asmlift reads (`.thumb_func` name label,
     `ldr rX, =expr` turned into labelled pool words at each `.ltorg`, GAS
     order: first use, identical expressions shared);
  2. assemble the converted text alone (with const.inc, so RAM names become
     numbers; ROM labels stay relocations) as the target object, and check it
     equals the original source assembled the same way;
  3. run asmlift --score-against the target; record match / mismatch / error.

  python3 tools/lift.py [--only NAME,...] [--min-insns N] [--max-insns N] [--jobs N] [--cflags FLAGS]
  python3 tools/lift.py --apply [--only ...]

Writes tmp/lift/<func>/{in.s,target.o,out.c,log.txt} and tmp/lift/results.json
(merged across runs).  --apply moves the matches into the build: src/c/<name>.c
(global.h + the declarations asmlift fitted + its C), main.S includes c/<name>.s
in place of func/<stem>.S, and the .S is deleted.  Functions with a second
global label inside (an entry other code branches to) are left in asm."""

import argparse
import concurrent.futures as cf
import json
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths  # noqa: E402

ROOT = paths.ROOT
PRE = os.path.join(ROOT, 'tmp', 'preprocessed', 'asm', 'func')
OUT = os.path.join(ROOT, 'tmp', 'lift')
ASMLIFT = os.path.join(ROOT, 'tools', 'asmlift', 'node_modules', '.bin', 'asmlift')
ELF = os.path.join(ROOT, 'tmp', 'rebuilt.elf')
SYM_ELF = os.path.join(OUT, 'symbols.elf')
AS = ['arm-none-eabi-as', '-mcpu=arm7tdmi', '-mthumb-interwork', '-I', os.path.join(ROOT, 'tmp', 'preprocessed', 'asm'),
      '-I', os.path.join(ROOT, 'tmp', 'generated')]
LDR_EQ = re.compile(r'^(\s*ldr\s+\w+,\s*)=\s*(.+?)\s*$')


def names_from_main() -> dict:
    """func file stem -> the label main.S puts right before its include."""
    out, prev = {}, None
    for line in open(os.path.join(paths.ASM_DIR, 'main.S')):
        m = re.match(r'\s*\.include\s+"func/(\w+)\.S"', line)
        if m:
            out[m[1]] = prev
        s = line.split('@')[0].strip()
        prev = s[:-1] if re.fullmatch(r'\w+:', s) else None
    return out


def convert(text: str, name: str) -> str:
    """Our function source -> agbcc-style text with explicit pools."""
    out, pending, k = [], {}, 0
    lines = [l.split('@')[0].rstrip() for l in text.splitlines()]
    lines = [l for l in lines if l.strip() and not l.strip().startswith(('.file', '.thumb'))]
    has_label = any(l.strip() == f'{name}:' for l in lines)
    out += ['\t.text', f'\t.globl {name}', '\t.thumb_func']
    if not has_label:
        out.append(f'{name}:')

    def flush():
        if pending:   # the sources already pad to the pool's alignment
            for expr, lab in pending.items():
                out.append(f'{lab}:\n\t.word {expr}')
            pending.clear()

    for l in lines:
        if l.strip() == f'{name}:':
            out.append(l.strip())
            continue
        m = LDR_EQ.match(l)
        if m:
            expr = m[2]
            if expr not in pending:
                k += 1
                pending[expr] = f'.Lpool{k}'
            out.append(f'{m[1]}{pending[expr]}')
            continue
        if l.strip() == '.ltorg':
            flush()
            continue
        out.append(l)
    flush()
    return '\n'.join(out) + '\n'


CONSTS = os.path.join(OUT, 'consts.inc')


def write_consts() -> None:
    """const.inc (and what it includes) minus the address-valued names: those stay
    undefined in the target object, i.e. relocations, which is what the extern
    declarations in asmlift's C compile to."""
    obj = os.path.join(OUT, 'consts.o')
    subprocess.run(AS + ['-o', obj, '-'], input='.include "const.inc"\n', text=True, check=True)
    lines = []
    for l in subprocess.run(['arm-none-eabi-nm', obj], capture_output=True, text=True).stdout.splitlines():
        v, t, name = l.split()
        if t in 'aA' and int(v, 16) < 0x02000000:
            lines.append(f'.equ {name}, 0x{v}')
    open(CONSTS, 'w').write('\n'.join(lines) + '\n')


def assemble(src_text: str, obj: str) -> bool:
    p = subprocess.run(AS + ['-o', obj, '-'], input=f'.include "{CONSTS}"\n' + src_text,
                       capture_output=True, text=True)
    return p.returncode == 0


def text_bytes(obj: str) -> bytes:
    b = obj + '.bin'
    subprocess.run(['arm-none-eabi-objcopy', '-O', 'binary', '-j', '.text', obj, b], check=True)
    data = open(b, 'rb').read()
    os.remove(b)
    relocs = subprocess.run(['arm-none-eabi-objdump', '-r', obj], capture_output=True, text=True).stdout
    return data + b'|' + '\n'.join(l for l in relocs.splitlines() if re.match(r'^[0-9a-f]{8} ', l)).encode()


def lift(stem: str, name: str, cflags: str) -> dict:
    d = os.path.join(OUT, stem)
    os.makedirs(d, exist_ok=True)
    text = open(os.path.join(PRE, stem + '.S')).read()
    if re.search(r'^\s*\.arm\b', text, re.M):
        return {'name': name, 'status': 'arm'}
    conv = convert(text, name)
    open(os.path.join(d, 'in.s'), 'w').write(conv)
    tgt, ref = os.path.join(d, 'target.o'), os.path.join(d, 'ref.o')
    if not assemble(conv, tgt):
        return {'name': name, 'status': 'convert-error'}
    orig = text.replace('.file', '@.file')
    if assemble(f'\t.text\n{orig}', ref) and text_bytes(ref) != text_bytes(tgt):
        return {'name': name, 'status': 'convert-mismatch'}
    p = subprocess.run([ASMLIFT, os.path.join(d, 'in.s'), '--name', name, '--config',
                        os.path.join(ROOT, 'decomp.yaml'), '--cflags', cflags,
                        '--score-against', tgt], capture_output=True, text=True, timeout=900)
    open(os.path.join(d, 'out.c'), 'w').write(p.stdout)
    open(os.path.join(d, 'log.txt'), 'w').write(p.stderr)
    score = re.findall(r'\[score\].*', p.stderr)
    status = 'match' if p.returncode == 0 else ('error' if 'ASMLIFT_ERROR' in p.stdout else 'mismatch')
    return {'name': name, 'status': status, 'score': score[-1] if score else None, 'rc': p.returncode}


def apply(stems: list, results: dict) -> int:
    main_s = os.path.join(paths.ASM_DIR, 'main.S')
    addrs = {}
    for l in subprocess.run(['arm-none-eabi-nm', SYM_ELF], capture_output=True, text=True).stdout.splitlines():
        v, _, n = l.split()
        addrs[n] = int(v, 16)
    text = open(main_s).read()
    done = 0
    for stem in stems:
        r = results.get(stem)
        if not r or r['status'] != 'match':
            continue
        name = r['name']
        src = os.path.join(paths.ASM_DIR, 'func', stem + '.S')
        asm = open(src).read()
        labels = re.findall(r'^([A-Za-z_]\w*):', asm, re.M)
        if any(l != name for l in labels) or addrs.get(name, 0) % 4:
            continue    # inner entry points, or a start agbcc's `.align 2` cannot produce
        code = [l.split('@')[0].strip() for l in asm.splitlines() if l.split('@')[0].strip()]
        pad = code[-1] == '.hword 0x0000'   # trailing pad up to the next function
        d = os.path.join(OUT, stem)
        decls = re.findall(r'^asmlift:   (extern .*)$', open(os.path.join(d, 'log.txt')).read(), re.M)
        cname = stem.lstrip('_')
        cfile = os.path.join(ROOT, 'src', 'c', cname + '.c')
        os.makedirs(os.path.dirname(cfile), exist_ok=True)
        body = open(os.path.join(d, 'out.c')).read()
        open(cfile, 'w').write('#include "global.h"\n\n' + ''.join(x + '\n' for x in decls)
                               + ('\n' if decls else '') + body)
        new, n = re.subn(rf'^(?:{name}:\n)?(\s*)\.include "func/{stem}\.S"[^\n]*$',
                         rf'\1.include "c/{cname}.s"   @ generated by agbcc from src/c/{cname}.c'
                         + (r'\n\1.balign 4, 0' if pad else ''),
                         text, count=1, flags=re.M)
        if not n:
            os.remove(cfile)
            continue
        text = new
        os.remove(src)
        done += 1
    open(main_s, 'w').write(text)
    print(f'{done} functions moved to src/c')
    return 0


def build_symbol_elf() -> None:
    """tmp/rebuilt.elf (symbols made global) plus the DWARF of include/ram.h: each
    `extern struct T Name;` there is defined in a sidecar compiled by modern gcc
    with -g, so asmlift sees the RAM blocks' struct layouts (field names,
    bitfields) at the addresses the symbol table gives them."""
    side = os.path.join(OUT, 'types.c')
    hdr = open(os.path.join(ROOT, 'include', 'ram.h')).read()
    names = []
    for inc in re.findall(r'#include "([^"]+)"', hdr):
        names += re.findall(r'^extern (struct \w+) (\w+);', open(os.path.join(ROOT, 'include', inc)).read(), re.M)
    open(side, 'w').write('#include "global.h"\n' + ''.join(f'{t} {n};\n' for t, n in names))
    obj = os.path.join(OUT, 'types.o')
    subprocess.run(['arm-none-eabi-gcc', '-g', '-gdwarf-4', '-c', '-mthumb', '-I', os.path.join(ROOT, 'include'),
                    '-o', obj, side], check=True)
    add = []
    for sec in ('.debug_abbrev', '.debug_info', '.debug_str'):
        b = os.path.join(OUT, sec[1:] + '.bin')
        subprocess.run(['arm-none-eabi-objcopy', f'--dump-section={sec}={b}', obj], check=True)
        add += ['--add-section', f'{sec}={b}']
    subprocess.run(['arm-none-eabi-objcopy', *add, '--wildcard', '--globalize-symbol=*', ELF, SYM_ELF + '.new'],
                   check=True)
    os.replace(SYM_ELF + '.new', SYM_ELF)   # atomic: a running lift may be reading it


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument('--only')
    ap.add_argument('--jobs', type=int, default=os.cpu_count())
    ap.add_argument('--cflags', default='-mthumb-interwork -O2')
    ap.add_argument('--apply', action='store_true')
    ap.add_argument('--max-insns', type=int, help='only functions with at most N instructions')
    ap.add_argument('--min-insns', type=int, default=0, help='only functions with at least N instructions')
    args = ap.parse_args()
    os.makedirs(OUT, exist_ok=True)
    build_symbol_elf()
    write_consts()
    names = names_from_main()
    # the current sources (tmp/preprocessed keeps files of functions merged away since)
    stems = sorted(p[:-2] for p in os.listdir(os.path.join(paths.ASM_DIR, 'func')) if p.endswith('.S'))
    todo = []
    for s in stems:
        name = names.get(s)
        if not name:
            m = re.search(r'^([A-Za-z_]\w*):', open(os.path.join(PRE, s + '.S')).read(), re.M)
            name = m[1] if m else None
        if name and (not args.only or s in args.only.split(',') or name in args.only.split(',')):
            todo.append((s, name))
    def insns(stem):
        return len(re.findall(r'^\s+[a-z]', open(os.path.join(PRE, stem + '.S')).read(), re.M))
    todo.sort(key=lambda t: insns(t[0]))   # small functions first
    todo = [t for t in todo if args.min_insns <= insns(t[0]) <= (args.max_insns or 1 << 30)]
    res_path = os.path.join(OUT, 'results.json')
    results = json.load(open(res_path)) if os.path.exists(res_path) else {}
    if args.apply:
        return apply([s for s, _ in todo], results)
    with cf.ThreadPoolExecutor(args.jobs) as ex:
        futs = {ex.submit(lift, s, n, args.cflags): s for s, n in todo}
        for i, f in enumerate(cf.as_completed(futs), 1):
            s = futs[f]
            try:
                results[s] = f.result()
            except Exception as e:  # noqa: BLE001
                results[s] = {'status': 'crash', 'error': str(e)}
            if i % 50 == 0:
                print(f'{i}/{len(todo)}', file=sys.stderr, flush=True)
    json.dump(results, open(res_path, 'w'), indent=1, sort_keys=True)
    counts = {}
    for r in results.values():
        counts[r['status']] = counts.get(r['status'], 0) + 1
    print(json.dumps(counts, sort_keys=True))
    return 0


if __name__ == '__main__':
    sys.exit(main())
