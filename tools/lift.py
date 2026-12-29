#!/usr/bin/env python3
"""Bulk-decompile the Thumb function sources with asmlift.

For every src/asm/func/**/*.S (after the build's preprocessing, from
tmp/preprocessed/asm/func; run `make` first):
  1. convert it to agbcc-style text asmlift reads (`.thumb_func` name label,
     `ldr rX, =expr` turned into labelled pool words at each `.ltorg`, GAS
     order: first use, identical expressions shared);
  2. assemble the converted text alone (with const.inc, so RAM names become
     numbers; ROM labels stay relocations) as the target object, and check it
     equals the original source assembled the same way;
  3. run asmlift --score-against the target; record match / mismatch / error.

  python3 tools/lift.py [--only NAME,...] [--min-insns N] [--max-insns N] [--jobs N] [--cflags FLAGS]
  python3 tools/lift.py --remote HOST [--remote-jobs 8] [...]   (part of the run on HOST, over ssh)
  python3 tools/lift.py --apply [--only ...]
  python3 tools/lift.py --diff STEM [C_FILE]   (default C_FILE: tmp/lift/STEM/out.c)

Writes tmp/lift/<func>/{in.s,target.o,out.c,log.txt} and tmp/lift/results.json
(merged across runs).  --apply moves the matches into the build: src/c/<name>.c
(global.h + the declarations asmlift fitted + its C), src/linker.ld lists tmp/obj/c/<name>.o
in place of func/<stem>.S, and the .S is deleted.  A second global label inside
(an entry other code branches to) becomes a linker-script symbol at its offset."""

import argparse
import concurrent.futures as cf
import functools
import glob
import json
import os
import re
import shlex
import shutil
import signal
import subprocess
import threading
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import cclean, cheaders, hwnames, ldlayout, paths, structs  # noqa: E402

ROOT = paths.ROOT
PRE = os.path.join(ROOT, 'tmp', 'preprocessed', 'asm', 'func')
OUT = os.path.join(ROOT, 'tmp', 'lift')
ASMLIFT = os.path.join(ROOT, 'tools', 'asmlift', 'node_modules', '.bin', 'asmlift')
ELF = os.path.join(ROOT, 'tmp', 'rebuilt.elf')
SYM_ELF = os.path.join(OUT, 'symbols.elf')
AS = ['arm-none-eabi-as', '-mcpu=arm7tdmi', '-mthumb-interwork', '-I', os.path.join(ROOT, 'tmp', 'preprocessed', 'asm'),
      '-I', os.path.join(ROOT, 'tmp', 'generated')]
LDR_EQ = re.compile(r'^(\s*ldr\s+\w+,\s*)=\s*(.+?)\s*$')


_SOURCES = None


def rel(stem: str) -> str:
    """STEM's path under src/asm/func (subfolders such as card_effects/<slot>/)."""
    global _SOURCES
    if _SOURCES is None or stem not in _SOURCES:
        _SOURCES = paths.func_sources()
    return _SOURCES[stem]


def pre_path(stem: str) -> str:
    return os.path.join(PRE, rel(stem) + '.S')


def src_path(stem: str) -> str:
    return os.path.join(paths.FUNC_DIR, rel(stem) + '.S')


def names_from_main() -> dict:
    """func file stem -> its first label (the function's name)."""
    out = {}
    for stem, r in paths.func_sources().items():
        m = re.search(r'^([A-Za-z_]\w*):', open(os.path.join(paths.FUNC_DIR, r + '.S')).read(), re.M)
        out[stem] = m[1] if m else None
    return out


def base_region(lines: list) -> list:
    """The lines the US build assembles: no REGION_ symbol is defined there. The pools made
    explicit below would otherwise hold the words of every region."""
    out, stack = [], []
    for l in lines:
        m = re.match(r'\s*\.(ifdef|ifndef|if|else|endif)\b\s*(\w*)', l)
        region = m and m[2].startswith('REGION_')
        if m and m[1] in ('ifdef', 'ifndef', 'if'):
            stack.append(m[1] == 'ifndef' if region else None)
            if region:
                continue
        elif m and stack and stack[-1] is not None:
            if m[1] == 'else':
                stack[-1] = not stack[-1]
            else:
                stack.pop()
            continue
        elif m and m[1] == 'endif' and stack:
            stack.pop()
        if False not in stack:
            out.append(l)
    return out


def convert(text: str, name: str) -> str:
    """Our function source -> agbcc-style text with explicit pools."""
    out, pending, k = [], {}, 0
    lines = base_region([l.split('@')[0].rstrip() for l in text.splitlines()])
    lines = [l for l in lines if l.strip() and not l.strip().startswith(('.file', '.thumb'))]
    # `NAME .req rN` aliases: the register, which is all the decompilers know
    alias = dict(m.groups() for l in lines if (m := re.match(r'\s*(\w+)\s+\.req\s+(\w+)\s*$', l)))
    lines = [re.sub(r'\b\w+\b', lambda m: alias.get(m[0], m[0]), l) for l in lines if not re.match(r'\s*(?:\w+\s+\.req|\.unreq)\s', l)]
    has_label = any(l.strip() == f'{name}:' for l in lines)
    out += ['\t.text', f'\t.globl {name}', '\t.thumb_func']
    if not has_label:
        out.append(f'{name}:')

    def flush():
        if pending:
            out.append('\t.align\t2, 0')   # as .ltorg does
            for expr, lab in pending.items():
                out.append(f'{lab}:\n\t.word {numeric(expr)}')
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
        # symbolic immediates (#CARD_X - CARD_Y, #TYPE_DRAGON): numbers for asmlift
        l = re.sub(r'#([^,#\]]*[A-Za-z_][^,#\]]*)', lambda m: '#' + str(int(numeric(m[1].strip()), 0))
                   if numeric(m[1].strip()) != m[1].strip() else m[0], l)
        out.append(l)
    flush()
    return '\n'.join(out) + '\n'


CONSTS = os.path.join(OUT, 'consts.inc')
ALL_CONSTS = os.path.join(OUT, 'all_consts.inc')   # the address names too, for differences
_NUMS = _ALL = None


def numeric(expr: str) -> str:
    """EXPR with the plain-number const.inc names (sizes, CARD_<slug>, ...) folded to its
    value, so asmlift sees a constant instead of an extern symbol; addresses stay names."""
    global _NUMS, _ALL
    if _NUMS is None:
        _NUMS = dict(re.findall(r'^\.equ (\w+), (0x[0-9a-f]+)$', open(CONSTS).read(), re.M)) \
            if os.path.exists(CONSTS) else {}
        _ALL = dict(re.findall(r'^\.equ (\w+), (0x[0-9a-f]+)$', open(ALL_CONSTS).read(), re.M)) \
            if os.path.exists(ALL_CONSTS) else {}
    names = re.findall(r'\b[A-Za-z_]\w*', expr)
    if not names:
        return expr
    if all(n in _NUMS for n in names):
        v = eval(re.sub(r'\b[A-Za-z_]\w*', lambda m: _NUMS[m[0]], expr), {'__builtins__': {}})
        return f'0x{v & 0xFFFFFFFF:08X}'
    if all(n in _ALL for n in names):    # an offset between two addresses (`WeekDay - SaveData`)
        v = eval(re.sub(r'\b[A-Za-z_]\w*', lambda m: _ALL[m[0]], expr), {'__builtins__': {}}) & 0xFFFFFFFF
        if v < 0x02000000:
            return f'0x{v:08X}'
    return expr


def write_consts() -> None:
    """const.inc (and what it includes) minus the RAM/ROM address names: those stay
    undefined in the target object, i.e. relocations, which is what the extern
    declarations in asmlift's C compile to."""
    obj = os.path.join(OUT, 'consts.o')
    subprocess.run(AS + ['-o', obj, '-'], input='.include "const.inc"\n.include "struct_offsets.inc"\n',
                   text=True, check=True)
    lines, every = [], []
    # hardware names are plain numbers too: src/include/gba/gba.h spells them as constant addresses
    hw = set(re.findall(r'^\.equ (\w+),', open(os.path.join(paths.ASM_DIR, 'gba.inc')).read(), re.M))
    for l in subprocess.run(['arm-none-eabi-nm', obj], capture_output=True, text=True).stdout.splitlines():
        v, t, name = l.split()
        if t in 'aA' and (int(v, 16) < 0x02000000 or name in hw):
            lines.append(f'.equ {name}, 0x{v}')
        if t in 'aA':
            every.append(f'.equ {name}, 0x{v}')
    open(CONSTS, 'w').write('\n'.join(lines) + '\n')
    open(ALL_CONSTS, 'w').write('\n'.join(every) + '\n')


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
    text = open(pre_path(stem)).read()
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
                        '--proto', os.path.join(OUT, 'proto.json'),
                        '--score-against', tgt], capture_output=True, text=True, timeout=300)
    open(os.path.join(d, 'out.c'), 'w').write(hwnames.exact(p.stdout))   # gba.h names, same codegen
    open(os.path.join(d, 'log.txt'), 'w').write(p.stderr)
    score = re.findall(r'\[score\].*', p.stderr)
    status = 'match' if p.returncode == 0 else ('error' if 'ASMLIFT_ERROR' in p.stdout else 'mismatch')
    if status == 'mismatch':
        # asmlift compiles without our headers; with them (global.h, gba.h, ram.h: every struct) the
        # printed C can match where its own candidates did not
        decls = drop_declared(re.findall(r'^asmlift:   (extern .*)$', p.stderr, re.M))
        cand = os.path.join(d, 'cand.o')
        for cc in ('old_agbcc', 'agbcc'):
            if not compile_c(os.path.join(d, 'out.c'), decls, cand, cc) and disasm(cand) == disasm(tgt):
                return {'name': name, 'status': 'match', 'compiler': cc,
                        'score': score[-1] if score else None, 'rc': p.returncode}
    res = {'name': name, 'status': status, 'score': score[-1] if score else None, 'rc': p.returncode}
    if status != 'match' and os.path.exists(M2C):
        res.update(m2c_result(stem))
    return res


def m2c_result(stem: str) -> dict:
    """Try m2c's draft next to asmlift's C: a match replaces out.c; a better score (or C where
    asmlift wrote none) becomes the --loop starting point tmp/lift/best/STEM.c."""
    d = os.path.join(OUT, stem)
    try:
        m = m2c_draft(stem)
    except Exception as e:      # m2c is a fallback: never fail the lift over it
        return {'m2c': f'error: {e}'}
    if m is None:
        return {'m2c': None}
    return adopt_draft(stem, 'm2c', m)


def adopt_draft(stem: str, tool: str, m: int) -> dict:
    """Weigh a fallback decompiler's draft tmp/lift/STEM/TOOL.c (score M) against asmlift's
    out.c: a match replaces out.c (asmlift's kept as asmlift.c); a better score than asmlift's
    and than the --loop start tmp/lift/best/STEM.c (or C where there was none) becomes that start."""
    d = os.path.join(OUT, stem)
    ours = open(os.path.join(d, 'out.c')).read() if os.path.exists(os.path.join(d, 'out.c')) else ''
    a = score(stem, ours) if ours.strip() else None
    text = open(os.path.join(d, tool + '.c')).read()
    if m == 0:
        if not os.path.exists(os.path.join(d, 'asmlift.c')):
            open(os.path.join(d, 'asmlift.c'), 'w').write(ours)
        open(os.path.join(d, 'out.c'), 'w').write(text)
        return {tool: 0, 'asmlift': a, 'status': 'match', 'compiler': 'old_agbcc', 'source': tool}
    best = os.path.join(OUT, 'best', stem + '.c')
    if a is None or m < a:
        old = open(best).read() if os.path.exists(best) else ''
        if not old.strip() or (score(stem, strip_marks(old), *file_build_text(old)) or 1 << 30) > m:
            os.makedirs(os.path.dirname(best), exist_ok=True)
            open(best, 'w').write(text)
    return {tool: m, 'asmlift': a}


M2C = os.path.join(ROOT, 'tools', 'm2c', 'm2c.py')


def m2c_types(pre: str) -> str:
    """The headers as m2c can read them: it knows no `packed` on an enum or a bitfield.  Such an enum's fields get
    the integer type of its size, and #pragma pack(1) lets bitfields cross their unit (the headers spell out all
    other padding)."""
    packed = r'\s*__attribute__\s*\(\(\s*packed\s*\)\)'
    sizes = {}
    for m in re.finditer(r'enum (\w+)\s*\{([^}]*)\}' + packed, pre):
        values = [int(v, 0) for v in re.findall(r'=\s*(\w+)\s*(?:,|$)', m[2].strip()) if v[0].isdigit()]
        sizes[m[1]] = 'u16' if max(values, default=0) > 255 else 'u8'
    pre = re.sub(packed, '', pre)
    for enum, type_ in sizes.items():
        pre = re.sub(rf'\benum {enum}\b(?!\s*\{{)', type_, pre)
    return '#pragma pack(1)\n' + pre


@functools.lru_cache(maxsize=None)
def m2c_context() -> str:
    """m2c's --context base: the headers (preprocessed) and a prototype per function in
    proto.json the headers do not declare (s32, its argument count)."""
    pre = subprocess.run(['arm-none-eabi-gcc', '-E', '-P', '-x', 'c', *paths.c_include_args(), '-'],
                         input='#include "global.h"\n#include "ram.h"\n', capture_output=True, text=True,
                         check=True).stdout
    protos = json.load(open(os.path.join(OUT, 'proto.json')))
    have = header_items()
    return m2c_types(pre) + ''.join(f"s32 {n}({', '.join(['s32'] * v['params']) or 'void'});\n"
                         for n, v in sorted(protos.items()) if n not in have)


@functools.lru_cache(maxsize=None)
def m2c_macros() -> dict:
    """m2c_macros.h's definitions by name (the --valid-syntax output uses them)."""
    out = {}
    for l in open(os.path.join(ROOT, 'tools', 'm2c', 'm2c_macros.h')).read().splitlines():
        m = re.match(r'(?:typedef .* (\w+);|#define (\w+))', l)
        if m and 's64' not in l:
            out[m[1] or m[2]] = l
    return out


def expand_m2c_fields(text: str) -> str:
    """m2c's `M2C_FIELD(expr, T *, off)` (an access at an offset with no struct member)
    written out as the plain C it stands for, `*(T *)((u8 *)expr + off)`."""
    while True:
        i = text.find('M2C_FIELD(')
        if i < 0:
            return text
        j, depth, args, start = i + len('M2C_FIELD('), 1, [], i + len('M2C_FIELD(')
        while depth:
            c = text[j]
            if c == '(':
                depth += 1
            elif c == ')':
                depth -= 1
            if (c == ',' and depth == 1) or depth == 0:
                args.append(text[start:j].strip())
                start = j + 1
            j += 1
        expr, typ, off = args
        base = expr if re.fullmatch(r'\w+', expr) else f'({expr})'
        text = text[:i] + f'(*({typ})((u8 *){base} + {off}))' + text[j:]


def m2c_draft(stem: str):
    """m2c's C for STEM (its `gba` target on in.s, our headers and prototypes as context,
    --valid-syntax): tmp/lift/STEM/m2c.c, with an `extern u8 X[];` for each symbol the asm
    loads that the headers do not declare and the m2c macros it uses, repaired until old_agbcc
    takes it (m2c_repair); if it will not, again with m2c's --no-switches, then --gotos-only.
    Its score, None if no version compiles."""
    d = os.path.join(OUT, stem)
    asm = open(os.path.join(d, 'in.s')).read()
    have = header_items() | gba_macros()
    syms = sorted(x for x in set(re.findall(r'=\s*([A-Za-z_]\w*)', asm)) | set(re.findall(r'\.word\s+([A-Za-z_]\w*)', asm))
                  if x not in have and not re.search(rf'\b{x}\s*\(', m2c_context()))
    externs = ''.join(f'extern u8 {x}[];\n' for x in syms)
    frame = re.search(r'^\s*sub\s+sp,\s*#(\w+)', asm, re.M)
    import tempfile
    for extra in ([], ['--no-switches'], ['--gotos-only']):
        with tempfile.TemporaryDirectory(dir=d) as tmp:
            ctx, src = os.path.join(tmp, 'ctx.c'), os.path.join(tmp, 'in.s')
            open(ctx, 'w').write(m2c_context() + externs)
            open(src, 'w').write('.syntax unified\n' + asm)
            try:
                p = subprocess.run([sys.executable, M2C, '-t', 'gba', '--valid-syntax', *extra, '--context', ctx, src],
                                   capture_output=True, text=True, timeout=120)
            except subprocess.TimeoutExpired:
                continue
        if 'error when parsing C context' in p.stdout:
            sys.exit('m2c cannot read the headers (m2c_types):\n' + p.stdout[:600])
        if p.returncode or 'Decompilation failure' in p.stdout:
            continue
        body = []
        for l in p.stdout.splitlines():   # m2c's own declarations: the headers and EXTERNS have them
            if not l.startswith((' ', '\t', '}')) and l.rstrip().endswith((';', '*/')) and \
                    (l.startswith('extern ') or '/* extern */' in l or re.search(r'\b(\w+)\s*(?:\[.*\])?;$', l)
                     and re.search(r'\b(\w+)\s*(?:\[.*\])?;$', l)[1] in have):
                continue
            body.append(l)
        text = m2c_fixups(expand_m2c_fields('\n'.join(body).strip() + '\n'), frame[1] if frame else None)
        macros = ''.join(v + '\n' for k, v in m2c_macros().items() if re.search(rf'\b{k}\b', text))
        c = m2c_repair(macros + externs + '\n' + text)
        if c is not None:
            open(os.path.join(d, 'm2c.c'), 'w').write(c)
            return score(stem, c)
    return None


@functools.lru_cache(maxsize=None)
def gba_macros() -> frozenset:
    """The names gba.h #defines (an `extern u8 VRAM[];` would clash with its macro)."""
    return frozenset(re.findall(r'#define\s+(\w+)', open(os.path.join(paths.INCLUDE_DIR, 'gba', 'gba.h')).read()))


def m2c_fixups(text: str, frame) -> str:
    """The rewrites every m2c draft needs before agbcc takes it: byte arithmetic on a symbol's
    address (m2c's `&Block + 0x5610` would step in whole structs), `u8 *` for the `void *`
    temporaries it dereferences, and `sp` (the stack used as data) as a local array of the
    function's frame size (FRAME, from its `sub sp, #N`)."""
    text = re.sub(r'\bvoid \*(?=\s*\w+;|\))', 'u8 *', text)
    text = re.sub(r'(?<![\w)])&(\w+)(\.\w+)?(?=\s*[+-])', lambda m: f'((u8 *)&{m[1]}{m[2] or ""})', text)
    text = re.sub(r'\(&(\w+)\s*\+', r'((u8 *)&\1 +', text)
    if frame and re.search(r'\bsp\b', text.split('{', 1)[-1]):
        text = re.sub(r'(\)\s*\{\n)', lambda m: m[1] + f'    u8 sp[{frame}];\n', text, count=1)
    return text


def m2c_repair(c: str, rounds: int = 12):
    """C with old_agbcc's errors fixed line by line where the fix is mechanical (a cast for
    an integer dereferenced or mixed with a pointer, a declaration for an undeclared temporary,
    a null for m2c's reference to a jump-table label); None if it still does not compile."""
    lines = c.split('\n')
    for _ in range(rounds):
        errs = compile_errors('\n'.join(lines))
        if not errs:
            return '\n'.join(lines)
        changed, done = False, set()
        for i, msg in errs:
            if i in done or not 0 <= i < len(lines):
                continue
            done.add(i)
            s = lines[i]
            m = re.search(r"`(\w+)' undeclared", msg)
            if 'unary *' in msg:
                s = re.sub(r'(?<![\w)\]])\*\((?!\s*(?:const\s+)?(?:unsigned\s+)?\w+\s*\*+\s*\))', '*(s32 *)(', s)
                s = re.sub(r'(?<=[(!~=<>&|,+-] )\*(\w+)\b|(?<=[(!~])\*(\w+)\b', lambda m: f'*(u16 *){m[1] or m[2]}', s) if s == lines[i] else s
            elif m:
                heads = [k for k in range(i) if re.match(r'^\w.*\)\s*\{\s*$', lines[k])]
                if heads:
                    lines.insert(heads[-1] + 1, f'    s32 {m[1]};')
                    changed = True
                    break
            elif '.L' in s:
                s = re.sub(r'&\.L\w+', '(u8 *)0', s)
            elif 'void' in msg:
                s = re.sub(r'\bvoid \*', 'u8 *', s.replace('(void *)', '(u8 *)'))
            elif 'incompatible types' in msg or 'invalid operands' in msg:
                s = re.sub(r'(?<![\w)\]])&(\w+)\b(?!\s*\.)', r'(s32)&\1', s)
            if s != lines[i]:
                lines[i], changed = s, True
        if not changed:
            return None
    return '\n'.join(lines) if not compile_errors('\n'.join(lines)) else None


def compile_errors(c: str) -> list:
    """old_agbcc's errors for the C text C as (0-based line in C, message); [] if it compiles."""
    head = '#include "global.h"\n#include "ram.h"\n'
    pre = subprocess.run(['arm-none-eabi-gcc', '-E', '-x', 'c', *paths.c_include_args(), '-'],
                         input=head + c, capture_output=True, text=True)
    if pre.returncode:
        return [(-1, pre.stderr)]
    p = subprocess.run([os.path.join(ROOT, 'tools', 'agbcc', 'bin', 'old_agbcc'), '-mthumb-interwork', '-O2', '-o', '/dev/null'],
                       input=pre.stdout, capture_output=True, text=True)
    errs = [(int(m[1]) - 1 - head.count('\n'), m[2]) for m in re.finditer(r'^(?:<stdin>|stdin):(\d+): (?!warning)(.*)$', p.stderr, re.M)]
    return errs or ([(-1, p.stderr)] if p.returncode else [])


GHIDRA = os.path.join(ROOT, 'tmp', 'ghidra')
GHIDRA_SCRIPT = os.path.join(ROOT, 'tools', 'ghidra')
GHIDRA_PROGRAM = 'us.gba'   # Ghidra names it after the file


def ghidra_batch(stems: list) -> None:
    """Decompile STEMS with headless Ghidra (`ghidra-analyzeHeadless`, nixpkgs `ghidra`) into
    tmp/ghidra/out/STEM.c (.err when it fails): one JVM for the whole batch. The first run
    imports roms/us.gba raw at 0x08000000 (ARM v4t, no auto-analysis) into the project
    tmp/ghidra/GXDA, which tools/ghidra/DecompileFunctions.java gives the RAM blocks, Thumb
    mode and every function start of the sources; each run names the symbols from
    tmp/rebuilt.elf first, so the output uses the decomp's names."""
    os.makedirs(os.path.join(GHIDRA, 'out'), exist_ok=True)
    nm = subprocess.run(['arm-none-eabi-nm', os.path.join(ROOT, 'tmp', 'rebuilt.elf')],
                        capture_output=True, text=True, check=True).stdout
    addr = {}
    for l in nm.splitlines():
        p = l.split()
        if len(p) == 3 and not p[2].startswith('.') and p[1] in 'TtDdRrBbAa':
            addr.setdefault(p[2], int(p[0], 16))
    open(os.path.join(GHIDRA, 'symbols.txt'), 'w').write(''.join(f'{a:08x} {n}\n' for n, a in addr.items()))
    starts = set()
    for s in paths.func_sources():
        m = re.search(r'^([A-Za-z_]\w*):', open(src_path(s)).read(), re.M)
        if m and m[1] in addr and '\n.arm' not in open(src_path(s)).read():
            starts.add(addr[m[1]] & ~1)
    for f in glob.glob(os.path.join(ROOT, 'src', 'c', '**', '*.c'), recursive=True):
        n = os.path.basename(f)[:-2]
        if n in addr:
            starts.add(addr[n] & ~1)
    open(os.path.join(GHIDRA, 'funcs.txt'), 'w').write(''.join(f'{a:08x}\n' for a in sorted(starts)))
    jobs = []
    for s in stems:
        m = re.search(r'^([A-Za-z_]\w*):', open(os.path.join(OUT, s, 'in.s')).read(), re.M)
        if m and m[1] in addr:
            jobs.append(f'{s} {addr[m[1]] & ~1:08x}\n')
    open(os.path.join(GHIDRA, 'jobs.txt'), 'w').write(''.join(jobs))
    fresh = not os.path.exists(os.path.join(GHIDRA, 'GXDA.gpr'))
    src = ['-import', os.path.join(ROOT, 'roms', 'us.gba'), '-processor', 'ARM:LE:32:v4t', '-loader', 'BinaryLoader',
           '-loader-baseAddr', '0x08000000'] if fresh else ['-process', GHIDRA_PROGRAM]
    subprocess.run(['ghidra-analyzeHeadless', GHIDRA, 'GXDA', *src, '-noanalysis', '-scriptPath', GHIDRA_SCRIPT,
                    '-postScript', 'DecompileFunctions.java', *(os.path.join(GHIDRA, x) for x in
                    ('jobs.txt', 'out', 'symbols.txt', 'funcs.txt'))],
                   stdout=open(os.path.join(GHIDRA, 'ghidra.log'), 'w'), stderr=subprocess.STDOUT, check=True)


# Ghidra's built-in types and helpers, as agbcc C
GHIDRA_TYPES = {'undefined': 'u8', 'undefined1': 'u8', 'undefined2': 'u16', 'undefined3': 'u32', 'undefined4': 'u32',
                'undefined8': 'u64', 'byte': 'u8', 'uchar': 'u8', 'char': 's8', 'ushort': 'u16', 'short': 's16',
                'uint': 'u32', 'int': 's32', 'ulong': 'u32', 'long': 's32', 'bool': 'u8', 'longlong': 's64',
                'ulonglong': 'u64', 'code': 'void'}
GHIDRA_MACROS = {
    'CONCAT11': '#define CONCAT11(a, b) ((u16)(((u8)(a) << 8) | (u8)(b)))',
    'CONCAT12': '#define CONCAT12(a, b) ((u32)(((u8)(a) << 16) | (u16)(b)))',
    'CONCAT13': '#define CONCAT13(a, b) ((u32)(((u32)(a) << 24) | ((u32)(b) & 0xFFFFFF)))',
    'CONCAT21': '#define CONCAT21(a, b) ((u32)(((u32)(a) << 8) | (u8)(b)))',
    'CONCAT22': '#define CONCAT22(a, b) ((u32)(((u32)(a) << 16) | (u16)(b)))',
    'CONCAT31': '#define CONCAT31(a, b) ((u32)(((u32)(a) << 8) | (u8)(b)))',
    'SUB41': '#define SUB41(x, n) ((u8)((u32)(x) >> ((n) * 8)))',
    'SUB42': '#define SUB42(x, n) ((u16)((u32)(x) >> ((n) * 8)))',
    'SUB21': '#define SUB21(x, n) ((u8)((u16)(x) >> ((n) * 8)))',
    'ZEXT14': '#define ZEXT14(x) ((u32)(u8)(x))', 'ZEXT24': '#define ZEXT24(x) ((u32)(u16)(x))',
    'ZEXT12': '#define ZEXT12(x) ((u16)(u8)(x))',
    'SEXT14': '#define SEXT14(x) ((s32)(s8)(x))', 'SEXT24': '#define SEXT24(x) ((s32)(s16)(x))',
    'SEXT12': '#define SEXT12(x) ((s16)(s8)(x))',
    'CARRY4': '#define CARRY4(a, b) ((u32)(a) + (u32)(b) < (u32)(a))',
    'SBORROW4': '#define SBORROW4(a, b) (((s32)(a) - (s32)(b) < 0) != ((s32)(b) > 0 ? 1 : 0) ? 0 : 0)',
}


def ghidra_to_c(text: str) -> str:
    """Ghidra's C written with our types: its built-in type names, `true`/`false`, its
    `code *` function pointers and `in_rN`/`unaff_rN` register inputs (made
    locals by m2c_repair's undeclared-name fix)."""
    text = re.sub(r'^\s*/\*\s*WARNING:.*?\*/\s*$', '', text, flags=re.M)
    text = text.replace('(code **)', '(void (**)())').replace('(code *)', '(void (*)())')
    text = re.sub(r'\bcode \*(\w+);', r'void (*\1)();', text)
    text = re.sub(r'\b(' + '|'.join(GHIDRA_TYPES) + r')\b', lambda m: GHIDRA_TYPES[m[1]], text)
    text = re.sub(r'\btrue\b', '1', re.sub(r'\bfalse\b', '0', text))
    return text


@functools.lru_cache(maxsize=None)
def ghidra_symbols() -> tuple:
    """tmp/ghidra/symbols.txt as ({name: address}, sorted [(address, name)]) (RAM and ROM)."""
    by = {}
    for l in open(os.path.join(GHIDRA, 'symbols.txt')):
        a, n = l.split()
        by[n] = int(a, 16)
    return by, sorted((a, n) for n, a in by.items() if not n.startswith(('F_', '_F_')) or a < 0x02000000)


def ghidra_names(text: str) -> str:
    """Ghidra's names for memory written as C on the decomp's symbols: `UNK_`/`DAT_<addr>` (an
    address with no symbol) as the nearest symbol below it plus the offset, and `_X` (Ghidra's
    word read at X, its convention when a bigger access overlaps X) as `*(u32 *)&X`."""
    by, order = ghidra_symbols()
    import bisect

    def at(addr: int) -> str:
        i = bisect.bisect_right(order, (addr, '\uffff')) - 1
        if i < 0 or addr - order[i][0] > 0x10000 or (addr ^ order[i][0]) >> 24:
            return f'((u8 *){addr:#x})'
        a, n = order[i]
        return f'((u8 *)&{n} + {addr - a:#x})' if addr != a else f'((u8 *)&{n})'
    text = re.sub(r'&(?:UNK|DAT|PTR)_([0-9a-f]{8})\b', lambda m: at(int(m[1], 16)), text)
    text = re.sub(r'\b_(?:UNK|DAT|PTR)_([0-9a-f]{8})\b', lambda m: f'(*(u32 *){at(int(m[1], 16))})', text)
    text = re.sub(r'\b(?:UNK|DAT|PTR)_([0-9a-f]{8})\b', lambda m: f'(*{at(int(m[1], 16))})', text)
    return re.sub(r'(?<![\w.>])_([A-Za-z]\w*)\b', lambda m: f'(*(u32 *)&{m[1]})' if m[1] in by else m[0], text)


def ghidra_draft(stem: str):
    """Ghidra's C for STEM (tmp/ghidra/out/STEM.c) made compilable like m2c's (externs for
    the symbols the asm loads, helper macros, m2c_fixups, m2c_repair) into
    tmp/lift/STEM/ghidra.c; its score, None if it will not compile."""
    f = os.path.join(GHIDRA, 'out', stem + '.c')
    if not os.path.exists(f):
        return None
    d = os.path.join(OUT, stem)
    asm = open(os.path.join(d, 'in.s')).read()
    have = header_items() | gba_macros()
    syms = sorted(x for x in set(re.findall(r'=\s*([A-Za-z_]\w*)', asm)) | set(re.findall(r'\.word\s+([A-Za-z_]\w*)', asm))
                  if x not in have and not re.search(rf'\b{x}\s*\(', m2c_context()))
    frame = re.search(r'^\s*sub\s+sp,\s*#(\w+)', asm, re.M)
    text = m2c_fixups(ghidra_names(ghidra_to_c(open(f).read())).strip() + '\n', frame[1] if frame else None)
    by = ghidra_symbols()[0]
    head = re.match(r'\s*\w[\w\s*]*?\b(\w+)\s*\(', text)
    syms = sorted(set(syms) | {x for x in re.findall(r'\b([A-Za-z_]\w*)\b', text) if x in by and x not in have
                               and (not head or x != head[1]) and not re.search(rf'\b{x}\s*\(', text + m2c_context())})
    # a scalar: Ghidra reads an untyped global by its name (a byte) and takes its address with &
    externs = ''.join(f'extern u8 {x};\n' for x in syms)
    macros = ''.join(v + '\n' for k, v in GHIDRA_MACROS.items() if re.search(rf'\b{k}\b', text))
    c = m2c_repair(macros + externs + '\n' + text, rounds=20)
    if c is None:
        return None
    open(os.path.join(d, 'ghidra.c'), 'w').write(c)
    return score(stem, c)


def ghidra_result(stem: str) -> dict:
    """ghidra_draft's verdict for results.json (adopt_draft decides what it replaces)."""
    try:
        m = ghidra_draft(stem)
    except Exception as e:      # a fallback: never fail the run over it
        return {'ghidra': f'error: {e}'}
    return {'ghidra': None} if m is None else adopt_draft(stem, 'ghidra', m)


COMPILER_MARK = '// compiler: '        # first line: agbcc or agbcc_arm instead of the default old_agbcc
AGBCC_MARK = COMPILER_MARK + 'agbcc'
COMPILERS = ('old_agbcc', 'agbcc', 'agbcc_arm')


def compiler_of(first_line: str) -> str:
    """The compiler a C file's first line names (old_agbcc without one)."""
    name = first_line.strip()[len(COMPILER_MARK):] if first_line.startswith(COMPILER_MARK) else ''
    return name if name in COMPILERS else 'old_agbcc'
FLAGS_MARK = '// flags: '             # one of the first two lines: replaces -O2


def compile_c(cfile: str, decls: list, obj: str, cc: str = None, opt: list = None) -> str:
    """Compile like the Makefile does (global.h + asmlift's fitted declarations; old_agbcc
    unless the file starts with AGBCC_MARK, or CC / $AGBCC say otherwise);
    returns the compiler's error text, empty on success."""
    cc = cc or os.environ.get('AGBCC') or \
        compiler_of(open(cfile).readline())
    head = open(cfile).read().split('\n')[:2]
    opt = opt or next((l[len(FLAGS_MARK):].split() for l in head if l.startswith(FLAGS_MARK)), ['-O2'])
    # ram.h: every struct header, for asmlift's output (a file in src/c includes its own)
    src = '#include "global.h"\n#include "ram.h"\n' + ''.join(d + '\n' for d in decls) + open(cfile).read()
    pre = subprocess.run(['arm-none-eabi-gcc', '-E', '-P', '-x', 'c', *paths.c_include_args(), '-'],
                         input=src, capture_output=True, text=True)
    # -mthumb-interwork first: a sweep's -mno-thumb-interwork must come after it to win
    asm = subprocess.run([os.path.join(ROOT, 'tools', 'agbcc', 'bin', cc), '-mthumb-interwork', *opt,
                          '-o', '-'], input=pre.stdout, capture_output=True, text=True)
    if pre.returncode or asm.returncode:
        return pre.stderr + asm.stderr
    if re.search(r'\.section\s+\.rodata', asm.stdout):
        return 'emits .rodata (the objects have no separate section for it; it would land inline)'
    p = subprocess.run(AS + ['-o', obj, '-'], input=name_strings(asm.stdout), capture_output=True, text=True)
    return p.stderr if p.returncode else ''


@functools.lru_cache(maxsize=None)
def string_offsets() -> dict:
    """{offset in system_strings: label}, US (the strings/system_string.h macros)."""
    header = open(paths.generated(os.path.join('include', 'strings', 'system_string.h'))).read()
    return {int(at, 16): name for name, at in re.findall(
        r'^#define (\w+) \(system_strings \+ 0x(\w+)\)', header.split('#else')[-1], re.M)}


def name_strings(asm: str) -> str:
    """The system strings by the labels the targets use, not as offsets from their block."""
    return re.sub(r'\bsystem_strings ?\+ ?(\w+)',
                  lambda m: string_offsets().get(int(m[1], 0), m[0]), asm)


def disasm(obj: str) -> list:
    """Instruction lines (mnemonic + operands, relocations folded in), function body only."""
    out = []
    for l in subprocess.run(['arm-none-eabi-objdump', '-dr', obj], capture_output=True, text=True).stdout.splitlines():
        m = re.match(r'^\s+[0-9a-f]+:\s+(?:[0-9a-f]{4} ?){1,2}\s+(.*)$', l)
        if m:
            out.append(re.sub(r'\s*<[^>]*>|\s*@.*$', '', m[1]).replace('\t', ' ').strip())
        elif re.match(r'^\s+[0-9a-f]+: R_ARM', l) and out:
            out[-1] += '  ; ' + l.split()[-1]
    while out and out[-1] in ('nop', 'movs r0, r0', '.short 0x0000', 'lsls r0, r0, #0'):
        out.pop()
    return out


def diff(stem: str, cfile: str = None) -> int:
    import difflib
    d = os.path.join(OUT, stem)
    cfile = cfile or os.path.join(d, 'out.c')
    decls = fitted_decls(stem, cfile)
    obj = os.path.join(d, 'cand.o')
    err = compile_c(cfile, decls, obj)
    if err:
        print(err)
        return 2
    a, b = disasm(obj), disasm(os.path.join(d, 'target.o'))
    n = sum(1 for op in difflib.SequenceMatcher(None, a, b).get_opcodes() if op[0] != 'equal')
    for l in difflib.unified_diff(a, b, 'candidate', 'target', n=2, lineterm=''):
        print(l)
    print(f'{"match" if a == b else f"{n} differing hunk(s)"} ({len(a)} vs {len(b)} instructions)')
    return 0 if a == b else 1


def file_build(cfile: str) -> tuple:
    """(compiler, optimisation flags) CFILE's header lines ask for."""
    return file_build_text(open(cfile).read())


# bump when scoring or compiling changes: older cached scores stop counting
SCORE_VERSION = 2


@functools.lru_cache(maxsize=None)
def headers_stamp() -> str:
    """Hash of the headers every candidate compiles with (src/include): content, not mtimes,
    so the local and remote caches agree."""
    import hashlib
    h = hashlib.sha256()
    for f in sorted(glob.glob(os.path.join(paths.INCLUDE_DIR, '**', '*.h'), recursive=True)):
        h.update(os.path.relpath(f, paths.INCLUDE_DIR).encode() + b'\0' + open(f, 'rb').read())
    return h.hexdigest()[:16]


def file_hash(path: str) -> str:
    import hashlib
    try:
        return hashlib.sha256(open(path, 'rb').read()).hexdigest()[:16]
    except OSError:
        return ''


def score(stem: str, src: str, cc: str = None, opt: list = None):
    """Differing instruction lines between C text SRC and STEM's target (0 = match), None if it
    does not compile.  Cached in tmp/lift/cache/STEM/ by source, compiler, flags and the
    contents of the target, asmlift's log and the headers (outmatch's search cache): sweeps,
    levers and loop reruns meet the same candidates again; --remote shares it both ways."""
    import hashlib
    d = os.path.join(OUT, stem)
    # the fitted declarations come from asmlift's log; the target may be re-lifted
    stamp = [file_hash(os.path.join(d, 'target.o')), file_hash(os.path.join(d, 'log.txt'))]
    h = hashlib.sha256(src.encode('utf-8', 'replace'))
    if '#include "game/' in src:
        h.update(b'game externs')       # fitted_decls leaves those out since then
    h.update(json.dumps([SCORE_VERSION, cc, opt, stamp, headers_stamp(), os.environ.get('AGBCC')]).encode())
    cached = os.path.join(OUT, 'cache', stem, h.hexdigest()[:32] + '.json')
    if os.path.isfile(cached):
        return json.load(open(cached))['score']
    sc = _score(stem, src, cc, opt)
    os.makedirs(os.path.dirname(cached), exist_ok=True)
    tmp = cached + f'.{os.getpid()}.{threading.get_ident()}'
    json.dump({'score': sc}, open(tmp, 'w'))
    os.replace(tmp, cached)
    return sc


def _score(stem: str, src: str, cc: str = None, opt: list = None):
    import difflib
    import tempfile
    d = os.path.join(OUT, stem)
    with tempfile.TemporaryDirectory(dir=d) as t:
        cfile, obj = os.path.join(t, 'try.c'), os.path.join(t, 'try.o')
        open(cfile, 'w').write(src)
        decls = fitted_decls(stem, cfile) if os.path.exists(os.path.join(d, 'log.txt')) else []
        if compile_c(cfile, decls, obj, cc, opt):
            return None
        a = disasm(obj)
    b = disasm(os.path.join(d, 'target.o'))
    return sum(max(i2 - i1, j2 - j1) for op, i1, i2, j1, j2
               in difflib.SequenceMatcher(None, a, b, autojunk=False).get_opcodes() if op != 'equal')


def strip_marks(src: str) -> str:
    return re.sub(rf'^(?:{re.escape(COMPILER_MARK)}\w+|{re.escape(FLAGS_MARK)}.*)\n', '', src, flags=re.M)


def with_marks(src: str, cc: str, opt: list) -> str:
    return ((COMPILER_MARK + cc + '\n' if cc != 'old_agbcc' else '')
            + (FLAGS_MARK + ' '.join(opt) + '\n' if opt != ['-O2'] else '') + strip_marks(src))


# outmatch's flag sets for the agbcc family (harness/rom.py FLAG_SETS), minus the ones agbcc rejects,
# plus gba-matching-decomp's flavours (flavour_sweep.py): -fprologue-bugfix (agbcc only; old_agbcc
# fails to compile and the set is skipped) and -mno-thumb-interwork.  -fhex-asm and -ffix-debug-line
# only change the assembly text / debug info, not the code.
# the flags sweep() combines: one choice per group (the first group must be set, the others
# may be left out).  Besides the optimisation level, each changes old_agbcc's or agbcc's
# instructions for some of src/c's functions (measured over all of them; -O3 = -O2, -g and
# -fno-common change nothing; layout/ABI flags like -fpack-struct are left out); the positive
# forms only matter below -O2.  A compiler that rejects a flag scores None for that set.
FLAG_GROUPS = [('-O2', '-O1', '-O0'), ('-fprologue-bugfix',), ('-mno-thumb-interwork',), ('-freduce-all-givs',),
               ('-fvolatile', '-fvolatile-global'), ('-fno-force-mem', '-fforce-mem'), ('-fforce-addr',),
               ('-fno-expensive-optimizations', '-fexpensive-optimizations'), ('-fno-regmove', '-fregmove'),
               ('-fno-cse-skip-blocks', '-fcse-skip-blocks'), ('-fno-cse-follow-jumps', '-fcse-follow-jumps'),
               ('-fno-gcse', '-fgcse'), ('-fno-rerun-cse-after-loop', '-frerun-cse-after-loop'),
               ('-fno-strength-reduce', '-fstrength-reduce'), ('-fno-rerun-loop-opt', '-frerun-loop-opt'),
               ('-fmove-all-movables',), ('-funroll-loops', '-funroll-all-loops'), ('-fno-inline',),
               ('-fno-strict-aliasing',), ('-foptimize-comparisons',)]


def flag_climb(evaluate, groups: list = FLAG_GROUPS) -> tuple:
    """Hill-climb over flag sets: from the first option of each required group (the first
    group) and nothing else, move to the best set that differs in one group's choice while
    that lowers EVALUATE(flags) (None = does not compile).  (score, flags) of the best set."""
    def flags(choice):
        return [c for c in choice if c]
    import itertools
    choice = tuple(g[0] if i == 0 else None for i, g in enumerate(groups))
    seen = {choice: evaluate(flags(choice))}

    def moves(cur, depth):
        for idx in itertools.combinations(range(len(groups)), depth):
            for opts in itertools.product(*(groups[i] + ((None,) if i else ()) for i in idx)):
                if all(o != cur[i] for i, o in zip(idx, opts)):
                    nxt = list(cur)
                    for i, o in zip(idx, opts):
                        nxt[i] = o
                    yield tuple(nxt)

    cur = choice
    while seen[cur] != 0:
        best = None
        for depth in (1, 2):    # pairs only when no single change helps (flags often tie)
            for nxt in moves(cur, depth):
                if nxt not in seen:
                    seen[nxt] = evaluate(flags(nxt))
                sc = seen[nxt]
                if sc == 0:
                    return 0, flags(nxt)
                if sc is not None and (best is None or sc < seen[best]):
                    best = nxt
            if best is not None and (seen[cur] is None or seen[best] < seen[cur]):
                break
        if best is None or seen[cur] is not None and seen[best] >= seen[cur]:
            break
        cur = best
    return seen[cur], flags(cur)


def sweep(stem: str, src: str) -> tuple:
    """Best (score, compiler, flags) of SRC over both compilers, climbing FLAG_GROUPS."""
    best = (None, None, None)
    for cc in ('old_agbcc', 'agbcc'):
        sc, opt = flag_climb(lambda f: score(stem, strip_marks(src), cc, f))
        if sc is not None and (best[0] is None or sc < best[0]):
            best = (sc, cc, opt)
        if sc == 0:
            break
    return best


def levers(stem: str, src: str, cc: str, opt: list, rounds: int = 20, jobs: int = 4,
           beam: int = 3, patience: int = 2) -> tuple:
    """Beam search over gxda.levers rewrites of SRC (outmatch's climb, widened): each round
    expands the BEAM best sources found so far that were not expanded yet and keeps going
    while the best score improves, or for PATIENCE rounds of ties (most levers leave the
    score alone, and a tie can be one step from a better variant; the score cache makes
    revisits free).  Returns (score, source)."""
    from gxda import levers as lv
    body = strip_marks(src)
    best = score(stem, body, cc, opt)
    if best is None:
        return None, src
    seen = {body: best}
    frontier, best_body, stale = [body], body, 0
    for _ in range(rounds):
        if best == 0 or not frontier:
            break
        vs = [v for b in frontier for v in lv.variants(b) if v not in seen]
        vs = list(dict.fromkeys(vs))
        with cf.ThreadPoolExecutor(jobs) as ex:
            for v, sc in zip(vs, ex.map(lambda v: score(stem, v, cc, opt), vs)):
                seen[v] = sc
        ranked = sorted((sc, v) for v, sc in seen.items() if sc is not None and v in vs)
        if not ranked:
            break
        if ranked[0][0] < best:
            best, best_body, stale = ranked[0][0], ranked[0][1], 0
        elif ranked[0][0] == best:
            stale += 1
        else:
            stale = patience + 1
        if stale > patience:
            break
        frontier = [v for sc, v in ranked[:beam] if sc <= best]
    return best, with_marks(best_body, cc, opt)


def idioms(stem: str, src: str, cc: str, opt: list, jobs: int = 4) -> tuple:
    """The best of SRC and gxda.idioms' rewrites of it and of every decompiler's draft for STEM; a
    rewrite wins a tie, since the levers get further from field accesses than from address
    arithmetic.  Returns (score, source)."""
    from gxda import idioms as idiom
    drafts = [src]
    for name in ('out.c', 'asmlift.c', 'm2c.c', 'ghidra.c'):
        path = os.path.join(OUT, stem, name)
        if os.path.exists(path) and open(path).read().strip():
            drafts.append(open(path).read())
    body = strip_marks(src)
    cands = [body]
    for d in dict.fromkeys(drafts):
        cands += [r for r in idiom.rewrite(strip_marks(d), stem_is_effect(stem)) if r not in cands]
    with cf.ThreadPoolExecutor(jobs) as ex:
        scores = list(ex.map(lambda c: score(stem, c, cc, opt), cands))
    ranked = [(sc, c == body, i) for i, (sc, c) in enumerate(zip(scores, cands)) if sc is not None]
    if not ranked:
        return None, src
    sc, same, i = min(ranked)
    return sc, src if same else with_marks(cands[i], cc, opt)


def stem_is_effect(stem: str) -> bool:
    """STEM is a card effect function, whose first parameter is a struct CardEffectArgs *."""
    return bool(re.match(r'(effect|condition|canTarget|cost|selectTarget)[A-Z]', stem))


@functools.lru_cache(maxsize=None)
def phase_version(phase: str) -> str:
    """What a --loop phase's result depends on besides the source: the lever code, the flag
    groups, the permuter settings, and the scoring.  A ledger row from another version (or
    an old row without one, for levers/sweeps) no longer counts as tried."""
    import hashlib
    from gxda import idioms as idiom, levers as lv
    dep = {'idioms': open(idiom.__file__).read() + inspect_source(idioms),
           'levers': open(lv.__file__).read() + inspect_source(levers),
           'sweep': repr(FLAG_GROUPS), 'flags': repr(FLAG_GROUPS),
           'permuter': repr(PERMUTER_WEIGHTS)}.get(phase, '')
    return hashlib.sha1(f'{SCORE_VERSION}{dep}'.encode()).hexdigest()[:8]


def inspect_source(fn) -> str:
    import inspect
    return inspect.getsource(fn)


def loop(stems: list, seeds: str = None, seconds: int = 300, jobs: int = 4,
         phases: tuple = ('idioms', 'sweep', 'levers', 'flags', 'permuter')) -> int:
    """idioms -> sweep -> levers -> flags -> permuter over STEMS (best first), from tmp/lift/best/STEM.c, a SEEDS/STEM.c
    or asmlift's out.c (functions asmlift wrote no C for are skipped).  A sweep (`flags`: the
    same after the levers) adopts another compiler or flags only when they match: the levers
    climb the default build, which almost every matched function uses.  tmp/lift/ledger.jsonl
    records each phase run with the source it started from and the one it left, so a run
    skips what an earlier one already tried and a phase's own result; improvements land in tmp/lift/best/, a match is
    marked in results.json for --apply."""
    import hashlib
    ledger_path, best_dir = os.path.join(OUT, 'ledger.jsonl'), os.path.join(OUT, 'best')
    os.makedirs(best_dir, exist_ok=True)
    done = set()
    if os.path.exists(ledger_path):
        for l in open(ledger_path):
            e = json.loads(l)
            if e.get('v') != phase_version(e['phase']):
                continue        # that phase's code changed since: worth another run
            done.add((e['stem'], e['phase'], e['sha']))
            if e.get('after'):      # rerunning a phase on its own output finds nothing new
                done.add((e['stem'], e['phase'], e['after']))
    res_path = os.path.join(OUT, 'results.json')
    results = json.load(open(res_path))
    matched = 0
    for stem in stems:
        if not os.path.exists(os.path.join(OUT, stem, 'target.o')):
            continue
        for cand in (os.path.join(best_dir, stem + '.c'), seeds and os.path.join(seeds, stem + '.c'),
                     os.path.join(OUT, stem, 'out.c')):
            if cand and os.path.exists(cand) and open(cand).read().strip():
                src = open(cand).read()
                break
        else:
            continue        # asmlift wrote no C
        cc, opt = 'old_agbcc', ['-O2']
        last = None     # the latest phase's score
        for phase in phases:
            sha = hashlib.sha1(src.encode()).hexdigest()[:16]
            if (stem, phase, sha) in done:
                continue
            if phase in ('sweep', 'flags'):
                sc, cc2, opt2 = sweep(stem, src)
                if sc == 0:
                    cc, opt, src = cc2, opt2, with_marks(src, cc2, opt2)
                elif sc is not None:    # back to the default build (older sweeps marked others)
                    cc, opt, src = 'old_agbcc', ['-O2'], strip_marks(src)
                    sc = score(stem, src, cc, opt)
            elif phase == 'idioms':
                cc, opt = file_build_text(src)
                sc, src = idioms(stem, src, cc, opt, jobs)
            elif phase == 'levers':
                cc, opt = file_build_text(src)
                sc, src = levers(stem, src, cc, opt)
            else:
                tmp = os.path.join(OUT, stem, 'seed.c')
                open(tmp, 'w').write(src)
                permute(stem, tmp, seconds=seconds, jobs=jobs)
                got = permuted_source(stem, src)
                sc = None
                if got:     # the permuter's own score; re-scored here like the other phases
                    cand_sc = score(stem, got[1], cc, opt)
                    if cand_sc is not None and (last is None or cand_sc <= last):
                        sc, src = cand_sc, got[1]
            with open(ledger_path, 'a') as fh:
                fh.write(json.dumps({'stem': stem, 'phase': phase, 'sha': sha, 'score': sc, 'v': phase_version(phase),
                                     'after': hashlib.sha1(src.encode()).hexdigest()[:16],
                                     'cc': cc, 'flags': opt}) + '\n')
            print(json.dumps({'stem': stem, 'phase': phase, 'score': sc}), flush=True)
            if sc is not None:
                last = sc
                open(os.path.join(best_dir, stem + '.c'), 'w').write(src)
            if sc == 0:
                cc, opt = file_build_text(src)
                open(os.path.join(OUT, stem, 'out.c'), 'w').write(prettify(stem, strip_marks(src), cc, opt))
                results[stem] = dict(results.get(stem, {}), status='match', compiler=cc,
                                     flags=opt if opt != ['-O2'] else None)
                json.dump(results, open(res_path, 'w'), indent=1, sort_keys=True)
                matched += 1
                break
    print(f'{matched} matched; run --apply to move them into src/c')
    return 0


def file_build_text(src: str) -> tuple:
    """(compiler, optimisation flags) the header lines of C text SRC ask for."""
    head = src.split('\n')[:2]
    cc = compiler_of(head[0])
    return cc, next((l[len(FLAGS_MARK):].split() for l in head if l.startswith(FLAGS_MARK)), ['-O2'])


def classify(stem: str) -> dict:
    """How far asmlift's printed C (compiled with our headers) is from the target."""
    import difflib
    d = os.path.join(OUT, stem)
    if not open(os.path.join(d, 'out.c')).read().strip():
        return {'kind': 'no C'}
    decls = drop_declared(re.findall(r'^asmlift:   (extern .*)$', open(os.path.join(d, 'log.txt')).read(), re.M))
    obj = os.path.join(d, 'cls.o')
    if compile_c(os.path.join(d, 'out.c'), decls, obj):
        return {'kind': 'compile-error'}
    a, b = disasm(obj), disasm(os.path.join(d, 'target.o'))
    ops = [op for op in difflib.SequenceMatcher(None, a, b).get_opcodes() if op[0] != 'equal']
    n = sum(max(i2 - i1, j2 - j1) for _, i1, i2, j1, j2 in ops)
    if not ops:
        kind = 'match'
    elif len(a) < len(b):
        kind = 'candidate shorter'
    elif len(a) > len(b):
        kind = 'candidate longer'
    elif sorted(re.sub(r'\br\d+\b', 'r', x) for x in a) == sorted(re.sub(r'\br\d+\b', 'r', x) for x in b):
        kind = 'registers only' if [re.sub(r'\br\d+\b', 'r', x) for x in a] == \
            [re.sub(r'\br\d+\b', 'r', x) for x in b] else 'instruction order'
    else:
        kind = 'same length, other'
    return {'kind': kind, 'lines': n, 'len': len(b)}


PERMUTER_WEIGHTS = {'perm_add_self_assignment': 5, 'perm_duplicate_assignment': 5, 'perm_condition': 10,
                    'perm_add_mask': 10, 'perm_empty_stmt': 5}


def permute(stem: str, cfile: str = None, seconds: int = 600, jobs: int = 4) -> int:
    """Run decomp-permuter (tools/permuter, gitignored) on STEM's C (default asmlift's out.c):
    tmp/permute/STEM/ gets base.c (preprocessed with the headers and fitted declarations),
    target.o, compile.sh (the file's compiler) and settings.toml.  Improved candidates land in
    its output-*/ folders; a score of 0 is a match."""
    d = os.path.join(OUT, stem)
    cfile = cfile or os.path.join(d, 'out.c')
    pd = os.path.join(ROOT, 'tmp', 'permute', stem)
    shutil.rmtree(pd, ignore_errors=True)
    os.makedirs(pd)
    src = '#include "global.h"\n#include "ram.h"\n' + ''.join(x + '\n' for x in fitted_decls(stem, cfile)) + open(cfile).read()
    pre = subprocess.run(['arm-none-eabi-gcc', '-E', '-P', '-x', 'c', *paths.c_include_args(), '-'],
                         input=src, capture_output=True, text=True, check=True).stdout
    # the attribute on a bitfield is for the modern gcc's offsets only; the permuter's parser rejects it
    pre = re.sub(r'(:\s*\d+)\s*__attribute__\(\(packed\)\)', r'\1', pre)
    # its printer drops the mode of an enum in 8 or 16 bits (Zone16), which is computed like u8 or u16
    pre = re.sub(r'typedef enum \w+ (\w+) __attribute__\(\(mode\((QI|HI)\)\)\);',
                 lambda m: f'typedef {"u8" if m[2] == "QI" else "u16"} {m[1]};', pre)
    open(os.path.join(pd, 'base.c'), 'w').write(pre)
    # the target without the trailing pad to the next function (agbcc's output ends at the
    # return; the permuter would count the pad as a missing instruction)
    text = open(os.path.join(d, 'in.s')).read()
    text = re.sub(r'\n\s*\.hword 0x0000[^\n]*\s*$', '\n', text)
    if not assemble(text, os.path.join(pd, 'target.o')):
        shutil.copy(os.path.join(d, 'target.o'), os.path.join(pd, 'target.o'))
    cc, opt = file_build(cfile)
    sh = os.path.join(pd, 'compile.sh')
    open(sh, 'w').write(f'#!/bin/sh\nset -e\n"{os.path.join(ROOT, "tools", "agbcc", "bin", cc)}" {" ".join(opt)} -mthumb-interwork '
                        f'"$1" -o "$3.s"\n{" ".join(AS)} "$3.s" -o "$3"\nrm -f "$3.s"\n')
    os.chmod(sh, 0o755)
    name = re.search(r'^([A-Za-z_]\w*):', open(src_path(stem)).read(), re.M)[1]
    # the gcc profile damps passes written for IDO; agbcc's register allocation does react to
    # self/duplicate assignments, condition rewrites and masks (pret's matching tricks)
    open(os.path.join(pd, 'settings.toml'), 'w').write(
        f'func_name = "{name}"\ncompiler_type = "gcc"\n\n[weight_overrides]\n'
        + ''.join(f'{k} = {v}\n' for k, v in PERMUTER_WEIGHTS.items()))
    # the permuter imports `toml`; Python's tomllib reads the same files
    shim = os.path.join(ROOT, 'tmp', 'permute', 'shim')
    os.makedirs(shim, exist_ok=True)
    open(os.path.join(shim, 'toml.py'), 'w').write(
        'import tomllib\n\ndef load(f):\n    return tomllib.loads(f.read())\n\n\ndef loads(s):\n    return tomllib.loads(s)\n')
    # the permuter's temporary files (and any a killed worker leaves) go in a folder of their own,
    # removed after the run, not in /tmp
    scratch = os.path.join(pd, 'tmp')
    shutil.rmtree(scratch, ignore_errors=True)
    os.makedirs(scratch)
    env = dict(os.environ, PYTHONPATH=shim, TMPDIR=scratch)
    try:
        # own process group: on timeout the permuter's forkserver workers go too
        # tools/pyenv: a Python with Levenshtein (nix, gitignored) for the edit-distance scorer
        py = os.path.join(ROOT, 'tools', 'pyenv', 'bin', 'python3')
        algo = ['--algorithm', 'levenshtein'] if os.path.exists(py) else []
        proc = subprocess.Popen([py if algo else sys.executable, os.path.join(ROOT, 'tools', 'permuter', 'permuter.py'),
                                 pd, '-j', str(jobs), '--stop-on-zero', *algo], env=env, start_new_session=True,
                                stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        log, err = proc.communicate(timeout=seconds)
    except subprocess.TimeoutExpired:
        os.killpg(proc.pid, signal.SIGTERM)
        log, err = proc.communicate()
    shutil.rmtree(scratch, ignore_errors=True)
    base = re.search(r'base score = (\d+)', log)
    outs = sorted((int(m[1]), o) for o in os.listdir(pd) if (m := re.match(r'output-(\d+)-', o)))
    if not base:
        print(log[-1000:], err[-1000:])
    print(f'base score: {base[1] if base else "?"}; '
          + (f'best: {outs[0][0]} in {os.path.join(pd, outs[0][1])}' if outs else 'no improvement'))
    return 0 if (outs and outs[0][0] == 0) or (base and base[1] == '0') else 1


def top_items(text: str) -> list:
    """The top-level declarations/definitions of C TEXT, each as its text."""
    items, depth, start, i = [], 0, 0, 0
    while i < len(text):
        c = text[i]
        if c == '{':
            depth += 1
        elif c == '}':
            depth -= 1
            if depth == 0 and not re.match(r'\s*[;\w*]', text[i + 1:]):     # end of a function body
                items.append(text[start:i + 1].strip())
                start = i + 1
        elif c == ';' and depth == 0:
            items.append(text[start:i + 1].strip())
            start = i + 1
        i += 1
    return [x for x in items if x]


def item_name(item: str) -> str:
    """What a top-level item declares: `struct X` for a tag, else the declared identifier."""
    m = re.match(r'(?:typedef\s+)?(struct|union|enum)\s+(\w+)\s*\{', item)
    if m and not item.startswith('typedef'):
        return f'{m[1]} {m[2]}'
    item = re.sub(r'\s*__attribute__\s*\(\(.*?\)\)+', '', item)
    head = item.split('{')[0] if '(' in item.split('{')[0] or not item.startswith('typedef') else item
    m = re.search(r'(\w+)\s*(?:\(|\[|;|=|$)', re.sub(r'\{.*\}', '', head, flags=re.S).strip())
    return m[1] if m else item


@functools.lru_cache(maxsize=None)
def header_items(includes: str = '') -> frozenset:
    pre = subprocess.run(['arm-none-eabi-gcc', '-E', '-P', '-x', 'c', *paths.c_include_args(), '-'],
                         input='#include "global.h"\n#include "ram.h"\n' + includes,
                         capture_output=True, text=True, check=True).stdout
    return frozenset(item_name(x) for x in top_items(pre))


def permuted_source(stem: str, src: str):
    """The best permuter output for STEM (tmp/permute/STEM/output-*/source.c, preprocessed
    and reformatted) as a C file again: SRC's compiler/flags and #include lines, then the
    items those headers do not declare.  (score, text), or None without output."""
    pd = os.path.join(ROOT, 'tmp', 'permute', stem)
    outs = sorted((int(m[1]), o) for o in (os.listdir(pd) if os.path.isdir(pd) else ())
                  if (m := re.match(r'output-(\d+)-', o)))
    if not outs:
        return None
    body = open(os.path.join(pd, outs[0][1], 'source.c')).read()
    includes = ''.join(l + '\n' for l in src.split('\n') if l.startswith('#include'))
    keep = [x for x in top_items(body) if item_name(x) not in header_items(includes)]
    marks = ''.join(l + '\n' for l in src.split('\n')[:2]
                    if l.startswith((COMPILER_MARK, FLAGS_MARK)))
    return outs[0][0], marks + includes + '\n' + '\n\n'.join(keep) + '\n'


def apply(stems: list, results: dict) -> int:
    addrs = {}
    for l in subprocess.run(['arm-none-eabi-nm', SYM_ELF], capture_output=True, text=True).stdout.splitlines():
        v, _, n = l.split()
        addrs[n] = int(v, 16)
    done = 0
    live = paths.func_sources()
    for stem in stems:
        r = results.get(stem)
        best = os.path.join(OUT, 'best', stem + '.c')    # a --levers/--loop result
        if not r or (r['status'] != 'match' and not os.path.exists(best)):
            continue
        name = r.get('name')
        if not name or stem not in live:
            continue    # no lifted output, or already applied
        src = src_path(stem)
        asm = open(src).read()
        # inner entry points other code branches to: linker-script symbols at their offset
        inner = [l for l in re.findall(r'^([A-Za-z_]\w*):', asm, re.M) if l != name]
        if name not in addrs or any(l not in addrs for l in inner) or addrs[name] % 4:
            continue    # unknown addresses, or a start agbcc's `.align 2` cannot produce
        entries = [f'{l} = {name} + 0x{addrs[l] - addrs[name]:X};   /* entry inside {name} */' for l in inner]
        code = [l.split('@')[0].strip() for l in asm.splitlines() if l.split('@')[0].strip()]
        pad = code[-1] == '.hword 0x0000'   # trailing pad up to the next function
        d = os.path.join(OUT, stem)
        decls = fitted_decls(stem, os.path.join(d, 'out.c'))
        cname = os.path.join(os.path.dirname(rel(stem)), stem.lstrip('_'))   # same subfolder
        cfile = os.path.join(paths.C_DIR, cname + '.c')
        os.makedirs(os.path.dirname(cfile), exist_ok=True)
        texts = []
        mark = (COMPILER_MARK + r['compiler'] + '\n' if r.get('compiler', 'old_agbcc') != 'old_agbcc' else '') + \
            (FLAGS_MARK + ' '.join(r['flags']) + '\n' if r.get('flags') else '')
        head = mark + '#include "global.h"\n\n' + ''.join(x + '\n' for x in decls) + ('\n' if decls else '')
        if r['status'] == 'match':    # asmlift's own C with its fitted declarations
            texts.append(head + open(os.path.join(d, 'out.c')).read())
        if os.path.exists(best):      # from --levers/--loop: complete C, or a bare function body
            b = open(best).read()
            texts.append(b if re.search(r'^#include "global\.h"', b, re.M) else head + b)
        # the plain register names first (they add `volatile` where asmlift had none)
        texts = [t for x in texts for t in dict.fromkeys((hwnames.plain(x), hwnames.exact(x)))]
        cand = os.path.join(d, 'cand.o')
        # a callee named since the function was lifted still has its F_<address> name in the draft
        at = {v: n for n, v in addrs.items() if not n.startswith('F_')}
        def current(x):
            return re.sub(r'\bF_([0-9A-F]{8})\b', lambda m: m[0] if m[0] in addrs else at.get(int(m[1], 16), m[0]), x)
        texts = [current(x) for x in texts]
        for text in texts:            # must compile to the target as written into src/c
            open(cfile, 'w').write(cheaders.add_includes(cclean.clean(text)))
            if shutil.which('clang-format'):    # house style (.clang-format); layout never changes the code
                subprocess.run(['clang-format', '-i', cfile], check=False)
            if not compile_c(cfile, [], cand) and disasm(cand) == [current(x) for x in disasm(os.path.join(d, 'target.o'))]:
                break
        else:
            os.remove(cfile)
            r['status'] = 'mismatch'
            continue
        if not ldlayout.replace_object(f'func/{rel(stem)}', [
                f'tmp/obj/c/{cname}.o(.rom)   /* @ generated by agbcc from src/c/{cname}.c */']
                + entries + (['. = ALIGN(4);'] if pad else [])):
            os.remove(cfile)
            continue
        if 'REGION_' in asm:    # only the US code was compared
            print(f'{cname}: the asm had region differences, add them to {cfile} (#ifdef REGION_*)')
        os.remove(src)
        done += 1
    print(f'{done} functions moved to src/c')
    return 0


def fitted_decls(stem: str, cfile: str) -> list:
    """asmlift's fitted `extern`s for STEM minus what the headers or CFILE itself declare
    (a hand-edited file may give a name a better type)."""
    log = os.path.join(OUT, stem, 'log.txt')     # none where asmlift never ran (convert error)
    decls = drop_declared(re.findall(r'^asmlift:   (extern .*)$',
                                     open(log).read() if os.path.exists(log) else '', re.M))
    text = open(cfile).read() if os.path.exists(cfile) else ''
    for name in re.findall(r'^#include "(game/[\w/]+\.h)"', text, re.M):     # and what the game headers it uses declare
        text += open(os.path.join(paths.INCLUDE_DIR, name)).read()
    own = set(re.findall(r'^extern [^;(]*?(\w+)\s*(?:\[[^\]]*\])*;', text, re.M))
    return [x for x in decls if re.search(r'(\w+)\s*(?:\[[^\]]*\])*\s*;', x)[1] not in own]


def header_names() -> set:
    """Names src/include/gba/gba.h, syscall.h and ram.h (via its includes) declare."""
    hdrs = [os.path.join(paths.INCLUDE_DIR, h) for h in ('gba/gba.h', 'gba/syscall.h')]
    hdrs += [os.path.join(paths.INCLUDE_DIR, i) for i in
             re.findall(r'#include "([^"]+)"', open(os.path.join(paths.INCLUDE_DIR, 'ram.h')).read())]
    return {n for h in hdrs for n in re.findall(r'^(?:extern (?:struct )?\w+|#define|\w+[ *]+(?=\w+\())[ *]*(\w+)',
                                                 open(h).read(), re.M)}


def drop_declared(decls: list) -> list:
    """asmlift's fitted `extern` lines minus the names our headers already declare."""
    names = header_names()
    def name(x):
        m = re.search(r'(\w+)\s*(?:\[[^\]]*\])*\s*;', x)
        return m[1] if m else None
    return [x for x in decls if name(x) not in names]


ARG_REGS = ('r0', 'r1', 'r2', 'r3')
NO_DEST_OPS = ('str', 'cmp', 'cmn', 'tst', 'push', 'b', 'bx', 'stm', '.')


def arity(text: str, callee: dict) -> int:
    """Argument count of a Thumb function source: the highest of r0-r3 read before
    being written, scanning linearly past returns (calls read the callee's
    known arguments and clobber r0-r3).  Approximate (no control flow)."""
    written, used = set(), -1
    for line in text.splitlines():
        s = re.sub(r'\s+', ' ', line.split('@')[0]).strip()
        if not s or s.startswith(('.', '#')) or s.endswith(':'):
            continue
        op, _, rest = s.partition(' ')
        op = op.rstrip('s') if op not in ('bls', 'bcs', 'bhs', 'bcc', 'bvs') else op
        regs = re.findall(r'\b(r[0-3])\b', rest)
        if op == 'bl':
            for i in range(min(callee.get(rest.strip(), 0), 4)):   # args 5+ go on the stack
                if ARG_REGS[i] not in written:
                    used = max(used, i)
            written |= set(ARG_REGS)
            continue
        if op in ('bx', 'pop') and ('pc' in rest or op == 'bx') or s.startswith('mov pc'):
            continue    # code after an early return is reached by a branch from above
        if op.startswith('push') or op.startswith(NO_DEST_OPS) and op not in ('bic',):
            reads = regs
            dest = None
        else:
            ops = [o.strip() for o in re.split(r',(?![^\[]*\])', rest)]
            dest = ops[0] if re.fullmatch(r'r[0-3]', ops[0] or '') else None
            two_op = len(ops) == 2 and not op.startswith(('ldr', 'mov', 'neg', 'mvn'))
            reads = re.findall(r'\b(r[0-3])\b', ', '.join(ops[1:])) + ([dest] if two_op and dest else [])
        for rg in reads:
            if rg not in written:
                used = max(used, ARG_REGS.index(rg))
        if dest:
            written.add(dest)
    return used + 1


def stack_params(text: str) -> int:
    """Argument count a function's reads above its own frame show (`ldr rX, [sp, #k]` past
    the registers its first push saves and its `sub sp`): 4 + the stack words read; 0 if none."""
    base, top = None, -1
    for line in text.splitlines():
        s = re.sub(r'\s+', ' ', line.split('@')[0]).strip()
        if base is None:
            m = re.match(r'push \{(.*)\}', s)
            if m:
                base = 0
                for part in m[1].split(','):
                    a, _, b = part.strip().partition('-')
                    base += 4 * (int(b[1:]) - int(a[1:]) + 1 if b else 1)
            continue
        m = re.match(r'(?:push \{(.*)\}|sub sp, #(\d+)|add sp, #(\d+))$', s)
        if m and m[2] and top < 0:
            base += int(m[2])
            continue
        if m and m[1] and top < 0:      # the high registers, pushed after the low ones
            base += 4 * len(m[1].split(','))
            continue
        if re.match(r'(?:add|sub|mov) sp, r', s):
            return 0    # a frame sized in a register: not followed
        m = re.match(r'ldr\w* r\d+, \[sp, #(\d+)\]', s)
        if m and base <= int(m[1]) < base + 32:     # at most 12 arguments
            top = max(top, int(m[1]) - base)
        if re.match(r'(pop|bx)\b', s):
            break
    return 4 + top // 4 + 1 if top >= 0 else 0


def write_protos() -> str:
    """tmp/lift/proto.json: {function: {params: N}} for every function source (named
    by its first label), iterated so callees' counts propagate through calls."""
    names = names_from_main()
    texts = {}
    for stem in paths.func_sources():
        pre = pre_path(stem)    # register #defines expanded
        t = open(pre if os.path.exists(pre) else src_path(stem)).read()
        lab = re.search(r'^([A-Za-z_]\w*):', t, re.M)
        name = names.get(stem) or (lab[1] if lab else None)
        if name and not re.search(r'^\s*\.arm\b', t, re.M):
            texts[name] = t
    fixed = {}     # functions already in C: their signature's parameter count
    for f in glob.glob(os.path.join(paths.C_DIR, '**', '*.c'), recursive=True):
        for name, params in re.findall(r'^\w[\w \*]*?\b(\w+)\(([^)]*)\)\s*\{', open(f).read(), re.M):
            fixed[name] = 0 if params.strip() in ('', 'void') else params.count(',') + 1
    callee = dict(fixed)
    for _ in range(4):
        callee = {**{n: arity(t, callee) for n, t in texts.items()}, **fixed}
    # call-site evidence (a stub like DebugPrint ignores arguments its callers pass): the
    # most common count of r0-r3 set since the previous call/label before `bl NAME`
    sites = {}
    for t in texts.values():
        setr, stack = set(), set()
        for line in t.splitlines():
            s = re.sub(r'\s+', ' ', line.split('@')[0]).strip()
            if not s or s.endswith(':') or re.match(r'b\w* ', s) and not s.startswith('bl '):
                setr, stack = set(), set()
                continue
            m = re.match(r'bl (\w+)$', s)
            if m:
                n = max((ARG_REGS.index(x) + 1 for x in setr), default=0)
                while n >= 4 and 4 * (n - 4) in stack:     # arguments 5+ are stored at [sp, #0], [sp, #4], ...
                    n += 1
                sites.setdefault(m[1], []).append(n)
                setr, stack = set(), set()
                continue
            st = re.match(r'str r\d+, \[sp, #(\d+)\]', s)
            if st:
                stack.add(int(st[1]))
            d = re.match(r'[a-z]+ (r[0-3])\b', s)
            if d and not s.startswith(('str', 'cmp', 'cmn', 'tst')):
                setr.add(d[1])
    for n, t in texts.items():
        k = stack_params(t)
        if k > 4:
            callee[n] = max(callee.get(n, 0), k)
    for n, counts in sites.items():
        # the count most callers set: a body that never reads its last argument (or reads it
        # only on paths arity() cannot follow) still takes it, and a prototype with too few
        # parameters drops that register from every call (effectNeedleWorm)
        mode = max(set(counts), key=counts.count)
        callee[n] = max(callee.get(n, 0), mode)
    path = os.path.join(OUT, 'proto.json')
    json.dump({n: {'params': k} for n, k in sorted(callee.items())}, open(path, 'w'), indent=0)
    return path


def build_symbol_elf() -> None:
    """tmp/rebuilt.elf (symbols made global) plus the DWARF of src/include/gba/gba.h and
    src/include/ram.h: each `extern T Name;` there is defined in a sidecar compiled by modern gcc
    with -g, so asmlift sees the RAM blocks' struct layouts (field names,
    bitfields) at the addresses the symbol table gives them."""
    side = os.path.join(OUT, 'types.c')
    hdrs = [os.path.join(paths.INCLUDE_DIR, h) for h in ('gba/gba.h', 'gba/syscall.h')]
    hdrs += [os.path.join(paths.INCLUDE_DIR, i) for i in
             re.findall(r'#include "([^"]+)"', open(os.path.join(paths.INCLUDE_DIR, 'ram.h')).read())]
    defs = []
    for h in hdrs:
        for t, n, arr, k in re.findall(r'^extern ((?:struct )?\w+) (\w+)(\[(\d*)\])?;', open(h).read(), re.M):
            defs.append(f'{t} {n}{f"[{k or 1}]" if arr else ""};\n')
    open(side, 'w').write('#include "global.h"\n#include "ram.h"\n' + ''.join(defs))
    obj = os.path.join(OUT, 'types.o')
    structs.compile_dwarf(side, obj)
    add = []
    for sec in ('.debug_abbrev', '.debug_info', '.debug_str'):
        b = os.path.join(OUT, sec[1:] + '.bin')
        subprocess.run(['arm-none-eabi-objcopy', f'--dump-section={sec}={b}', obj], check=True)
        add += ['--add-section', f'{sec}={b}']
    # absolute symbols (RAM, I/O) without a declaration above are left out: asmlift then
    # declares them itself (an untyped ELF symbol would be used undeclared)
    typed = {re.search(r'(\w+)(\[\d+\])?;', d)[1] for d in defs}
    strip = os.path.join(OUT, 'untyped_abs.txt')
    open(strip, 'w').write(''.join(
        l.split()[2] + '\n' for l in subprocess.run(['arm-none-eabi-nm', ELF], capture_output=True,
                                                    text=True).stdout.splitlines()
        if l.split()[1] in 'aA' and l.split()[2] not in typed))
    subprocess.run(['arm-none-eabi-objcopy', *add, f'--strip-symbols={strip}', '--wildcard',
                    '--globalize-symbol=*', ELF, SYM_ELF + '.new'], check=True)
    os.replace(SYM_ELF + '.new', SYM_ELF)   # atomic: a running lift may be reading it


REMOTE_DIR = '.cache/gxda-lift'     # on the remote host, relative to its home
# what a lift run reads (tools/agbcc: the prebuilt compilers, whose ELF interpreter must exist
# on the host, e.g. the same glibc copied with `nix copy --to ssh-ng://HOST <glibc path>`)
REMOTE_INPUTS = ['tools/lift.py', 'tools/gxda', 'tools/agbcc', 'tools/asmlift', 'tools/m2c', 'tools/pyenv', 'src/include', 'src/asm', 'src/c',
                 'src/ld', 'src/linker.ld', 'src/data', 'decomp.yaml', 'tmp/rebuilt.elf']


@functools.lru_cache(maxsize=None)
def call_sites() -> dict:
    """{function name: [files that call it]} over the asm (`bl`/`b` NAME) and C (`NAME(`) sources."""
    sites = {}
    for path in glob.glob(os.path.join(ROOT, 'src', 'asm', '**', '*.S'), recursive=True):
        for n in set(re.findall(r'^\s+bl?\s+([A-Za-z_]\w*)', open(path).read(), re.M)):
            sites.setdefault(n, []).append(os.path.relpath(path, ROOT))
    for path in glob.glob(os.path.join(ROOT, 'src', 'c', '**', '*.c'), recursive=True):
        for n in set(re.findall(r'\b([A-Za-z_]\w*)\s*\(', open(path).read())):
            sites.setdefault(n, []).append(os.path.relpath(path, ROOT))
    return sites


def declined(stem: str) -> bool:
    """True when STEM has no C to climb from: asmlift wrote none and no best/ file exists."""
    out, best = os.path.join(OUT, stem, 'out.c'), os.path.join(OUT, 'best', stem + '.c')
    return (os.path.exists(os.path.join(OUT, stem, 'in.s')) and not (os.path.exists(out) and open(out).read().strip())
            and not (os.path.exists(best) and open(best).read().strip()))


def draft_packet(stem: str) -> str:
    """Everything known about STEM in one markdown page to write a first C draft from: the
    target asm, why asmlift declined, m2c's attempt, the callees' prototypes, the RAM blocks
    it loads (and their struct headers) and its callers."""
    d = os.path.join(OUT, stem)
    res = json.load(open(os.path.join(OUT, 'results.json'))).get(stem, {})
    name = res.get('name', stem.lstrip('_'))
    asm = open(os.path.join(d, 'in.s')).read()
    log = open(os.path.join(d, 'log.txt')).read() if os.path.exists(os.path.join(d, 'log.txt')) else ''
    why = re.findall(r'\[(?:declined|error)\].*', log) or [f'no C ({res.get("status", "not run")})']
    protos = json.load(open(os.path.join(OUT, 'proto.json')))
    callees = sorted(set(re.findall(r'^\s+bl\s+([A-Za-z_]\w*)', asm, re.M)))
    loads = sorted(set(re.findall(r'=\s*([A-Za-z_]\w*)', asm)) | set(re.findall(r'\.word\s+([A-Za-z_]\w*)', asm)))
    blocks = [x for x in loads if os.path.exists(os.path.join(ROOT, 'src', 'include', 'structs', x + '.h'))]
    callers = sorted(set(call_sites().get(name, [])) - {rel(stem)})
    insns = len(re.findall(r'^\s+[a-z]', asm, re.M))
    parts = [f'# {name}', '', f'- source: `{rel(stem)}`', f'- {insns} instructions, {protos.get(name, {}).get("params", "?")} '
             f'parameters (from its callers)', f'- asmlift: {"; ".join(w.strip() for w in why)}']
    m2c = os.path.join(d, 'm2c.c')
    parts.append(f'- m2c: score {res["m2c"]}' if isinstance(res.get('m2c'), int) else f'- m2c: {res.get("m2c") or "no compilable C"}')
    parts += ['', '## Target (agbcc-style, `ldr =` pools explicit)', '```asm', asm.rstrip(), '```']
    if os.path.exists(m2c):
        parts += ['', '## m2c draft', '```c', open(m2c).read().rstrip(), '```']
    if callees:
        parts += ['', '## Calls'] + [f'- `{c}`: {protos[c]["params"]} parameters' if c in protos else f'- `{c}`' for c in callees]
    if loads:
        parts += ['', '## Symbols loaded'] + [f'- `{x}`' + (f' (struct header `src/include/structs/{x}.h`)' if x in blocks else '')
                                              for x in loads]
    if callers:
        parts += ['', '## Callers'] + [f'- `{c}`' for c in callers[:20]] + ([f'- ... {len(callers) - 20} more'] if len(callers) > 20 else [])
    parts += ['', '## Test', '```', f'python3 tools/lift.py --diff {stem} draft.c       # 0 = match',
              f'cp draft.c tmp/lift/best/{stem}.c                # then --loop --only {stem} climbs from it', '```',
              'The file includes `global.h` and the `structs/<Name>.h` headers it uses; `ram.h` has them all.', '']
    return '\n'.join(parts)


def remote_sync(host: str, extra: list = ()) -> None:
    """Copy the inputs (and EXTRA paths, relative to the repo) to HOST."""
    subprocess.run(['ssh', host, f'mkdir -p {REMOTE_DIR}/tmp/preprocessed/asm {REMOTE_DIR}/tmp/lift'], check=True)
    subprocess.run(['rsync', '-a', '--relative', '--delete', '--exclude', '__pycache__', *REMOTE_INPUTS, *extra,
                    f'{host}:{REMOTE_DIR}/'], cwd=ROOT, check=True)
    # tmp/generated may be a symlink here, and a plain folder there
    subprocess.run(['ssh', host, f'cd {REMOTE_DIR}/tmp && if [ -L generated ]; then rm generated; fi'], check=True)
    subprocess.run(['rsync', '-a', '--delete', 'tmp/generated/', f'{host}:{REMOTE_DIR}/tmp/generated/'], cwd=ROOT, check=True)
    # the preprocessed tree links to src/asm by absolute paths: copy the files instead
    subprocess.run(['rsync', '-aL', '--delete', 'tmp/preprocessed/asm/', f'{host}:{REMOTE_DIR}/tmp/preprocessed/asm/'],
                   cwd=ROOT, check=True)
    # the score cache, merged (never deleted) both ways
    os.makedirs(os.path.join(OUT, 'cache'), exist_ok=True)
    subprocess.run(['rsync', '-a', os.path.join(OUT, 'cache') + '/', f'{host}:{REMOTE_DIR}/tmp/lift/cache/'], check=True)


def remote_cache_back(host: str) -> None:
    subprocess.run(['rsync', '-a', f'{host}:{REMOTE_DIR}/tmp/lift/cache/', os.path.join(OUT, 'cache') + '/'])


def remote_run(host: str, stems: list, cmd: str, what: str):
    """Start `lift.py ... --only @list` (CMD, run in the remote copy) for STEMS on HOST in the
    background; returns (process, stems, log path). Temporary files go under the remote copy,
    not the host's /tmp (whose filesystem may be small)."""
    log = os.path.join(OUT, 'remote.log')
    proc = subprocess.Popen(['ssh', host, f'cat > {REMOTE_DIR}/tmp/lift/remote_only.txt && cd {REMOTE_DIR} && mkdir -p tmp/sys && TMPDIR=$PWD/tmp/sys {cmd}'],
                            stdin=subprocess.PIPE, stdout=open(log, 'w'), stderr=subprocess.STDOUT, text=True)
    proc.stdin.write('\n'.join(stems) + '\n')
    proc.stdin.close()
    print(f'{len(stems)} {what} on {host} (log: {log})', file=sys.stderr, flush=True)
    return proc, stems, log


def remote_start(host: str, stems: list, jobs: int, cflags: str):
    """Copy the inputs to HOST and start `lift.py --only STEMS` there."""
    remote_sync(host)
    return remote_run(host, stems, f'rm -f tmp/lift/results.json && python3 tools/lift.py --only @tmp/lift/remote_only.txt '
                      f'--jobs {jobs} --cflags {shlex.quote(cflags)}', 'functions')


def remote_loop_start(host: str, stems: list, jobs: int, seconds: int, phases: str):
    """Copy the inputs and the lift state STEMS need (targets, asmlift's C, best/, the ledger)
    plus the permuter to HOST and start `lift.py --loop` on STEMS there."""
    lst = os.path.join(OUT, 'remote_files.txt')
    names = ['results.json', 'ledger.jsonl', 'near.json', 'symbols.elf', 'consts.inc', 'all_consts.inc', 'proto.json']
    names += [f'{s}/' for s in stems] + [f'best/{s}.c' for s in stems if os.path.exists(os.path.join(OUT, 'best', s + '.c'))]
    open(lst, 'w').write(''.join(n + '\n' for n in names if os.path.exists(os.path.join(OUT, n))))
    remote_sync(host, ['tools/permuter'])
    subprocess.run(['rsync', '-ar', f'--files-from={lst}', OUT + '/', f'{host}:{REMOTE_DIR}/tmp/lift/'], check=True)
    return remote_run(host, stems, f'GXDA_LIFT_REMOTE=1 python3 tools/lift.py --loop --only @tmp/lift/remote_only.txt --jobs {jobs} '
                      f'--seconds {seconds} --phases {shlex.quote(phases)}', 'functions to loop')


def remote_loop_finish(host: str, proc, stems: list, log: str) -> int:
    """Wait for the remote --loop, then bring back its best/ files, the matches' C (out.c),
    its ledger lines and its matches."""
    if proc.wait():
        print(f'remote run failed ({proc.returncode}), see {log}', file=sys.stderr)
    remote_cache_back(host)
    lst = os.path.join(OUT, 'remote_files.txt')
    open(lst, 'w').write(''.join(f'best/{s}.c\n{s}/out.c\n' for s in stems))
    subprocess.run(['rsync', '-a', f'--files-from={lst}', f'{host}:{REMOTE_DIR}/tmp/lift/', OUT + '/'])
    for name in ('ledger.jsonl', 'results.json'):
        subprocess.run(['rsync', '-a', f'{host}:{REMOTE_DIR}/tmp/lift/{name}', os.path.join(OUT, 'remote_' + name)])
    ledger = os.path.join(OUT, 'ledger.jsonl')
    have = set(open(ledger).read().splitlines()) if os.path.exists(ledger) else set()
    theirs = os.path.join(OUT, 'remote_ledger.jsonl')
    new = [l for l in (open(theirs).read().splitlines() if os.path.exists(theirs) else [])
           if l not in have and json.loads(l)['stem'] in set(stems)]
    with open(ledger, 'a') as fh:
        fh.write(''.join(l + '\n' for l in new))
    res_path = os.path.join(OUT, 'results.json')
    results = json.load(open(res_path))
    got = json.load(open(os.path.join(OUT, 'remote_results.json')))
    matched = [s for s in stems if got.get(s, {}).get('status') == 'match']
    for s in matched:
        results[s] = got[s]
    json.dump(results, open(res_path, 'w'), indent=1, sort_keys=True)
    # the permuter's outputs (a remote that predates permuted_source left its matches there)
    subprocess.run(['rsync', '-a', '--include=*/', '--include=output-*/**', '--exclude=*',
                    f'{host}:{REMOTE_DIR}/tmp/permute/', os.path.join(ROOT, 'tmp', 'permute') + '/'])
    matched += harvest_permuted([s for s in stems if s not in matched])
    print(f'{len(matched)} matched on {host}')
    return len(matched)


ALIAS_SIZES = {'u8': 1, 's8': 1, 'u16': 2, 's16': 2, 'u32': 4, 's32': 4}


def prettify(stem: str, src: str, cc: str = 'old_agbcc', opt: list = None) -> str:
    """A matching SRC with each constant-index access through a split_base alias
    (`extern T X__T[] asm("X");` ... `X__T[K]`) written as the field of X's struct at that
    offset, where that still matches; aliases left unused are dropped."""
    opt = opt or ['-O2']
    offs = structs.offsets()
    bits = {n for s in structs.bitfields().values() for fs in s.values() for _, _, _, n in fs}
    for m in reversed(list(re.finditer(r'\b(\w+)__([us](?:8|16|32))\[(\d+)\]', src))):
        blk, typ, k = m[1], m[2], int(m[3])
        field = offs.get(blk, {}).get(k * ALIAS_SIZES[typ])
        if not field or field in bits:
            continue
        cand = src[:m.start()] + f'{blk}.{field[len(blk) + 1:]}' + src[m.end():]
        if score(stem, cand, cc, opt) == 0:
            src = cand
    for m in re.finditer(r'^extern \w+ (\w+)\[\] asm\("\w+"\);\n', src, re.M):
        if not re.search(rf'\b{m[1]}\b', src[:m.start()] + src[m.end():]):
            src = src.replace(m[0], '', 1)
    if re.search(r'args->|LOCATION_CARD|Duelist\[', src):
        from gxda import idioms as idiom
        for edit in idiom.tidy(src):
            cand = edit(src)
            if cand != src and score(stem, cand, cc, opt) == 0:
                src = cand
    return src


def harvest_permuted(stems: list) -> list:
    """Mark the STEMS whose permuter output (tmp/permute/STEM/output-0-*) matches as
    matches (out.c, results.json), for --apply."""
    res_path = os.path.join(OUT, 'results.json')
    results, found = json.load(open(res_path)), []
    for s in stems:
        best = os.path.join(OUT, 'best', s + '.c')
        src = open(best).read() if os.path.exists(best) else ''
        got = permuted_source(s, src)
        if not got or got[0] != 0 or not os.path.exists(os.path.join(OUT, s, 'target.o')):
            continue
        cc, opt = file_build_text(got[1])
        if score(s, got[1], cc, opt) != 0:
            continue
        open(best, 'w').write(got[1])
        open(os.path.join(OUT, s, 'out.c'), 'w').write(prettify(s, strip_marks(got[1]), cc, opt))
        results[s] = dict(results.get(s, {}), status='match', compiler=cc, flags=opt if opt != ['-O2'] else None)
        found.append(s)
    json.dump(results, open(res_path, 'w'), indent=1, sort_keys=True)
    return found


def remote_finish(host: str, proc, stems: list, log: str) -> dict:
    """Wait for the remote run, copy its tmp/lift/<stem>/ folders back and return its
    results for STEMS (a stem it did not finish is a crash)."""
    if proc.wait():
        print(f'remote run failed ({proc.returncode}), see {log}', file=sys.stderr)
    remote_cache_back(host)
    lst = os.path.join(OUT, 'remote_dirs.txt')
    open(lst, 'w').write(''.join(s + '/\n' for s in stems))
    subprocess.run(['rsync', '-ar', f'--files-from={lst}', f'{host}:{REMOTE_DIR}/tmp/lift/', OUT + '/'])
    got = os.path.join(OUT, 'remote_results.json')
    subprocess.run(['rsync', '-a', f'{host}:{REMOTE_DIR}/tmp/lift/results.json', got])
    theirs = json.load(open(got)) if os.path.exists(got) else {}
    return {s: theirs.get(s, {'status': 'crash', 'error': f'no remote result (see {log})'}) for s in stems}


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument('--only', help='NAME,... or @FILE with one name per line')
    ap.add_argument('--remote', metavar='HOST',
                    help='run a share of the functions on HOST over ssh (copies the inputs to ~/' + REMOTE_DIR + ')')
    ap.add_argument('--remote-jobs', type=int, default=8)
    ap.add_argument('--jobs', type=int, default=4)   # at most 4: more has crashed the machine
    ap.add_argument('--cflags', default='-mthumb-interwork -O2')
    ap.add_argument('--apply', action='store_true')
    ap.add_argument('--ghidra', action='store_true',
                    help='decompile the functions still without a match with headless Ghidra and score its C')
    ap.add_argument('--draft', metavar='STEM', help='print the first-draft packet for STEM')
    ap.add_argument('--drafts', type=int, metavar='N',
                    help='write draft packets for the N smallest functions with no C to tmp/lift/drafts/')
    ap.add_argument('--diff', nargs='+', metavar=('STEM', 'C_FILE'))
    ap.add_argument('--permute', nargs='+', metavar=('STEM', 'C_FILE'),
                    help='run decomp-permuter (tools/permuter) on STEM, default 600 s')
    ap.add_argument('--seconds', type=int, default=600)
    ap.add_argument('--levers', nargs='+', metavar=('STEM', 'C_FILE'),
                    help='hill-climb gxda.levers rewrites of STEM\'s C; best written to tmp/lift/best/STEM.c')
    ap.add_argument('--sweep', nargs='+', metavar=('STEM', 'C_FILE'),
                    help='score STEM\'s C under both compilers and the agbcc flag sets')
    ap.add_argument('--loop', action='store_true',
                    help='sweep -> levers -> permuter over the near misses (tmp/lift/near.json, closest first)')
    ap.add_argument('--phases', default='idioms,sweep,levers,flags,permuter', help='--loop: phases to run, in order')
    ap.add_argument('--seeds', help='--loop: folder of STEM.c starting points (used when tmp/lift/best has none)')
    ap.add_argument('--classify', action='store_true',
                    help='sort the mismatches by kind and distance into tmp/lift/near.json')
    ap.add_argument('--max-insns', type=int, help='only functions with at most N instructions')
    ap.add_argument('--min-insns', type=int, default=0, help='only functions with at least N instructions')
    args = ap.parse_args()
    if args.diff:
        return diff(*args.diff)
    if args.draft:
        print(draft_packet(args.draft))
        return 0
    if args.drafts:
        stems = [s for s in paths.func_sources() if declined(s) and '@ stays asm' not in open(src_path(s)).read()]
        stems.sort(key=lambda s: len(re.findall(r'^\s+[a-z]', open(os.path.join(OUT, s, 'in.s')).read(), re.M)))
        os.makedirs(os.path.join(OUT, 'drafts'), exist_ok=True)
        for s in stems[:args.drafts]:
            open(os.path.join(OUT, 'drafts', s + '.md'), 'w').write(draft_packet(s))
        print(f'{min(args.drafts, len(stems))} of {len(stems)} packets in {os.path.join(OUT, "drafts")}')
        return 0
    if args.permute:
        return permute(*args.permute, seconds=args.seconds, jobs=min(args.jobs, 4))
    if args.levers or args.sweep:
        stem, *f = args.levers or args.sweep
        src = open(f[0] if f else os.path.join(OUT, stem, 'out.c')).read()
        if args.sweep:
            print(json.dumps(dict(zip(('score', 'compiler', 'flags'), sweep(stem, src)))))
            return 0
        sc, best = levers(stem, src, *file_build_text(src))
        os.makedirs(os.path.join(OUT, 'best'), exist_ok=True)
        open(os.path.join(OUT, 'best', stem + '.c'), 'w').write(best)
        print(json.dumps({'score': sc, 'file': os.path.join(OUT, 'best', stem + '.c')}))
        return 0
    if args.only and args.only.startswith('@'):
        args.only = ','.join(open(args.only[1:]).read().split())
    if args.loop:
        near = json.load(open(os.path.join(OUT, 'near.json')))
        stems = sorted(near, key=lambda s: near[s].get('lines', 99))
        if args.seeds:
            stems = sorted(p[:-2] for p in os.listdir(args.seeds) if p.endswith('.c')) + \
                [s for s in stems if not os.path.exists(os.path.join(args.seeds, s + '.c'))]
        if args.only:
            only = args.only.split(',')
            stems = [s for s in stems if s in only]
            stems += [s for s in only if s not in stems and os.path.exists(os.path.join(OUT, 'best', s + '.c'))]
        remote = None
        if args.remote:      # interleaved, as for the bulk run (the near ones first on both)
            k = args.remote_jobs + args.jobs
            far = [s for i, s in enumerate(stems) if i % k < args.remote_jobs]
            stems = [s for i, s in enumerate(stems) if i % k >= args.remote_jobs]
            remote = remote_loop_start(args.remote, far, args.remote_jobs, args.seconds, args.phases)
        # 4 at most here (more has crashed this machine); a remote run sets GXDA_LIFT_REMOTE
        cap = args.jobs if os.environ.get('GXDA_LIFT_REMOTE') else min(args.jobs, 4)
        rc = loop(stems, args.seeds, seconds=args.seconds, jobs=cap,
                  phases=tuple(args.phases.split(',')))
        if remote:
            remote_loop_finish(args.remote, *remote)
        return rc
    os.makedirs(OUT, exist_ok=True)
    build_symbol_elf()
    write_protos()
    write_consts()
    names = names_from_main()
    # the current sources (tmp/preprocessed keeps files of functions merged away since)
    stems = sorted(paths.func_sources())
    todo = []
    for s in stems:
        name = names.get(s)
        if not name:
            m = re.search(r'^([A-Za-z_]\w*):', open(pre_path(s)).read(), re.M)
            name = m[1] if m else None
        if name and (not args.only or s in args.only.split(',') or name in args.only.split(',')):
            todo.append((s, name))
    def insns(stem):
        return len(re.findall(r'^\s+[a-z]', open(pre_path(stem)).read(), re.M))
    todo.sort(key=lambda t: insns(t[0]))   # small functions first
    todo = [t for t in todo if args.min_insns <= insns(t[0]) <= (args.max_insns or 1 << 30)]
    res_path = os.path.join(OUT, 'results.json')
    results = json.load(open(res_path)) if os.path.exists(res_path) else {}
    live = set(stems)    # functions since moved to C, renamed or merged are dropped
    results = {k: v for k, v in results.items() if k in live}
    if args.apply:
        return apply([s for s, _ in todo], results)
    if args.ghidra:
        miss = [s for s, _ in todo if results.get(s, {}).get('status') != 'match'
                and os.path.exists(os.path.join(OUT, s, 'in.s')) and '@ stays asm' not in open(src_path(s)).read()]
        ghidra_batch(miss)
        with cf.ThreadPoolExecutor(args.jobs) as ex:
            for s, r in zip(miss, ex.map(ghidra_result, miss)):
                results.setdefault(s, {}).update(r)
        json.dump(results, open(res_path, 'w'), indent=1, sort_keys=True)
        got = [results[s]['ghidra'] for s in miss if isinstance(results[s].get('ghidra'), int)]
        print(f'ghidra: {len(got)} of {len(miss)} compile, {sum(x == 0 for x in got)} match, '
              f'{sum(x <= 20 for x in got)} within 20')
        return 0
    if args.classify:
        miss = [s for s, _ in todo if results.get(s, {}).get('status') == 'mismatch'
                and os.path.exists(os.path.join(OUT, s, 'log.txt'))
                and '@ stays asm' not in open(src_path(s)).read()]
        with cf.ThreadPoolExecutor(args.jobs) as ex:
            near = dict(zip(miss, ex.map(classify, miss)))
        json.dump(near, open(os.path.join(OUT, 'near.json'), 'w'), indent=1, sort_keys=True)
        counts = {}
        for c in near.values():
            k = (c['kind'], 'within 3' if c.get('lines', 99) <= 3 else 'more')
            counts[k] = counts.get(k, 0) + 1
        for k in sorted(counts):
            print(f'{counts[k]:5} {k[0]} ({k[1]})')
        return 0
    remote = None
    if args.remote:
        # interleaved over the size order, so both sides get small and large functions
        k = args.remote_jobs + args.jobs
        far = [s for i, (s, _) in enumerate(todo) if i % k < args.remote_jobs]
        todo = [t for i, t in enumerate(todo) if i % k >= args.remote_jobs]
        remote = remote_start(args.remote, far, args.remote_jobs, args.cflags)
    with cf.ThreadPoolExecutor(max(args.jobs, 1)) as ex:
        futs = {ex.submit(lift, s, n, args.cflags): s for s, n in todo}
        for i, f in enumerate(cf.as_completed(futs), 1):
            s = futs[f]
            try:
                results[s] = f.result()
            except Exception as e:  # noqa: BLE001
                results[s] = {'status': 'crash', 'error': str(e)}
            if i % 50 == 0:
                print(f'{i}/{len(todo)}', file=sys.stderr, flush=True)
    if remote:
        results.update(remote_finish(args.remote, *remote))
    json.dump(results, open(res_path, 'w'), indent=1, sort_keys=True)
    counts = {}
    for r in results.values():
        counts[r['status']] = counts.get(r['status'], 0) + 1
    print(json.dumps(counts, sort_keys=True))
    return 0


if __name__ == '__main__':
    sys.exit(main())
