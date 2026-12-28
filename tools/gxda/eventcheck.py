"""Warnings about event scripts that build but cannot be meant.  Only checks the original's own
events pass, so each one is about something new."""

import glob
import os
import re

from gxda import eventfile, events, paths

NEW_SCREEN = {'goto_room', 'duel', 'timed_duel', 'give_pack', 'written_exam', 'skill_exam', 'show_test_results',
              'edit_deck', 'tutorial', 'enter_name', 'ask_name', 'graduation', 'ending'}      # they leave no characters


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


def _where(s, i):
    at = s.command_at[i] if i < len(getattr(s, 'command_at', ())) else None
    return at or s.path


def flags(scripts: list, by_code: set) -> list:
    known = by_code | {p[0] for s in scripts for name, p in s.commands if name == 'set_flag'}
    out = []
    for s in scripts:
        for i, (name, p) in enumerate(s.commands):
            if name in ('if_flag', 'if_not_flag') and p[0] not in known:
                out.append(f'{_where(s, i)}: tests the flag {eventfile.slug("flag", p[0])}, which nothing sets')
    return out


def actors(scripts: list) -> list:
    """Characters moved, turned or given a face although no way through the event puts them on stage
    first, and characters put on stage in a slot another character on stage uses."""
    out, todo, seen = {}, [(s, ((), ())) for s in scripts if s.event is not None], set()

    def freeze(present, flags):
        actors = tuple(sorted((who, slot, int(on)) for who, (slot, on) in present.items()))
        facts = tuple(sorted((flag, int(value)) for flag, value in flags.items()))
        return actors, facts

    def enqueue(todo, script, present, flags):
        todo.append((script, freeze(present, flags)))

    while todo:
        s, state = todo.pop()
        key = (id(s), state)
        if key in seen:
            continue
        seen.add(key)
        present = {who: (slot, bool(on)) for who, slot, on in state[0]}
        flags = {flag: bool(value) for flag, value in state[1]}

        def warn(i, message):
            out.setdefault((id(s), i), message)

        def user_of(slot):
            return next((who for who, (who_slot, on) in present.items() if on and who_slot == slot), None)

        for i, (name, p) in enumerate(s.commands):
            if name in ('npc', '!npc'):
                who, pos, slot = p[0] & 255, p[0] >> 8 & 63, (p[0] >> 14) - 1
                on = eventfile.slug('position', pos) not in eventfile.OFF_STAGE
                if on:
                    other = user_of(slot)
                    if other is not None and other != who:
                        warn(i, f'{_where(s, i)}: {eventfile.slug("character", who)} is put on stage in slot {slot}, already used by {eventfile.slug("character", other)}')
                        present.pop(other, None)
                    present[who] = (slot, True)
                else:
                    present[who] = (slot, False)
            elif name == 'npc_move':
                who, pos = p[0] & 255, p[0] >> 8 & 127
                if who not in present:
                    warn(i, f'{_where(s, i)}: {eventfile.slug("character", who)} is not on stage (move)')
                else:
                    slot = present[who][0]
                    on = eventfile.slug('position', pos) not in eventfile.OFF_STAGE
                    if on:
                        other = user_of(slot)
                        if other is not None and other != who:
                            warn(i, f'{_where(s, i)}: {eventfile.slug("character", who)} is put on stage in slot {slot}, already used by {eventfile.slug("character", other)}')
                            present.pop(other, None)
                    present[who] = (slot, on)
            elif name in ('npc_expression', 'npc_part'):
                who = p[0] >> 8
                if who not in present:
                    warn(i, f'{_where(s, i)}: {eventfile.slug("character", who)} is not on stage ({name[4:]})')
            elif name == 'npc_fade_out':
                who = p[0]
                if who in present:
                    present[who] = (present[who][0], False)
            elif name == 'npc_fade_in':
                who = p[0] & 255
                if who in present:
                    slot = present[who][0]
                    other = user_of(slot)
                    if other is not None and other != who:
                        warn(i, f'{_where(s, i)}: {eventfile.slug("character", who)} is put on stage in slot {slot}, already used by {eventfile.slug("character", other)}')
                        present.pop(other, None)
                    present[who] = (slot, True)
            elif name == 'set_flag':
                flags[p[0]] = True
            elif name == 'clear_flag':
                flags[p[0]] = False

            if name in ('if_flag', 'if_not_flag') and len(p) > 1 and isinstance(p[1], eventfile.Script):
                flag, target = p[0], p[1]
                wanted = name == 'if_flag'
                known = flags.get(flag)
                if known is not False:
                    branch_present = {} if name in NEW_SCREEN else present.copy()
                    branch_flags = flags.copy()
                    branch_flags[flag] = wanted
                    enqueue(todo, target, branch_present, branch_flags)
                if known is not True:
                    flags[flag] = not wanted
                    if name in NEW_SCREEN:
                        present.clear()
                    continue
                break

            if name in NEW_SCREEN:
                present.clear()
            branch_present = present.copy()
            branch_flags = flags.copy()
            for param in p:
                if isinstance(param, eventfile.Script):
                    enqueue(todo, param, branch_present, branch_flags)
            if eventfile._ends(name, p):
                break
    return [m for m in out.values() if m]

def warnings(files: list) -> list:
    by_code = code_flags()
    every = [s for scripts in files for s in scripts]
    return [m for scripts in files for m in actors(scripts)] + flags(every, by_code)
