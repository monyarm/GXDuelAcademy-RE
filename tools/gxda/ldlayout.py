"""Edits of the committed linker fragments (src/ld/*.ld).

An uninterrupted run of anonymous functions is listed as SORT_BY_NAME prefix
patterns (tmp/obj/func/_F_<prefix>*.o).  Replacing one object of such a run
(a function moved to C, renamed, or split) breaks the run there: the patterns
are re-derived for the objects before and after it, each the shortest prefix
that matches only objects of its own side.
"""

import glob
import os
import re

from gxda import paths

LD_GLOB = os.path.join(paths.SRC_DIR, 'ld', '*.ld')
PATTERN = re.compile(r'^(\s*)SORT_BY_NAME\(tmp/obj/(\S+?)\*\.o\)\(\.rom\)\s*$')


def _sources(d: str) -> list:
    """Sorted object stems (path below src/asm without .S) directly in src/asm/<d>."""
    return sorted(f'{d}/{f[:-2]}' for f in os.listdir(os.path.join(paths.ASM_DIR, d)) if f.endswith('.S'))


def compress(run: list, universe: list, indent: str = '') -> list:
    """Linker lines listing RUN (consecutive names of the sorted UNIVERSE, both stems like
    func/_F_08000230): prefix patterns where a prefix covers only run members, else plain
    object lines."""
    out, members, i = [], set(run), 0
    srt = sorted(run)
    d = os.path.dirname(srt[0]) + '/' if srt else ''
    while i < len(srt):
        name = srt[i]
        for k in range(len(d) + len('_F_'), len(name) + 1):
            covered = [x for x in universe if x.startswith(name[:k])]
            if all(x in members for x in covered):
                break
        if covered == [name]:
            out.append(f'{indent}tmp/obj/{name}.o(.rom)')
        else:
            out.append(f'{indent}SORT_BY_NAME(tmp/obj/{name[:k]}*.o)(.rom)')
        cov = set(covered)
        while i < len(srt) and srt[i] in cov:
            i += 1
    return out


def replace_object(stem: str, new_lines: list) -> bool:
    """Replace object STEM (e.g. func/_F_08001234) in the src/ld fragments by NEW_LINES (linker
    lines, unindented); a SORT_BY_NAME run containing it is split around it.  Call it while
    the source of STEM still exists.  Returns False when no fragment places STEM."""
    plain = re.compile(r'^(\s*)tmp/obj/' + re.escape(stem) + r'\.o\(\.rom\)[^\n]*$')
    for f in sorted(glob.glob(LD_GLOB)):
        lines = open(f).read().split('\n')
        for i, line in enumerate(lines):
            m = plain.match(line)
            if m:
                lines[i:i + 1] = [m[1] + x for x in new_lines]
                break
            m = PATTERN.match(line)
            if m and stem.startswith(m[2]) and os.path.dirname(stem) == os.path.dirname(m[2]):
                universe = _sources(os.path.dirname(stem))
                run = [x for x in universe if x.startswith(m[2])]
                if stem not in run:
                    continue
                k = run.index(stem)
                rest = [x for x in universe if x != stem]
                lines[i:i + 1] = (compress(run[:k], rest, m[1]) + [m[1] + x for x in new_lines]
                                  + compress(run[k + 1:], rest, m[1]))
                break
        else:
            continue
        with open(f, 'w') as fh:
            fh.write('\n'.join(lines))
        return True
    return False
