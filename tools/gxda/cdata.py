"""Emit exact-byte game data as portable C arrays instead of assembly.

The `.S` data generators place labels and bytes in a precise order while
relying on assembler directives for strings and alignment.  This module
collects the same byte stream in Python and renders one `const u8 name[]`
array per distinct label offset.  old_agbcc emits bytes for `const u8`
arrays in declaration order without adding alignment or padding, so the
resulting `.rom` bytes and label addresses match the assembly.

A label that shares its address with an earlier label (an empty label in
assembly) is emitted as a top-level `asm(".globl alias\\n.set alias, name")`
symbol alias; no bytes are duplicated.
"""

import re

from gxda import rom, textcodec

_IDENT = re.compile(r'^[A-Za-z_]\w*$')


def gas_bytes(text: str) -> bytes:
    """Decode a GAS/C `.asciz` string body (the text between quotes) to bytes."""
    out = bytearray()
    i = 0
    while i < len(text):
        c = text[i]
        if c != '\\':
            out.extend(c.encode('shift_jis'))
            i += 1
            continue
        i += 1
        if i >= len(text):
            out.append(ord('\\'))
            break
        e = text[i]
        i += 1
        if e in '01234567':
            digits = e
            for _ in range(2):
                if i < len(text) and text[i] in '01234567':
                    digits += text[i]
                    i += 1
            out.append(int(digits, 8) & 0xFF)
        elif e == 'x':
            digits = ''
            for _ in range(2):
                if i < len(text) and text[i] in '0123456789abcdefABCDEF':
                    digits += text[i]
                    i += 1
            if digits:
                out.append(int(digits, 16) & 0xFF)
            else:
                out.append(ord('x'))
        else:
            out.append({
                'n': 0x0A, 'r': 0x0D, 't': 0x09, 'b': 0x08,
                'f': 0x0C, 'v': 0x0B, 'a': 0x07,
                '\\': 0x5C, '"': 0x22, "'": 0x27,
            }.get(e, ord(e)))
    return bytes(out)


class CData:
    """Ordered byte stream with labels; renders `const u8` C data arrays."""

    def __init__(self):
        self._buf = bytearray()
        self._labels = []
        self._expr = {}
        self._externs = set()
        self._align = 1

    def _check(self, name: str) -> str:
        if not _IDENT.match(name):
            raise ValueError(f'bad C data label {name!r}')
        return name

    def label(self, name: str) -> 'CData':
        self._labels.append((len(self._buf), self._check(name)))
        return self

    def comment(self, text: str) -> 'CData':
        """Accepted for compatibility with asmout.Writer; dropped in C output."""
        return self

    def bytes(self, values) -> 'CData':
        self._buf.extend(values)
        return self

    def space(self, count: int) -> 'CData':
        assert count >= 0
        self._buf.extend(b'\0' * count)
        return self

    def balign(self, n: int) -> 'CData':
        assert n > 0
        self._align = max(self._align, n)
        self._buf.extend(b'\0' * ((-len(self._buf)) % n))
        return self

    def asciz_bytes(self, data: bytes) -> 'CData':
        self._buf.extend(data)
        self._buf.append(0)
        return self

    def asciz_text(self, text: str) -> 'CData':
        """Append a mixed string encoded to Shift-JIS plus its NUL terminator."""
        return self.asciz_bytes(textcodec.encode(text, terminator=False))

    def glyphs(self, text: str) -> 'CData':
        """Append a JP game-glyph string, its NUL and the padding to 2 bytes."""
        return self.asciz_bytes(textcodec.encode_glyphs(text)).balign(2)

    def text(self, text: str, region: str) -> 'CData':
        """Append a string in the region's encoding, padded to 2 bytes."""
        return self.glyphs(text) if region == 'jp' else self.asciz_text(text).balign(2)

    def asciz_raw(self, raw: str) -> 'CData':
        """Append a GAS `.asciz` string body (already escaped) plus its NUL."""
        return self.asciz_bytes(gas_bytes(raw))

    def words(self, values) -> 'CData':
        return self.words32(values)

    def hwords(self, values) -> 'CData':
        return self.hwords16(values)

    def words32(self, values) -> 'CData':
        for v in values:
            self._buf.extend((int(v) & 0xFFFFFFFF).to_bytes(4, 'little'))
        return self

    def hwords16(self, values) -> 'CData':
        for v in values:
            self._buf.extend((int(v) & 0xFFFF).to_bytes(2, 'little'))
        return self

    def ascii_raw(self, raw: str) -> 'CData':
        self._buf.extend(gas_bytes(raw))
        return self

    def expr_words(self, exprs, externs=()) -> 'CData':
        start = len(self._buf)
        assert start not in self._expr
        self._expr[start] = list(exprs)
        self._buf.extend(b'\0' * (4 * len(exprs)))
        self._externs.update(externs)
        self._align = max(self._align, 4)
        return self

    def add_externs(self, names) -> 'CData':
        self._externs.update(names)
        return self

    def append(self, other: 'CData') -> 'CData':
        base = len(self._buf)
        self._buf.extend(other._buf)
        self._labels.extend((base + off, name) for off, name in other._labels)
        for off, exprs in other._expr.items():
            self._expr[base + off] = list(exprs)
        self._externs.update(other._externs)
        self._align = max(self._align, other._align)
        return self

    def label_names(self) -> list[str]:
        return [name for _, name in self._labels]

    def label_offset(self, name: str) -> int:
        for off, label in self._labels:
            if label == name:
                return off
        raise KeyError(name)

    def has_data(self) -> bool:
        return bool(self._buf or self._labels)

    def byte_count(self) -> int:
        return len(self._buf)

    def render(self, tool: str, include_header: bool = True,
               anon_name: str = 'cdata_prefix') -> str:
        lines = [f'/* Generated by tools/{tool} -- do not edit manually */']
        if include_header:
            lines += ['#include "global.h"']
            if self._align > 1:
                lines.append(f'asm(".balign {self._align}");')
            lines.append('')
        defined = {name for _, name in self._labels}
        externs = sorted(self._externs - defined)
        if externs:
            lines += [f'extern u8 {name}[];' for name in externs]
            lines.append('')
        offsets = sorted({off for off, _ in self._labels})
        by_offset = {}
        for off, name in self._labels:
            if name in by_offset.values():
                raise ValueError(f'duplicate label {name}')
            by_offset.setdefault(off, []).append(name)
        # Expressions may reference labels defined later in the same file
        # (e.g. a pointer table before the data it points at): forward-declare
        # them with the matching element type (u32 for expression chunks,
        # u8 for byte ranges).
        label_off = {name: off for off, name in self._labels}
        referenced = set()
        for exprs in self._expr.values():
            for e in exprs:
                referenced.update(re.findall(r'[A-Za-z_]\w*', e))
        local_fwds = [(name, 'u32' if label_off[name] in self._expr else 'u8')
                      for name in sorted(referenced & defined)]
        for name, typ in local_fwds:
            lines.append(f'extern const {typ} {name}[];')
        if local_fwds:
            lines.append('')
        used_expr = set()

        def emit_range(start: int, end: int, base: str, static_base: bool) -> None:
            nonlocal lines
            expr_offs = sorted(k for k in self._expr if start <= k < end)
            cur = start
            part = 0

            def name_for(first: bool) -> str:
                if first:
                    return base
                return f'{base}_part{part}'

            for off in expr_offs:
                assert off >= cur, f'overlapping expression chunk at {off}'
                exprs = self._expr[off]
                size = 4 * len(exprs)
                if off % 4:
                    raise ValueError(f'expression chunk {base} at {off} is not 4-byte aligned')
                if off + size > end:
                    raise ValueError(f'expression chunk {base} exceeds its data')
                if off > cur:
                    name = name_for(part == 0)
                    qual = '' if (part == 0 and not static_base) else 'static '
                    lines.append(f'{qual}const u8 {self._check(name)}[] = {{')
                    lines += _format_bytes(bytes(self._buf[cur:off]))
                    lines.append('};')
                    lines.append('')
                    part += 1
                name = name_for(part == 0)
                qual = '' if (part == 0 and not static_base) else 'static '
                lines.append(f'{qual}const u32 {self._check(name)}[] = {{')
                lines += [f'    {e},' for e in exprs]
                lines.append('};')
                lines.append('')
                part += 1
                cur = off + size
                used_expr.add(off)
            if cur < end:
                name = name_for(part == 0)
                qual = '' if (part == 0 and not static_base) else 'static '
                lines.append(f'{qual}const u8 {self._check(name)}[] = {{')
                lines += _format_bytes(bytes(self._buf[cur:end]))
                lines.append('};')
                lines.append('')

        if not offsets:
            if self._buf:
                emit_range(0, len(self._buf), anon_name, True)
        else:
            if offsets[0] > 0:
                emit_range(0, offsets[0], anon_name, True)
            aliases = []
            empty_aliases = []
            last_canonical = None
            last_off = 0
            for idx, off in enumerate(offsets):
                end = offsets[idx + 1] if idx + 1 < len(offsets) else len(self._buf)
                names = by_offset[off]
                canonical = names[0]
                aliases += [(a, canonical) for a in names[1:]]
                if end == off:
                    if off == len(self._buf):
                        if last_canonical is not None:
                            base, delta = last_canonical, off - last_off
                        elif off > 0:
                            base, delta = anon_name, off
                        else:
                            raise ValueError(f'empty data for label {canonical}')
                        empty_aliases.append((canonical, base, delta))
                    else:
                        raise ValueError(f'empty data for label {canonical}')
                    continue
                emit_range(off, end, canonical, False)
                last_canonical, last_off = canonical, off
            for alias, canonical in aliases:
                lines.append(f'asm(".globl {alias}\\n.set {alias}, {canonical}");')
            for alias, base, delta in empty_aliases:
                target = base + (f' + {delta}' if delta else '')
                lines.append(f'asm(".globl {alias}\\n.set {alias}, {target}");')
            if aliases or empty_aliases:
                lines.append('')
        missing = set(self._expr) - used_expr
        if missing:
            raise ValueError(f'expression chunks outside rendered ranges: {sorted(missing)}')
        if not include_header and len(lines) == 1:
            return ''
        return '\n'.join(lines) + '\n'


def sized_types(tag: str) -> list:
    """The enum in 8, 16 and 32 bits, for the fields, parameters and results that the original
    computes in these widths."""
    return [f'typedef enum {tag} {tag}{bits} __attribute__((mode({mode})));'
            for bits, mode in ((8, 'QI'), (16, 'HI'), (32, 'SI'))]


def upper_names(names) -> list[str]:
    """`#define UPPER_QuickPlay QUICK_PLAY` for each name QUICK_PLAY of an enum's constants: what the
    macros of src/include/upper.h spell it with, as the preprocessor cannot change case."""
    return [f'#define UPPER_{"".join(w.capitalize() for w in n.split("_"))} {n}' for n in names]


def _format_bytes(data: bytes) -> list:
    out = []
    for i in range(0, len(data), 16):
        out.append('    ' + ', '.join(f'0x{b:02X}' for b in data[i:i + 16]) + ',')
    return out


def region_branches(source) -> str:
    """C text of source(region) for every region: one plain body where all regions agree,
    else a REGION_<R> branch for each region that differs from US.
    A JP base ROM extracts JP text into the shared files, so only JP is built then."""
    if rom.base_region() == 'jp':
        return source('jp')
    base = source('us')
    out, word = '', '#if'
    for region in ('jp', 'eu'):
        text = source(region)
        if text != base:
            out += f'{word} REGION_{region.upper()}\n{text}'
            word = '#elif'
    return f'{out}#else\n{base}#endif\n' if out else base


def render_regions(build, tool: str, **render_args) -> str:
    """region_branches of build(region) -> CData."""
    return region_branches(lambda region: build(region).render(tool, **render_args))


def region_entry(entry: dict, region: str) -> dict:
    """The entry as `region` sees it: its `jp` text or `<form>_<region>` keys replace the base forms
    (an entry with only region forms is empty elsewhere)."""
    own = {k.removesuffix(f'_{region}'): v for k, v in entry.items() if k == region or k.endswith(f'_{region}')}
    if not own:
        return {k: v for k, v in entry.items() if k != 'jp' and not k.endswith(('_jp', '_eu'))}
    return {**({'label': entry['label']} if 'label' in entry else {}), **own}


def emit_entry(cd: CData, entry: dict, region: str = 'us') -> None:
    """Emit one ordered data entry from a JSON source (shared schema): an optional `label` for the
    data and one form of it, `en`/`jp` (a translated text) or `text` (one that is the same in every
    language), `u8`/`u16`/`u32` (numbers), `pointers` (labels), ..."""
    entry = region_entry(entry, region)
    keys = set(entry) - {'comment', 'label'}
    if 'include' in keys or 'c_snippet' in keys:
        raise ValueError(f'entry not handled by CData.emit_entry: {entry!r}')
    if 'label' in entry:
        cd.label(entry['label'])
    if not keys:
        return
    if len(keys) != 1:
        raise ValueError(f'entry must have exactly one form: {entry!r}')
    key = next(iter(keys))
    value = entry[key]
    if key in ('en', 'jp', 'text'):
        for text in [value] if isinstance(value, str) else value:
            cd.text(text, 'jp' if key == 'jp' else 'us')
    elif key == 'ascii':
        cd.ascii_raw(value)
    elif key == 'sjis_codes':
        for ch in value:
            raw = ch.encode('shift_jis')
            assert len(raw) == 2, ch
            cd.bytes([raw[1], raw[0]])
    elif key == 'rgb':
        cd.hwords16([(r & 31) | ((g & 31) << 5) | ((b & 31) << 10) for r, g, b in value])
    elif key == 'obj_frame':
        cd.words32([value])
    elif key == 'obj_piece':
        tile, x, y, shape, size = value
        cd.bytes([tile, (y << 4) | x]).hwords16([(shape << 14) | (size << 6)])
    elif key == 'u8':
        cd.bytes(value)
    elif key == 'u16':
        cd.hwords16(value)
    elif key == 'u32':
        cd.words32(value)
    elif key == 'pointers':
        exprs = []
        externs = set()
        for token in value:
            if token == 'NULL':
                exprs.append('0')
            elif token[0].isdigit() or token.startswith('-'):
                exprs.append(token)
            else:
                import re
                m = re.fullmatch(r'([A-Za-z_]\w*)(?:\s*([+-])\s*(\S+))?', token)
                assert m, token
                externs.add(m.group(1))
                op = f' {m.group(2)} {m.group(3)}' if m.group(2) else ''
                exprs.append(f'(u32){m.group(1)}{op}')
        cd.expr_words(exprs, externs)
    elif key == 'space':
        cd.space(value)
    elif key == 'fill':
        count, size, fill_value = value
        assert size == 1
        cd.bytes([fill_value & 0xFF] * count)
    elif key == 'balign':
        cd.balign(value)
    else:
        raise ValueError(f'unknown entry form {key!r}')
