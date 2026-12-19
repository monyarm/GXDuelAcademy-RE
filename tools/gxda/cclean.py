"""Strip decompiler leftovers from a C source without changing what it compiles to.

m2c's drafts carry an `#ifndef M2C_DEFINES` block of placeholder types and macros,
and the lift tools leave notes about where a draft came from.  `clean` drops the
block, spells the placeholders as the plain C they stand for (M2C_UNK -> s32,
M2C_UNK16 -> s16, M2C_FIELD(e, T, o) -> *(T)((s8 *)(e) + (o)), ...) and removes the
tool notes.  The preprocessed text agbcc sees is the same before and after.
"""

import re

DEFINES_BLOCK = re.compile(r'^#ifndef M2C_DEFINES\n.*?^#endif\n', re.S | re.M)
TYPES = {'M2C_UNK8': 's8', 'M2C_UNK16': 's16', 'M2C_UNK32': 's32', 'M2C_UNK': 's32'}
TYPE = re.compile(r'\b(' + '|'.join(sorted(TYPES, key=len, reverse=True)) + r')\b')
# notes the lift tools wrote at the top of a draft
TOOL_NOTES = [
    re.compile(r'^/\* machine draft \(m2c\)[^\n]*\*/\n', re.M),
    re.compile(r'^/\* [^\n]*tried by autopilot \*/\n', re.M),
]
DUPLICATE_NOTE = re.compile(r'/\* identical to (\w+) \(matched\), with its names changed by decompdecomp \*/')


def _args(text: str, start: int):
    """Split the parenthesised argument list that opens at text[start] == '('.
    Returns (args, index after the closing paren)."""
    depth, i, cur, out = 0, start, '', []
    while i < len(text):
        c = text[i]
        if c == '(':
            depth += 1
            if depth > 1:
                cur += c
        elif c == ')':
            depth -= 1
            if depth == 0:
                out.append(cur.strip())
                return out, i + 1
            cur += c
        elif c == ',' and depth == 1:
            out.append(cur.strip())
            cur = ''
        else:
            cur += c
        i += 1
    raise ValueError('unbalanced parentheses')


def _expand(text: str, name: str, body) -> str:
    """Replace every NAME(args) call by body(*args)."""
    pat = re.compile(r'\b' + name + r'\s*\(')
    while True:
        m = pat.search(text)
        if not m:
            return text
        args, end = _args(text, m.end() - 1)
        text = text[:m.start()] + body(*args) + text[end:]


def _strip_block(m) -> str:
    # only the M2C lines go; anything else a tool put inside the block (an extern) stays
    keep = [ln for ln in m[0].splitlines(keepends=True)
            if not re.match(r'(#ifndef|#define|#endif|typedef \w+ M2C_)', ln)]
    return ''.join(keep)


def clean(text: str) -> str:
    text = DEFINES_BLOCK.sub(_strip_block, text)
    text = re.sub(r'^typedef \w+ M2C_\w+;\n\n?', '', text, flags=re.M)   # typedefs outside the block
    for note in TOOL_NOTES:
        text = note.sub('', text)
    text = DUPLICATE_NOTE.sub(r'/* same code as \1 */', text)
    text = _expand(text, 'M2C_FIELD', lambda e, t, o: f'(*({t})((s8 *)({e}) + ({o})))')
    text = _expand(text, 'M2C_BITWISE', lambda t, e: f'(({t})({e}))')
    text = TYPE.sub(lambda m: TYPES[m[1]], text)
    return text
