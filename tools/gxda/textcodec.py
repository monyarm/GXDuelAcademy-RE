"""Shift-JIS text codec with raw `\\xNN` escape tokens, plus GAS escaping.

The repo's JSON strings are "mixed": literal Unicode text (encoded to
Shift-JIS on output) interleaved with literal `\\xNN` escape tokens that
represent raw ROM bytes verbatim -- control codes the game's text engine
interprets (@5/@7 color, %s/%d formatting) and SJIS user-defined glyphs
(lead bytes 0xF0-0xF2).

This is the single implementation of logic previously duplicated in
preprocessor.py (with a silent errors='replace'!), format_shop.py and
format_cards.py.
"""

import json
import re

from gxda import paths

ESCAPE_TOKEN = re.compile(r'\\x([0-9a-fA-F]{2})')
TOKEN_SYNTAX = re.compile(r'\{\{([a-z0-9_]+)\}\}')
USER_LEAD = (0xF0, 0xF1, 0xF2)

# Matches an escape token followed by another hex digit; GAS would swallow
# the digit into the escape ("\xae" + "Draw" parses as \xaed), so such
# tokens must be re-emitted as 3-digit octal.
_AMBIGUOUS_ESCAPE = re.compile(r'\\x([0-9a-fA-F]{2})(?=[0-9a-fA-F])')


class EncodeError(ValueError):
    pass


_GLYPHS = None      # name -> bytes; code-hex -> name (lazy cache)


def _glyph_tables():
    global _GLYPHS
    if _GLYPHS is None:
        with open(paths.SJIS_EXT_JSON, encoding='utf-8') as f:
            data = json.load(f)
        by_name, by_code = {}, {}
        for code_hex, entry in data.items():
            if code_hex.startswith('//'):
                continue
            pair = bytes.fromhex(code_hex)
            by_name[entry['name']] = pair
            by_code[code_hex.upper()] = entry['name']
        _GLYPHS = (by_name, by_code)
    return _GLYPHS


def glyph_by_name(name: str):
    return _glyph_tables()[0].get(name)


def check_user_codes(text: str) -> None:
    """Reject raw F0-F2 escapes that are absent from sjis_ext.json."""
    _, by_code = _glyph_tables()
    out = []
    last = 0
    for match in ESCAPE_TOKEN.finditer(text):
        value = int(match.group(1), 16)
        if value in USER_LEAD:
            nxt = ESCAPE_TOKEN.search(text, match.end())
            trail = int(nxt.group(1), 16) if nxt and nxt.start() == match.end() \
                else None
            code = f'{value:02X}{trail:02X}' if trail is not None else None
            if code not in by_code:
                out.append(f'{match.group(0)}'
                           + (f'\\x{trail:02x}' if trail is not None else ''))
    if out:
        raise EncodeError(
            'unknown SJIS user-defined codes (add to src/data/sjis_ext.json): '
            + ', '.join(out))


def encode(text: str, terminator: bool = False) -> bytes:
    """Mixed text/escape-token string -> raw Shift-JIS bytes.

    Accepts `{{name}}` glyph tokens (sjis_ext.json) and literal `\\xNN`
    escape tokens; everything else is Shift-JIS-encoded strictly (an
    undecodable character raises instead of silently corrupting output).
    Raw F0-F2 escape pairs must be present in sjis_ext.json.
    """
    text = _substitute_tokens(text)
    check_user_codes(text)
    out = bytearray()
    last = 0
    for match in ESCAPE_TOKEN.finditer(text):
        if match.start() > last:
            _encode_into(out, text[last:match.start()])
        out.append(int(match.group(1), 16))
        last = match.end()
    if last < len(text):
        _encode_into(out, text[last:])
    if terminator and (not out or out[-1] != 0x00):
        out.append(0x00)
    return bytes(out)


def _substitute_tokens(text: str) -> str:
    def repl(match):
        pair = glyph_by_name(match.group(1))
        if pair is None:
            raise EncodeError(f'unknown glyph token {{{{{match.group(1)}}}}} '
                              '(add to src/data/sjis_ext.json)')
        return ''.join(f'\\x{b:02x}' for b in pair)

    return TOKEN_SYNTAX.sub(repl, text)


def decode(data: bytes) -> str:
    """Raw Shift-JIS bytes -> mixed string (inverse of `encode`).

    Valid SJIS pairs decode to Unicode; known F0-F2 user codes become
    `{{name}}` tokens; unknown/control bytes become raw `\\xNN` escapes.
    """
    by_name, by_code = _glyph_tables()
    out = []
    i = 0
    n = len(data)
    while i < n:
        b = data[i]
        if b in USER_LEAD and i + 1 < n:
            code = f'{b:02X}{data[i+1]:02X}'
            if code in by_code:
                out.append('{{' + by_code[code] + '}}')
                i += 2
                continue
            out.append(f'\\x{b:02x}\\x{data[i+1]:02x}')
            i += 2
            continue
        if 0x81 <= b <= 0x9F or 0xE0 <= b <= 0xEF or 0xF5 <= b <= 0xFC:
            if i + 1 < n and 0x40 <= data[i + 1] <= 0xFC and data[i + 1] != 0x7F:
                out.append(bytes(data[i:i + 2]).decode('shift_jis'))
                i += 2
                continue
            out.append(f'\\x{b:02x}')
            i += 1
            continue
        if b < 0x20 or b > 0x7E:
            out.append(f'\\x{b:02x}')
        else:
            out.append(chr(b))
        i += 1
    return ''.join(out)


def gas_asciz(text: str) -> str:
    """Convert a mixed string into GAS `.asciz` source text.

    `{{name}}` tokens resolve via sjis_ext.json; escape tokens pass
    through verbatim (switched to octal when followed by a hex digit);
    other segments are escaped for GAS with non-ASCII characters
    Shift-JIS hex-escaped.  Unknown F0-F2 pairs are a hard error.  Null
    termination and alignment are the caller's business.
    """
    text = _substitute_tokens(text)
    check_user_codes(text)
    parts = []
    last = 0
    for match in ESCAPE_TOKEN.finditer(text):
        parts.append(_gas_plain(text[last:match.start()]))
        parts.append(match.group(0))
        last = match.end()
    parts.append(_gas_plain(text[last:]))
    out = ''.join(parts)
    return _AMBIGUOUS_ESCAPE.sub(
        lambda m: f'\\{int(m.group(1), 16):03o}', out)


def _encode_into(out: bytearray, segment: str) -> None:
    try:
        out.extend(segment.encode('shift_jis', errors='strict'))
    except UnicodeEncodeError as e:
        raise EncodeError(f'cannot Shift-JIS-encode {segment!r}: {e}') from e


def _gas_plain(segment: str) -> str:
    """Escape a token-free string segment for use inside .asciz."""
    out = []
    for ch in segment:
        if ch == '"':
            out.append('\\"')
        elif ch == '\\':
            out.append('\\\\')
        elif 0x20 <= ord(ch) <= 0x7E:
            out.append(ch)
        else:
            # Non-ASCII characters are stored Shift-JIS-encoded in the ROM.
            out.extend(f'\\x{b:02x}' for b in ch.encode('shift_jis'))
    return ''.join(out)
