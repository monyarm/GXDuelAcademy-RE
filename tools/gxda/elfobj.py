"""Emit a relocatable ELF object with one `.rom` data section, global data
symbols and absolute-32 relocations (R_ARM_ABS32).

Generators for large binary regions (sound banks, location backgrounds) use
this so their output is a linkable object with the original labels without
writing assembly.  Relocation addends are stored in the section bytes per
the ARM REL relocation convention.
"""

import os
import struct


def write(path: str, data: bytes, symbols=(), relocs=()):
    """Write `data` as .rom with `symbols` [(name, offset)] and `relocs`
    [(offset, name, addend)].  Referenced names not in `symbols` become
    undefined global symbols."""
    os.makedirs(os.path.dirname(path), exist_ok=True)
    data = bytearray(data)
    defined = {}
    sym_order = []
    for name, off in symbols:
        if name in defined:
            raise ValueError(f'duplicate symbol {name}')
        defined[name] = off
        sym_order.append(name)
    rels = []
    for off, name, addend in relocs:
        if off < 0 or off + 4 > len(data) or off % 4:
            raise ValueError(f'bad relocation offset {off:#x} in {path}')
        struct.pack_into('<I', data, off, addend & 0xFFFFFFFF)
        rels.append((off, name))
    for _, name in rels:
        if name not in defined and name not in sym_order:
            sym_order.append(name)

    strtab = bytearray(b'\0')
    nameoff = {}

    def str_at(name: str) -> int:
        if name not in nameoff:
            nameoff[name] = len(strtab)
            strtab.extend(name.encode() + b'\0')
        return nameoff[name]

    symtab = bytearray(b'\0' * 16)
    sym_index = {}
    for name in sym_order:
        sym_index[name] = len(symtab) // 16
        symtab.extend(struct.pack('<IIIBBH', str_at(name), defined.get(name, 0), 0,
                                  0x10, 0, 1 if name in defined else 0))

    shstrtab = bytearray(b'\0')
    shname = {}

    def sh_at(name: str) -> int:
        if name not in shname:
            shname[name] = len(shstrtab)
            shstrtab.extend(name.encode() + b'\0')
        return shname[name]

    has_rel = bool(rels)
    sec_names = ['.rom', '.symtab', '.strtab', '.shstrtab'] + (['.rel.rom'] if has_rel else [])
    for n in sec_names:
        sh_at(n)

    reltab = bytearray()
    if has_rel:
        for off, name in rels:
            reltab.extend(struct.pack('<II', off, (sym_index[name] << 8) | 2))  # R_ARM_ABS32

    out = bytearray(b'\0' * 52)
    sections = []

    def addsec(name, stype, flags, contents, link=0, info=0, align=1, entsize=0):
        nonlocal out
        align = max(align, 1)
        pad = (-len(out)) % align
        out.extend(b'\0' * pad)
        off = len(out)
        out.extend(contents)
        sections.append((shname[name], stype, flags, off, len(contents), link, info, align, entsize))

    # section indices: 1 .rom, 2 .symtab, 3 .strtab, 4 .shstrtab, 5 .rel.rom
    addsec('.rom', 1, 0x2, data, align=1)
    addsec('.symtab', 2, 0, symtab, link=3, info=1, align=4, entsize=16)
    addsec('.strtab', 3, 0, strtab, align=1)
    addsec('.shstrtab', 3, 0, shstrtab, align=1)
    if has_rel:
        addsec('.rel.rom', 9, 0, reltab, link=2, info=1, align=4, entsize=8)

    shoff = len(out)
    out.extend(b'\0' * 40)
    for name_off, stype, flags, off, size, link, info, align, entsize in sections:
        out.extend(struct.pack('<IIIIIIIIII', name_off, stype, flags, 0, off, size,
                               link, info, align, entsize))
    shnum = 1 + len(sections)
    shstrndx = 4
    hdr = struct.pack('<16sHHIIIIIHHHHHH',
                      b'\x7fELF\x01\x01\x01' + b'\0' * 9, 1, 40, 1, 0, 0, shoff,
                      0x05000000, 52, 0, 0, 40, shnum, shstrndx)
    out[:52] = hdr
    with open(path, 'wb') as f:
        f.write(out)
