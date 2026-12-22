"""Which ROM objects a region builds itself instead of sharing the base object.

An object is a region's own when
  - it has a source of the region: src/asm/regions/<r>/<object>.S, or generated under
    tmp/generated/regions/<r>/ (<object>.S, c_src/<stem>.c, or a <object>.bin), or
  - its shared source, or a file that source includes, mentions REGION_<R>.
"""

import os
import re

from gxda import paths

INCLUDE_RE = re.compile(r'^\s*[#.]\s*include\s+"([^"]+)"', re.M)


def region_sources(region: str, obj: str, root: str = paths.ROOT) -> list:
    asm = os.path.join(root, 'src/asm/regions', region)
    gen = os.path.join(root, 'tmp/generated/regions', region)
    out = [os.path.join(asm, obj + '.S'), os.path.join(gen, obj + '.S'), os.path.join(gen, obj + '.bin')]
    if obj.startswith('c/'):
        out.append(os.path.join(gen, 'c_src', obj[2:] + '.c'))
    return out


def shared_sources(obj: str, root: str = paths.ROOT) -> list:
    if obj.startswith('c/'):
        return [os.path.join(root, 'src/c', obj[2:] + '.c'),
                os.path.join(root, 'tmp/generated/c_src', obj[2:] + '.c')]
    return [os.path.join(root, 'tmp/generated', obj + '.S'), os.path.join(root, 'src/asm', obj + '.S')]


class _Scan:
    """Memoized "does this file, or one it includes, mention the region's define?"."""

    def __init__(self, region: str, root: str):
        self.define = f'REGION_{region.upper()}'
        self.dirs = [os.path.join(root, d) for d in
                     ('src/include', 'tmp/generated/include', 'src/asm', 'tmp/generated', 'src')]
        self.seen = {}

    def __call__(self, path: str) -> bool:
        if path not in self.seen:
            self.seen[path] = False     # an include cycle adds nothing
            with open(path, encoding='utf-8', errors='replace') as f:
                text = f.read()
            self.seen[path] = self.define in text or any(
                self(inc) for name in INCLUDE_RE.findall(text) if (inc := self.find(name, path)))
        return self.seen[path]

    def find(self, name: str, path: str):
        for d in [os.path.dirname(path)] + self.dirs:
            if os.path.isfile(os.path.join(d, name)):
                return os.path.normpath(os.path.join(d, name))
        return None


def overrides(region: str, objects: list, root: str = paths.ROOT) -> list:
    """The objects (paths below tmp/obj without `.o`) of `region` that differ from the shared ones."""
    if region == 'us':
        return []
    scan = _Scan(region, root)
    return [o for o in objects
            if any(map(os.path.exists, region_sources(region, o, root)))
            or any(scan(s) for s in shared_sources(o, root) if os.path.exists(s))]
