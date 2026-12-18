#!/usr/bin/env python3
import sys
import re
import os

header_commands = []

def replace_sjis(match):
    # Extract the text inside the quotes
    text = match.group(1)
    text = text.replace('\\"', '"')  # Unescape double quotes
    # Convert escape sequences to bytes directly
    sjis_bytes = bytearray()
    i = 0
    while i < len(text):
        if text[i] == '\\' and i + 1 < len(text):
            if text[i + 1] == 'x' and i + 3 < len(text):
                try:
                    # Parse hex escape sequence directly to byte
                    hex_str = text[i+2:i+4]
                    sjis_bytes.append(int(hex_str, 16))
                    i += 4
                    continue
                except ValueError:
                    pass
        # Encode regular characters to Shift-JIS
        sjis_bytes.extend(text[i].encode('shift_jis', errors='replace'))
        i += 1
    # Build hex string list, plus null terminator
    hex_list = [f"0x{b:02x}" for b in sjis_bytes] + ["0x00"]
    return f".byte {', '.join(hex_list)}\n    .balign 2"

def replace_sjis_codes(match):
    """.sjis_codes "ハは": one u16 per character, its two-byte Shift-JIS code as a number
    (lead byte high), for tables of character codes; no terminator or padding."""
    codes = []
    for ch in match.group(1):
        b = ch.encode('shift_jis')
        assert len(b) == 2, f'.sjis_codes: {ch!r} is not a two-byte character'
        codes.append(f'0x{b[0]:02X}{b[1]:02X}')
    return f".hword {', '.join(codes)}"

def fix_cmd(match):
    cmd = match.group(1)
    args = match.group(2).replace(' ', ',')  # Escape quotes in the argument
    return f"{cmd}(\"{args}\")"

def c_snippet(match):
    arg = match.group(1)
    return f".include \"original_code/{arg}.s\""


def process(content, source_path=None):
    """Expand custom syntax and namespace file-local labels."""
    if source_path:
        stem = os.path.splitext(os.path.basename(source_path))[0]
        stem = re.sub(r'[^A-Za-z0-9_]', '_', stem)
        content = re.sub(r'\.L_([A-Za-z0-9_]+)',
                         lambda m: f'.L_{stem}_{m.group(1)}', content)
    content = re.sub(r'\.sjis_codes\s+"([^"]*)"', replace_sjis_codes, content)
    updated_content = re.sub(r'.sjis\s+"((?:[^"\\]|\\.)*)"', replace_sjis, content)
    for cmd in header_commands:
        updated_content = re.sub(rf'\.({cmd})\s+"(.*)"', fix_cmd, updated_content)
    updated_content = re.sub(r'\.c_snippet\s+"(.*)"', c_snippet, updated_content)
    return re.sub(r'\.asciz\s+"(.*)"',
                  lambda m: f'.asciz "{m.group(1)}"\n    .balign 2',
                  updated_content)


if __name__ == "__main__":
    source_path = sys.argv[1] if len(sys.argv) > 1 else None
    sys.stdout.write(process(sys.stdin.read(), source_path))
