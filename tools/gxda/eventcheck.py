"""Warnings about event scripts that build but cannot be meant.  Only checks the original's own
events pass, so each one is about something new."""

import glob
import os
import re

from gxda import eventfile, events, paths

NEW_SCREEN = {'goto_room', 'duel', 'give_pack', 'written_exam', 'skill_exam', 'show_test_results', 'edit_deck', 'tutorial',
              'enter_name', 'ask_name', 'graduation'}      # they leave no characters


def code_flags() -> set:
    """Flags the game's own code sets: SetFlag calls with a constant or a FLAG_ name, and calls of
    macros (such as PLAN_DAY) whose body calls SetFlag with a parameter."""
    names = events.enums()['flag'][1]

    def value(token: str) -> int | None:
        token = token.strip()
        if re.fullmatch(r'0x[0-9A-Fa-f]+|\d+', token):
            return int(token, 0)
        if token.startswith('FLAG_'):
            return names.get(token[5:].lower())
        return None

    sources = []
    for path in glob.glob(os.path.join(paths.ROOT, 'src/c/**/*.c'), recursive=True):
        with open(path, encoding='utf-8') as f:
            sources.append(f.read().replace('\\\n', ' '))
    for path in glob.glob(os.path.join(paths.GENERATED_INCLUDE_DIR, '*.h')):
        with open(path, encoding='utf-8') as f:
            sources.append(f.read().replace('\\\n', ' '))
    out, definitions = set(), {}
    for src in sources:
        for call in re.finditer(r'\bSetFlag\s*\(([^()]*)\)', src):
            v = value(call.group(1))
            if v is not None:
                out.add(v)
        for m in re.finditer(r'(?m)^[ \t]*#[ \t]*define[ \t]+(\w+)\(([^)]*)\)(.*)$', src):
            definitions[m.group(1)] = ([p.strip() for p in m.group(2).split(',')], m.group(3))
    setters = {}
    changed = True
    while changed:
        changed = False
        for macro, (params, body) in definitions.items():
            found = set(setters.get(macro, ()))
            for m in re.finditer(r'\bSetFlag(?:To)?\s*\(\s*(\w+)\s*[,)]', body):
                if m.group(1) in params:
                    found.add(params.index(m.group(1)))
            for other, indices in setters.items():
                if other == macro:
                    continue
                for call in re.finditer(rf'\b{other}\s*\(([^()]*)\)', body):
                    args = [a.strip() for a in call.group(1).split(',')]
                    for index in indices:
                        if index < len(args) and args[index] in params:
                            found.add(params.index(args[index]))
            if found != setters.get(macro, set()):
                setters[macro] = found
                changed = True
    for src in sources:
        for macro, indices in setters.items():
            for call in re.finditer(rf'\b{macro}\s*\(([^()]*)\)', src):
                args = call.group(1).split(',')
                for index in indices:
                    if index < len(args) and (v := value(args[index])) is not None:
                        out.add(v)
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
    return [m for scripts in files for m in actors(scripts)] + flags(every, by_code)
