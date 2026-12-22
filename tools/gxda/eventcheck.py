"""Warnings about event scripts that build but cannot be meant.  Only checks the original's own
events pass, so each one is about something new."""

import glob
import os
import re

from gxda import eventfile, events, paths

NEW_SCREEN = {'goto_room', 'duel', 'give_pack', 'written_exam', 'skill_exam', 'show_test_results', 'edit_deck', 'tutorial',
              'enter_name', 'ask_name', 'graduation'}      # they leave no characters


def code_flags() -> set:
    """Flags the game's own code sets: SetFlag calls with a constant."""
    out = set()
    for path in glob.glob(os.path.join(paths.ROOT, 'src/c/**/*.c'), recursive=True):
        with open(path, encoding='utf-8') as f:
            out |= {int(n, 0) for n in re.findall(r'\bSetFlag\((0x[0-9A-Fa-f]+|\d+)\)', f.read())}
    for stem in paths.func_sources().values():
        with open(os.path.join(paths.FUNC_DIR, stem + '.S'), encoding='utf-8') as f:
            src, r0 = f.read(), None
        if 'SetFlag' in src:
            for number, call in re.findall(r'\bmovs?\s+r0, #(\d+)|\bbl\s+(SetFlag)\b', src):
                r0 = int(number) if number else r0
                if call and r0 is not None:
                    out.add(r0)
    return out


def flags(scripts: list, by_code: set) -> list:
    known = by_code | {p[0] for s in scripts for name, p in s.commands if name == 'set_flag'}
    return [f'{s.path}: tests the flag {eventfile.slug("flag", p[0])}, which nothing sets'
            for s in scripts for name, p in s.commands if name in ('if_flag', 'if_not_flag') and p[0] not in known]


def actors(scripts: list) -> list:
    """Characters told to move, turn or change their face although no way through the event puts them on
    stage before."""
    before, todo, out = {}, [(s, frozenset()) for s in scripts if s.event is not None], {}
    while todo:
        s, there = todo.pop()
        if id(s) in before and there <= before[id(s)]:
            continue
        there = before[id(s)] = before.get(id(s), frozenset()) | there
        for i, (name, p) in enumerate(s.commands):
            who = p[0] & 255 if name in ('npc', '!npc', 'npc_move') else p[0] >> 8 if name in ('npc_expression', 'npc_part') else None
            if name in ('npc', '!npc'):
                there |= {who}
            elif who is not None:
                out[id(s), i] = None if who in there else f'{s.path}: {eventfile.slug("character", who)} is not on stage ({name[4:]})'
            if name in NEW_SCREEN:
                there = frozenset()
            todo += [(q, there) for q in p if isinstance(q, eventfile.Script)]
            if eventfile._ends(name, p):
                break
    return [m for m in out.values() if m]


def warnings(files: list) -> list:
    by_code = code_flags()
    every = [s for scripts in files for s in scripts]
    return [f'event {scripts[0].event}: {m}' for scripts in files for m in actors(scripts)] + flags(every, by_code)
