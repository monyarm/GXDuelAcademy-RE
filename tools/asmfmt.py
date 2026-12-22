#!/usr/bin/env python3
"""Format the assembly sources in the house style (AGENTS.md "Assembly Functions"):

- a line starting at column 0 (labels, comments, file-level directives such as
  `.thumb`/`.equ`/`.include`, preprocessor lines) stays as it is;
- an indented line is indented by exactly four spaces;
- an instruction's mnemonic is followed by one tab, a directive's or macro's
  (`.word`, `rgb`, ...) by one space;
- no trailing whitespace, one newline at the end of the file.

Operands, strings and comments are left as they are.  clang-format cannot do this:
it reads GAS as C and joins the lines.

  python3 tools/asmfmt.py [--check] [FILE...]   (default: every tracked src/asm source)
"""

import os
import argparse
import re
import subprocess
import sys

MACRO = re.compile(r'^\s*\.macro\s+(\w+)', re.M)
# an indented statement: first word, separator, rest
STATEMENT = re.compile(r'^[ \t]+([.\w]+)(?:[ \t]+(.*))?$')


def tracked_sources() -> list:
    out = subprocess.run(['git', 'ls-files', 'src/asm/*.S', 'src/asm/*.s', 'src/asm/*.inc'],
                         capture_output=True, text=True, check=True).stdout
    return [f for f in out.split() if os.path.exists(f)]


def macro_names(texts) -> set:
    return {m for t in texts for m in MACRO.findall(t)}


def format_line(line: str, macros: set) -> str:
    line = line.rstrip()
    if not line or not line[0].isspace():
        return line
    m = STATEMENT.match(line)
    if not m:
        # an indented comment or something unusual: only fix the indent
        return '    ' + line.lstrip()
    word, rest = m.group(1), m.group(2)
    if rest is None:
        return '    ' + word
    sep = ' ' if word.startswith('.') or word in macros else '\t'
    return '    ' + word + sep + rest.lstrip()


def format_text(text: str, macros: set) -> str:
    lines = [format_line(line, macros) for line in text.split('\n')]
    out = '\n'.join(lines).rstrip('\n')
    return out + '\n' if out else ''


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--check', action='store_true', help='list unformatted files, change nothing')
    ap.add_argument('files', nargs='*')
    args = ap.parse_args()
    files = args.files or tracked_sources()
    texts = {}
    for f in files:
        with open(f, encoding='utf-8', errors='surrogateescape', newline='') as fh:
            texts[f] = fh.read()
    # macros are global (gba.inc defines rgb/obj_frame/obj_piece), so read their definitions
    # from every tracked source, not just the files given
    macros = macro_names(texts.values()) | macro_names(
        open(f, encoding='utf-8', errors='surrogateescape').read() for f in tracked_sources() if f.endswith('.inc'))
    bad = []
    for f, text in texts.items():
        new = format_text(text, macros)
        if new != text:
            bad.append(f)
            if not args.check:
                with open(f, 'w', encoding='utf-8', errors='surrogateescape', newline='') as fh:
                    fh.write(new)
    for f in bad:
        print(f)
    return 1 if args.check and bad else 0


if __name__ == '__main__':
    sys.exit(main())
