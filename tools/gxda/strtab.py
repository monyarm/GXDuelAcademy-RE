"""String pointer tables: read them from the ROM, emit strings + tables.

A table is a run of u32 bus pointers to null-terminated strings.  The
generators emit each string once under a label (`.asciz` padded to 2
bytes, as the preprocessor does for hand-written pools) and the table as
`.word <label>`."""

import struct

from gxda import paths, rom, textcodec


def read_string(bus: int) -> str:
    off = paths.off(bus)
    data = rom.read(off, 0x400)
    return textcodec.decode(data[:data.index(b'\0')])


def read_table(offset: int, count: int) -> list[str]:
    ptrs = struct.unpack(f'<{count}I', rom.read(offset, 4 * count))
    return [read_string(p) for p in ptrs]


def join_lines(text) -> str:
    """JSON text may be a list of lines; the game's line break is "#n"."""
    return text if isinstance(text, str) else '#n'.join(text)


def split_lines(text: str):
    """Inverse of join_lines for exporters: a list when there are breaks."""
    return text.split('#n') if '#n' in text else text


def emit_strings(w, prefix: str, strings: list) -> list[str]:
    """Emit labeled `.asciz` strings (str or list of lines); returns the labels."""
    labels = []
    for i, s in enumerate(map(join_lines, strings)):
        labels.append(f'{prefix}_{i}')
        w.label(labels[-1])
        if hasattr(w, 'asciz_text'):
            w.asciz_text(s)
            w.balign(2)
        else:
            w.raw(f'    .asciz "{textcodec.gas_asciz(s)}"')
            w.raw("    .balign 2")
    return labels
