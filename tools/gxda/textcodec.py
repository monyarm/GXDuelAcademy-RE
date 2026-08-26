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

import re

ESCAPE_TOKEN = re.compile(r'\\x([0-9a-fA-F]{2})')

# Matches an escape token followed by another hex digit; GAS would swallow
# the digit into the escape ("\xae" + "Draw" parses as \xaed), so such
# tokens must be re-emitted as 3-digit octal.
_AMBIGUOUS_ESCAPE = re.compile(r'\\x([0-9a-fA-F]{2})(?=[0-9a-fA-F])')


class EncodeError(ValueError):
    pass


def encode(text: str, terminator: bool = False) -> bytes:
    """Mixed text/escape-token string -> raw Shift-JIS bytes.

    Escape tokens pass through as single raw bytes; everything else is
    Shift-JIS-encoded strictly (an undecodable character raises instead
    of silently corrupting output).
    """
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


def decode(data: bytes) -> str:
    """Raw Shift-JIS bytes -> mixed string (inverse of `encode`).

    Bytes that participate in valid Shift-JIS pairs decode normally;
    anything else (control codes, user-defined glyphs, terminators)
    becomes a `\\xNN` escape token.  Not guaranteed to round-trip every
    historical encoding quirk; intended for exporter tooling.
    """
    out = []
    i = 0
    n = len(data)
    while i < n:
        b = data[i]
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

    Escape tokens pass through verbatim (switched to octal when followed
    by a hex digit); other segments are escaped for GAS with non-ASCII
    characters Shift-JIS hex-escaped.  Null termination and alignment are
    the caller's business.
    """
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
