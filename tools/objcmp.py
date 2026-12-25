#!/usr/bin/env python3
"""Compare the generated code of a C file with its version at a git revision.

Compiles FILE (and the same path at --rev, default HEAD) with its declared
compiler, flags and region defines, assembles the output through the same
pipeline as the Makefile and compares the disassembly (including relocations).
Prints "same FILE" or "DIFFERENT FILE" (exits 0 or 1); --diff shows a unified
diff of the disassembly.

Usage: python3 tools/objcmp.py FILE.c [--rev REV] [--old-path PATH]
                          [--region us|eu|jp] [--diff]
"""

import argparse
import difflib
import os
import re
import subprocess
import sys
import tarfile
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths  # noqa: E402


def file_settings(path):
    with open(path) as f:
        lines = f.read().splitlines()
    cc = 'old_agbcc'
    flags = '-mthumb-interwork -O2'
    if lines:
        m = re.match(r'^// compiler: (agbcc|agbcc_arm)$', lines[0].strip())
        if m:
            cc = m.group(1)
    for line in lines[:2]:
        m = re.match(r'^// flags: (.+)$', line.strip())
        if m:
            flags = m.group(1)
            break
    return cc, flags


def compile_c(path, region, sandbox, cc, flags, label, stem):
    gen_inc = os.path.join(paths.GENERATED_DIR, 'include')
    inc_dir = os.path.join(paths.ROOT, 'src', 'include')
    if label == 'old':
        inc_dir = os.path.join(sandbox, 'src', 'include')
    defines = [f'-DREGION_EU={int(region == "eu")}',
               f'-DREGION_JP={int(region == "jp")}']
    pre = subprocess.run(
        ['arm-none-eabi-gcc', '-E', '-P', '-x', 'c', *defines,
         '-I', inc_dir, '-I', gen_inc, path],
        capture_output=True, text=True)
    if pre.returncode != 0:
        raise RuntimeError(f'preprocessor failed for {label}:\n{pre.stderr}')
    exe = os.path.join(paths.ROOT, 'tools', 'agbcc', 'bin', cc)
    comp = subprocess.run([exe, *flags.split(), '-o', '-'],
                          input=pre.stdout, capture_output=True, text=True)
    if comp.returncode != 0:
        raise RuntimeError(f'agbcc failed for {label}:\n{comp.stderr}')
    with open(path) as f:
        rodata_separate = any(
            line.strip() == '// rodata: separate'
            for line in f.read().splitlines()[:3])
    asm = []
    for line in comp.stdout.splitlines():
        if line.startswith('.gcc2_compiled.'):
            continue
        if line.strip() == '.section .rodata':
            if not rodata_separate:
                continue
        if line.strip() == '.text':
            if not rodata_separate:
                continue
            line = '.section .rom'
        line = re.sub(r'\.L([0-9A-Za-z_]+)',
                      rf'.L_c_{stem}_\1', line)
        asm.append(line)
    if cc == 'agbcc_arm':
        asm.insert(0, '.arm')
    asm_path = os.path.join(sandbox, f'{label}.s')
    obj_path = os.path.join(sandbox, f'{label}.o')
    with open(asm_path, 'w') as f:
        f.write('\n'.join(asm) + '\n')
    res = subprocess.run(['arm-none-eabi-as', '-mcpu=arm7tdmi',
                          '-mthumb-interwork', '-o', obj_path, asm_path],
                         capture_output=True, text=True)
    if res.returncode != 0:
        raise RuntimeError(f'assembler failed for {label}:\n{res.stderr}')
    dump = subprocess.run(['arm-none-eabi-objdump', '-dr', obj_path],
                          capture_output=True, text=True, check=True).stdout
    return [line for line in dump.splitlines()
            if 'file format' not in line
            and not line.startswith('Disassembly of section')]


def old_headers(rev, sandbox):
    data = subprocess.run(['git', 'archive', rev, 'src/include'],
                          cwd=paths.ROOT, capture_output=True, check=True).stdout
    import io
    with tarfile.open(fileobj=io.BytesIO(data)) as tar:
        tar.extractall(sandbox)


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument('file')
    ap.add_argument('--rev', default='HEAD')
    ap.add_argument('--old-path',
                    help='path of the file in --rev (default: FILE)')
    ap.add_argument('--region', choices=('us', 'eu', 'jp'), default='us')
    ap.add_argument('--diff', action='store_true')
    args = ap.parse_args()

    path = args.file if os.path.isabs(args.file) else os.path.join(paths.ROOT, args.file)
    if not os.path.exists(path):
        ap.error(f'no such file: {args.file}')
    old_path = args.old_path or os.path.relpath(path, paths.ROOT)
    try:
        old_text = subprocess.run(
            ['git', 'show', f'{args.rev}:{old_path}'], cwd=paths.ROOT,
            capture_output=True, text=True, check=True).stdout
    except subprocess.CalledProcessError:
        print(f'error: {args.rev}:{old_path} not found', file=sys.stderr)
        return 2
    cc, flags = file_settings(path)
    rel = os.path.relpath(os.path.abspath(path), paths.C_DIR)
    stem = re.sub(r'[^0-9A-Za-z_]', '_', rel[:-2])
    with tempfile.TemporaryDirectory(dir=os.path.join(paths.ROOT, 'tmp'),
                                     prefix='objcmp.') as sandbox:
        old_c = os.path.join(sandbox, 'old.c')
        with open(old_c, 'w') as f:
            f.write(old_text)
        old_headers(args.rev, sandbox)
        try:
            old_dis = compile_c(old_c, args.region, sandbox, cc, flags,
                                'old', stem)
            new_dis = compile_c(path, args.region, sandbox, cc, flags,
                                'new', stem)
        except RuntimeError as e:
            print(e, file=sys.stderr)
            return 2
    if old_dis == new_dis:
        print(f'same {args.file}')
        return 0
    print(f'DIFFERENT {args.file}')
    if args.diff:
        diff = difflib.unified_diff(old_dis, new_dis, 'old', 'new', lineterm='')
        for line in diff:
            print(line)
    return 1


if __name__ == '__main__':
    sys.exit(main())
