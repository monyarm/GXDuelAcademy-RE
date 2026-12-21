"""AI card lists: ordered lists of card ordinals the duel AI steps through
(u16 each, priority order; each list's length is fixed in the code that
reads it).  Committed source data in src/data/ai_groups/<name>.json (a list
of card_ordinal slugs; plain numbers for values that are not cards).
`tools/export_ai_groups.py --force` resets them from the ROM.

File offsets (each list ends where the next starts):
  magnet_warriors     0x17DFF3C  Alpha/Beta/Gamma + 0 (_F_0806FA30)
  exodia_pieces       0x17E1444  the five Exodia pieces
  recycling_monsters  0x17E144E  return themselves to hand/deck (_F_0807303C)
  spell_priority_a    0x17E1454  spells the AI tries in order (_F_0807414C,
  spell_priority_b    0x17E14CA  59 / 56 entries, picked by its argument)
  flip_monsters       0x17E153A  flip-effect monsters (_F_08073C64)
  ignition_monsters   0x17E1540  monsters with activated effects (_F_08073C64)
  (handler table)     0x17E154C  three zero-terminated function-pointer
                                 lists (_F_08074A4C / _F_08074AA4 / _F_08074AE8)
  trap_priority       0x17E156C  traps, 54 entries (_F_080772A4)
  chain_responses     0x17E15D8  chain/negate responses (_F_08077414)
Labels: ai_group_<name>."""

import json
import os
import struct

from gxda import paths, rom

DIR = os.path.join(paths.DATA_DIR, 'ai_groups')
PRE = [('magnet_warriors', 0x17DFF3C, 0x17DFF44)]
POST = [('exodia_pieces', 0x17E1444, 0x17E144E), ('recycling_monsters', 0x17E144E, 0x17E1454),
        ('spell_priority_a', 0x17E1454, 0x17E14CA), ('spell_priority_b', 0x17E14CA, 0x17E153A),
        ('flip_monsters', 0x17E153A, 0x17E1540), ('ignition_monsters', 0x17E1540, 0x17E154C)]
HANDLERS = (0x17E154C, 0x17E156C)
POST_2 = [('trap_priority', 0x17E156C, 0x17E15D8), ('chain_responses', 0x17E15D8, 0x17E15F0)]


def _enums():
    from gxda.events import enums
    return enums()['card_ordinal']


def export(force: bool = False) -> int:
    fwd, _ = _enums()
    os.makedirs(DIR, exist_ok=True)
    n = 0
    for name, a, b in PRE + POST + POST_2:
        path = os.path.join(DIR, name + '.json')
        if os.path.exists(path) and not force:
            continue
        vals = struct.unpack(f'<{(b - a) // 2}H', rom.read(a, b - a))
        with open(path, 'w', encoding='utf-8') as f:
            json.dump([fwd.get(v, v) for v in vals], f, indent=1)
            f.write('\n')
        n += 1
    return n


def _handlers() -> list[str]:
    """The pointer table as label words (F_<address> function labels)."""
    a, b = HANDLERS
    return [f'F_{w - 1:08X}+1' if w else '0' for w in struct.unpack(f'<{(b - a) // 4}I', rom.read(a, b - a))]


def emit() -> dict:
    """{generated C file: source}: ai_groups_pre.c and ai_groups_post.c."""
    from gxda import cdata
    _, back = _enums()

    def lists(w, items):
        for name, _, _ in items:
            with open(os.path.join(DIR, name + '.json'), encoding='utf-8') as f:
                vals = json.load(f)
            w.label(f'ai_group_{name}').hwords16([back[v] if isinstance(v, str) else v for v in vals])
    pre, post = cdata.CData(), cdata.CData()
    lists(pre, PRE)
    lists(post, POST)
    handlers = _handlers()
    exprs = ['0' if h == '0' else f'(u32){h}' for h in handlers]
    externs = {h.split('+')[0] for h in handlers if h != '0'}
    post.label('ai_group_handler_ptrs').expr_words(exprs, externs)
    lists(post, POST_2)
    return {'c_src/ai_groups_pre.c': pre.render('format_ai_groups.py'),
            'c_src/ai_groups_post.c': post.render('format_ai_groups.py')}
