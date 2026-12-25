"""Field offsets of the RAM block structs (src/include/structs/*.h), read back from the
DWARF modern gcc writes for them, so the C layout rules (padding, bitfield units) are
the compiler's own.

struct_offsets/<Struct>.inc gives the assembly one `.equ <Struct>_<field>, 0xOFF` per field
offset (the first member at that offset; a bitfield by its storage unit), so a literal
offset into a block can be written as a field name (tools/name_literals.py --fields).
Each struct has its own file, rewritten only when it changes: the Makefile's object wrapper
includes the ones a source names, so a header edit reassembles only that struct's users.
struct_offsets.inc includes them all (const_symbols.S, lift.py).
"""

import functools
import os
import re
import subprocess
import tempfile

from gxda import paths

RAM_H = os.path.join(paths.INCLUDE_DIR, 'ram.h')
INC_PATH = paths.generated('struct_offsets.inc')
INC_DIR = paths.generated('struct_offsets')


def int_bitfields(text: str) -> str:
    """Preprocessed C with each enum-typed bitfield declared with the integer type of the bitfields
    beside it. old_agbcc packs an enum bitfield right behind the field before it; the modern gcc
    moves one of a packed enum to the next byte where it would cross one."""
    def struct(m):
        lines, last = m[0].split('\n'), None
        plain = [re.match(r'\s*(?:const )?(u8|u16|u32|s8|s16|s32)\s+\w+\s*:', x) for x in lines]
        for n, line in enumerate(lines):
            last = plain[n][1] if plain[n] else last
            f = re.match(r'(\s*)enum \w+(\s+\w+\s*:\s*(\d+).*)', line)
            if f:
                after = next((x[1] for x in plain[n:] if x), None)
                if not (last or after):
                    raise SystemExit(f'enum bitfield with no integer bitfield beside it: {line.strip()}')
                beside = last or after
                fits = int(beside[1:]) >= int(f[3])
                lines[n] = f'{f[1]}{beside if fits else "u16"}{f[2]}'
        return '\n'.join(lines)
    return re.sub(r'^struct \w+\s*\{.*?^\}', struct, text, flags=re.M | re.S)


def compile_dwarf(src: str, obj: str) -> None:
    """Compile a C file that includes ram.h with debug info, its structs laid out as old_agbcc does."""
    text = subprocess.run(['arm-none-eabi-gcc', '-E', '-P', *paths.c_include_args(), src],
                          capture_output=True, text=True, check=True).stdout
    # a plain enum is an int in old_agbcc, this gcc would make it small
    subprocess.run(['arm-none-eabi-gcc', '-g', '-gdwarf-4', '-c', '-mthumb', '-fno-short-enums', '-w', '-x', 'c',
                    '-o', obj, '-'], input=int_bitfields(text), text=True, check=True)


@functools.lru_cache(maxsize=None)
def layout() -> dict:
    """{struct: {'size': n, 'fields': [(offset, member), ...] in declaration order}}."""
    with tempfile.TemporaryDirectory() as d:
        src, obj = os.path.join(d, 'types.c'), os.path.join(d, 'types.o')
        # every struct the headers define (gcc writes DWARF only for the types something uses)
        decl = re.findall(r'^struct (\w+)\s*$', ''.join(
            open(os.path.join(paths.INCLUDE_DIR, h)).read()
            for h in re.findall(r'#include "([^"]+)"', open(RAM_H).read())), re.M)
        open(src, 'w').write('#include "global.h"\n#include "ram.h"\n'
                             + ''.join(f'struct {s} *use_{s};\n' for s in decl))
        compile_dwarf(src, obj)
        dump = subprocess.run(['arm-none-eabi-readelf', '--debug-dump=info', obj],
                              capture_output=True, text=True, check=True).stdout
    out, cur, mem, kind = {}, None, None, None
    for line in dump.splitlines():
        m = re.match(r'\s*<(\d+)><\w+>: Abbrev Number: \d+ \((\w+)\)', line)
        if m:
            depth, tag = int(m[1]), m[2]
            if tag == 'DW_TAG_structure_type' and depth == 1:
                cur, kind = {'size': 0, 'fields': []}, 's'
            elif tag == 'DW_TAG_member' and depth == 2 and kind in ('s', 'm'):
                mem, kind = {}, 'm'
                cur['fields'].append(mem)
            else:
                kind = None if depth <= 2 else kind
            continue
        m = re.match(r'\s*<\w+>\s+(DW_AT_\w+)\s*:\s*(?:\([^)]*\):\s*)?(.*)$', line)
        if not m or kind is None:
            continue
        at, v = m[1], m[2].strip()
        if kind == 's' and at == 'DW_AT_name':
            out[v] = cur
        elif kind == 's' and at == 'DW_AT_byte_size':
            cur['size'] = int(v)
        elif kind == 'm' and at == 'DW_AT_name':
            mem['name'] = v
        elif kind == 'm' and at == 'DW_AT_data_member_location':
            mem['off'] = int(v)
        elif kind == 'm' and at in ('DW_AT_byte_size', 'DW_AT_bit_size', 'DW_AT_bit_offset'):
            mem[at[6:]] = int(v)
    return {s: {'size': d['size'], 'fields': [(f['off'], f['name']) for f in d['fields'] if 'off' in f],
                'bits': [(f['off'], f['byte_size'], f['byte_size'] * 8 - f['bit_offset'] - f['bit_size'],
                          f['bit_size'], f['name']) for f in d['fields'] if 'off' in f and 'bit_size' in f]}
            for s, d in out.items()}


def offsets() -> dict:
    """{struct: {offset: '<Struct>_<member>'}} (the first member at each offset; a bitfield that starts
    a later byte of its unit names that byte)."""
    out = {}
    for s, d in layout().items():
        names = {}
        for off, name in d['fields']:
            names.setdefault(off, f'{s}_{name}')
        for off, _, lsb, _, name in d['bits']:
            if lsb % 8 == 0:
                names.setdefault(off + lsb // 8, f'{s}_{name}')
        out[s] = names
    return out


def bitfields() -> dict:
    """{struct: {unit offset: [(unit bytes, shift, mask, '<Struct>_<member>'), ...]}} for the
    bitfields (shift and mask within the storage unit the compiler loads)."""
    out = {}
    for s, d in layout().items():
        for off, size, lsb, width, name in d['bits']:
            out.setdefault(s, {}).setdefault(off, []).append((size, lsb, ((1 << width) - 1) << lsb, f'{s}_{name}'))
    return out


def inc_texts() -> dict:
    """{struct: its struct_offsets/<Struct>.inc text}: field offsets, the struct's size, and _SHIFT / _MASK of the
    bitfields within their storage unit (a field that crosses a word has no single mask)."""
    bits, out = bitfields(), {}
    for s, names in sorted(offsets().items()):
        lines = [f'@ generated by tools/gxda/structs.py from src/include/structs: struct {s}']
        lines += [f'.equ {n}, 0x{off:X}' for off, n in sorted(names.items())]
        lines.append(f'.equ {s}_SIZE, 0x{layout()[s]["size"]:X}')
        for off, fs in sorted(bits.get(s, {}).items()):
            for _, lsb, mask, n in fs:
                if mask >> 32:
                    continue
                lines += [f'.equ {n}_SHIFT, {lsb}', f'.equ {n}_MASK, 0x{mask:X}']
        out[s] = '\n'.join(lines) + '\n'
    return out


def _put(path: str, text: str) -> None:
    if not os.path.exists(path) or open(path).read() != text:
        open(path, 'w').write(text)


def write(path: str = INC_PATH) -> None:
    """struct_offsets/<Struct>.inc per struct (only the changed ones rewritten, stale ones
    removed) and struct_offsets.inc including them all."""
    # old_agbcc rounds every struct's size up to a multiple of 4 (the old ARM ABI's 32-bit
    # structure size boundary); modern gcc, whose DWARF these offsets come from, does not. A
    # struct of another size would lay out differently in the game's C: pad it explicitly.
    odd = {n: v['size'] for n, v in layout().items() if v['size'] % 4}
    if odd:
        raise SystemExit('struct size not a multiple of 4 (agbcc would pad it): '
                         + ', '.join(f'{n} {sz:#x}' for n, sz in sorted(odd.items())))
    os.makedirs(INC_DIR, exist_ok=True)
    texts = inc_texts()
    for s, text in texts.items():
        _put(os.path.join(INC_DIR, s + '.inc'), text)
    for f in os.listdir(INC_DIR):
        if f.endswith('.inc') and f[:-4] not in texts:
            os.remove(os.path.join(INC_DIR, f))
    _put(path, '@ generated by tools/gxda/structs.py: every struct_offsets/<Struct>.inc\n'
         + ''.join(f'.include "struct_offsets/{s}.inc"\n' for s in texts))


if __name__ == '__main__':
    write()
