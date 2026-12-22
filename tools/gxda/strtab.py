"""String pointer tables: read them from the ROM, emit strings + tables.

A table is a run of u32 bus pointers to null-terminated strings.  The
generators emit each string once under a label (`.asciz` padded to 2
bytes, as the preprocessor does for hand-written pools) and the table as
`.word <label>`."""

import struct

from gxda import paths, rom, textcodec


def read_string(bus: int, raw: bool = False, glyphs: bool = False) -> str:
    off = paths.off(bus)
    if raw:
        data = rom.read_region(rom.current_region(), off, 0x400)
    else:
        data = rom.read(off, 0x400)
    raw_s = data[:data.index(b'\0')]
    return textcodec.decode_glyphs(raw_s) if glyphs else textcodec.decode(raw_s)


def read_table(offset: int, count: int) -> list[str]:
    ptrs = struct.unpack(f'<{count}I', rom.read(offset, 4 * count))
    return [read_string(p, raw=True) for p in ptrs]


def join_lines(text) -> str:
    """JSON text may be a list of lines; the game's line break is "#n"."""
    return text if isinstance(text, str) else '#n'.join(text)


def split_lines(text: str):
    """Inverse of join_lines for exporters: a list when there are breaks."""
    return text.split('#n') if '#n' in text else text


def emit_strings(w, prefix: str, strings: list, region: str = None) -> list[str]:
    """Emit labeled `.asciz` strings (str or list of lines); returns the labels."""
    labels = []
    region = region or rom.current_region()
    for i, s in enumerate(map(join_lines, strings)):
        labels.append(f'{prefix}_{i}')
        w.label(labels[-1])
        if hasattr(w, 'text'):
            w.text(s, region)
        else:
            w.raw(f'    .asciz "{textcodec.gas_asciz(s)}"')
            w.raw("    .balign 2")
    return labels
