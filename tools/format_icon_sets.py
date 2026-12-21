#!/usr/bin/env python3
"""Generate tmp/generated/icon_set_<set>.S (one per set, each included at
its ROM place) from src/data/icon_sets.jsonc: the set's icons then their
palettes, as incbins of the derived bins of
src/png/icons/<set>/<name>.png (see tools/export_icons.py); a set with one
"palette" emits it once (icon_<set>_pal)."""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from export_icons import icon_sets  # noqa: E402
from gxda import asmout, cdata, paths  # noqa: E402


def main() -> int:
    for name, icons in icon_sets().items():
        cd = cdata.CData()
        base = os.path.join(paths.ROOT, 'tmp', 'gfx', 'icons', name)
        for k, _, _ in icons:
            with open(os.path.join(base, f'{k}.4bpp'), 'rb') as f:
                data = f.read()
            cd.label(f'icon_{name}_{k.replace("-", "_")}').bytes(data)
        if len({p for _, _, p in icons}) == 1:   # one palette shared by the set
            pals = {open(os.path.join(base, f'{k}.gbapal'), 'rb').read()
                    for k, _, _ in icons}
            assert len(pals) == 1, f'icon set {name}: its icons must keep one palette'
            with open(os.path.join(base, f'{icons[0][0]}.gbapal'), 'rb') as f:
                pal = f.read()
            cd.label(f'icon_{name}_pal').bytes(pal)
        else:
            for k, _, _ in icons:
                with open(os.path.join(base, f'{k}.gbapal'), 'rb') as f:
                    pal = f.read()
                cd.label(f'icon_{name}_{k.replace("-", "_")}_pal').bytes(pal)
        asmout.write_file(paths.generated(f'c_src/icon_set_{name}.c'),
                          cd.render('format_icon_sets.py'))
    print(f'Generated {len(icon_sets())} icon sets')
    return 0


if __name__ == '__main__':
    sys.exit(main())
