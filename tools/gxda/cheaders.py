"""Which RAM struct headers (src/include/structs/*.h) a C source needs.

global.h holds only the types and the hardware names (gba/gba.h); a C file includes the
struct headers whose names it uses, so editing one header rebuilds only its users
(the Makefile tracks real includes with cpp -MD).  src/include/ram.h still includes all
of them, for tools that want everything (lift.py's candidates).
"""

import functools
import glob
import os
import re

from gxda import paths

STRUCTS_DIR = os.path.join(paths.INCLUDE_DIR, 'structs')
NAME = re.compile(r'^\s*(?:struct\s+(\w+)\s*$|extern\s+(?:const\s+)?(?:struct\s+)?\w+[\s*]+(?:const\s+)?(\w+)|#define\s+(\w+))', re.M)
COMMENT = re.compile(r'/\*.*?\*/|//[^\n]*', re.S)


@functools.lru_cache(maxsize=None)
def index() -> dict:
    """{name: 'structs/<Header>.h'} for every struct tag, extern and macro a struct header declares."""
    out = {}
    for h in sorted(glob.glob(os.path.join(STRUCTS_DIR, '*.h'))):
        rel = 'structs/' + os.path.basename(h)
        text = COMMENT.sub('', open(h).read())
        for m in NAME.finditer(text):
            name = m[1] or m[2] or m[3]
            if name and not name.endswith('_H'):
                out.setdefault(name, rel)
    return out


def needed(text: str) -> list:
    """Sorted '#include "structs/X.h"' lines for the struct headers TEXT uses."""
    words = set(re.findall(r'\w+', COMMENT.sub('', text)))
    return sorted({f'#include "{h}"' for n, h in index().items() if n in words})


def add_includes(text: str) -> str:
    """TEXT with the struct includes it needs placed after its global.h include (any it
    already has are kept)."""
    have = set(re.findall(r'^#include "structs/[^"]+"', text, re.M))
    add = [i for i in needed(text) if i not in have]
    if not add:
        return text
    m = re.search(r'^#include "global\.h"\n', text, re.M)
    assert m, 'no #include "global.h"'
    return text[:m.end()] + ''.join(i + '\n' for i in add) + text[m.end():]
