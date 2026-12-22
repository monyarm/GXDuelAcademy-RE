"""The .evt files (RE/research/event_format.md): one per event, src/data/events/<number>.evt, with
the scripts it branches to as indented blocks or labels.

`dump` writes a file from decoded scripts, `parse` reads one.  Numbers of branches and text ids are
not in the files: gxda/eventids.py derives them for all files together."""

import functools
import os
import re

from gxda import events, eventtext, jsonc, paths

INDENT = '    '
LABEL_NAMES = os.path.join(paths.DATA_DIR, 'event_labels.jsonc')
OFF_STAGE = ('off_left', 'off_left_2', 'off_right')
STAY, STOP = 0xC000, 0x8000     # start_timer counts down, and stays on at 0 or not
BRANCHES = {'duel': ('win', 'lose', 'draw'), 'ask': ('yes', 'no'), 'written_exam': ('pass', 'fail'),
            'by_dorm': ('slifer', 'ra', 'obelisk'), 'if has_spare_card': ('yes', 'no'), 'ask_name': ('entered',)}
CONDITIONS = {'flag': ('if_flag', 'flag'), 'not flag': ('if_not_flag', 'flag'), 'not met': ('if_not_met', 'character'),
              'rank_above': ('if_rank_above', 'rank'), 'has_gift_card': ('if_gift_card', None)}
TOPIC = ('roll_exam_topic', 'by_exam_topic')
LABELS = {'goto': 'done', 'win': 'won', 'lose': 'lost', 'yes': 'accepted', 'no': 'declined'}     # labels without a name in event_labels.jsonc


class Text:
    """A text param; `lines` as in gxda/eventtext.py, `speaker` for the portrait codes."""
    def __init__(self, lines, speaker=0, where=''):
        self.lines, self.speaker, self.where, self.id = lines, speaker, where, None
        self._codes = {}

    def code(self, region: str = 'us') -> str:
        if region not in self._codes:
            self._codes[region] = eventtext.encode(self.lines, self.speaker, region, self.where)
        return self._codes[region]


class Script:
    """`commands`: [name, [param]] ("cut": a text no command uses); a param is a number, a Text, a
    Script (or, before they are resolved, the name of one).  `event`: the number written in the file.
    `falls`: runs on into the next script; `tail`: its unreachable commands are in the file."""
    def __init__(self, path, number=None):
        self.path, self.event, self.number, self.commands, self.falls = path, number, number, [], False
        self.tail = False

    def texts(self) -> list:
        return [p for _, params in self.commands for p in params if isinstance(p, Text)]

    def branches(self) -> list:
        """The scripts it leads to, those of an `ask` last (the order of their numbers)."""
        refs = [(name == 'ask', p) for name, params in self.commands for p in params if isinstance(p, Script)]
        return [p for last in (False, True) for ask, p in refs if ask == last]


@functools.cache
def keys() -> dict:
    """name -> (immediate, opcode); immediate commands are named "!..."."""
    return {('!' if k[0] else '') + s['name']: k for k, s in events.registry().items()}


def spec(name: str) -> dict:
    return events.registry()[keys()[name]]


def slug(kind: str, v: int) -> str:
    return events.enums().get(kind, ({}, {}))[0].get(v, str(v))


def number(kind: str, w: str, at: str) -> int:
    names = events.enums().get(kind, ({}, {}))[1]
    assert w in names or re.fullmatch(r'\d+', w), f'{at}: {w!r} is not a {kind}'
    return names[w] if w in names else int(w)


def _ends(name: str, params: list) -> bool:
    """The command never goes on to the one after it."""
    refs = [p for p in params if not isinstance(p, Text)]
    if name in ('switch', 'written_exam', 'if_flag', 'duel'):
        refs = refs[1:]
    return name in ('end', 'goto') or (name in ('switch', 'switch_dorm', 'ask', 'written_exam', 'if_spare_card', 'duel') and all(refs))


class _Stage:
    """Who stands in which slot: a file names a slot only where this guess is wrong."""
    def __init__(self):
        self.at = {}

    def slot(self, who):
        return self.at.get(who, 1 if 0 in self.at.values() else 0)

    def place(self, who, slot):
        self.at = {c: s for c, s in self.at.items() if s != slot} | {who: slot}

    def move(self, who, position):
        if slug('position', position) in OFF_STAGE:
            self.at.pop(who, None)


# ---- writing

class _Writer:
    def __init__(self):
        self.out = []

    def line(self, depth, s):
        self.out.append(INDENT * depth + s)

    def branch(self, depth, head, ref):
        if isinstance(ref, str):
            self.line(depth, f'{head}: jump {ref}')
        else:
            self.line(depth, f'{head}:')
            self.script(depth + 1, ref)

    def branches(self, depth, names, refs):
        for k, ref in enumerate(refs):
            if ref and ref not in refs[:k]:
                self.branch(depth, ', '.join(n for n, r in zip(names, refs) if r == ref), ref)

    def speech(self, depth, text, start):
        who = slug('character', text.speaker) + ' ' if text.speaker else ''
        for i, ln in enumerate(text.lines):
            if ln is None:
                self.out.append('')
                continue
            expr, s, mark = ln
            self.line(depth, ('' if i else start) + who + (expr and expr + ' ') + eventtext.quote(s) + (mark and ' ' + mark))

    def script(self, depth, script):
        self.block(depth, script.commands, _Stage())
        if script.falls:
            self.line(depth, 'falls_into next')

    def block(self, depth, cmds, stage):
        speaker, setup, ended, i = None, False, False, 0
        while i < len(cmds):
            name, p = cmds[i]
            if ended and name != 'cut':
                self.line(depth, 'unused:')
                return self.block(depth + 1, cmds[i:], stage)
            follow = cmds[i + 1] if i + 1 < len(cmds) else ['', []]
            i += 1
            if name[0] == '!' and not setup:
                self.line(depth, 'stage:')
            setup, d = name[0] == '!', depth + (name[0] == '!')
            before, speaker = speaker, None
            if name == 'say':
                self.speech(d, p[0], 'say ' if before == p[1] else '')
                speaker = p[1]
            elif name == 'cut':
                self.speech(d, p[0], 'cut ')
                speaker = p[0].speaker
            elif name in ('npc', '!npc'):
                slot, pos, who, expr, part = (p[0] >> 14) - 1, p[0] >> 8 & 63, p[0] & 255, p[1] >> 8, (p[1] & 255) - 1
                self.line(d, f"npc {slug('character', who)} {slug('expression', expr)} {slug('position', pos)}"
                          + (f' slot {slot}' if slot != stage.slot(who) else '') + (f' part {part}' if part else ''))
                stage.place(who, slot)
            elif name == 'npc_move':
                who, pos = p[0] & 255, p[0] >> 8 & 127
                self.line(d, f"move {slug('character', who)} {slug('position', pos)} {p[1]}{'' if p[0] >> 15 else ' together'}")
                stage.move(who, pos)
            elif name == 'npc_expression':
                self.line(d, f"expression {slug('character', p[0] >> 8)} {slug('expression', p[0] & 255)}")
            elif name == 'npc_part':
                self.line(d, f"part {slug('character', p[0] >> 8)} {(p[0] & 255) - 1}")
            elif name == 'goto':
                self.line(d, f'jump {p[0]}')
            elif name in ('give_dp', 'lose_dp'):
                self.line(d, f'{name} {p[0] * 10000 + p[1]}')
            elif name == 'set_counter':
                kind, n = p[0] & 0xC000, slug('counter', p[0] & 0x3FFF)
                assert kind in (0, STAY, STOP)
                self.line(d, (f'start_timer {n} {p[1]}' + ' stay' * (kind == STAY)) if kind else f'set_counter {n} {p[1]}')
            elif name == 'add_counter':
                self.line(d, f"{'add_to' if p[0] >> 15 else 'subtract_from'}_counter {slug('counter', p[0] & 0x7FFF)} {p[1]}")
            elif name == 'appointment':
                event, day, kind, who = p[:4]
                assert not (kind & 0xFFF or who & 15 or p[4])
                self.line(d, f"schedule {slug('schedule', kind >> 12)} {slug('character', who >> 9 & 31)} "
                          f"{slug('room', who >> 4 & 31)} {slug('period', who >> 14)} +{day} {event}")
            elif name == 'ask':
                self.line(d, f'ask {_quoted(p[0])}' + ':' * any(p[1:]))
                self.branches(d + 1, BRANCHES[name], p[1:])
            elif name == 'duel':
                self.line(d, f"duel {slug('duel', p[0])}:")
                self.branches(d + 1, BRANCHES[name], p[1:])
                if i < len(cmds) and not all(p[1:]):
                    self.line(d + 1, 'otherwise:')
                    return self.block(d + 2, cmds[i:], stage)
            elif name == 'written_exam':
                self.line(d, f'written_exam {p[0]}:')
                self.branches(d + 1, BRANCHES[name], p[1:])
            elif name == 'switch_dorm':
                self.line(d, 'by_dorm:')
                self.branches(d + 1, BRANCHES['by_dorm'], p)
            elif name in ('if_spare_card', 'ask_name'):
                head = 'ask_name' if name == 'ask_name' else 'if has_spare_card'
                self.line(d, head + ':')
                self.branches(d + 1, BRANCHES[head], p)
            elif name[:3] == 'if_':
                head, kind = next((h, kind) for h, (n, kind) in CONDITIONS.items() if n == name)
                head = f'if {head}' + (f' {slug(kind, p[0])}' if kind else '')
                self.branch(d, head, p[-1]) if p[-1] else self.line(d, head)
            elif name == 'menu' and follow[0] == 'switch' and len(follow[1]) == len(p) - 1:
                self.line(d, f'menu {_quoted(p[1])}:')
                self.cases(d + 1, [_quoted(t) for t in p[2:]], follow[1][1:])
                i += 1
            elif name == 'menu':
                self.line(d, 'menu ' + ' '.join(map(_quoted, p[1:])))
            elif name == 'exam_topic' and follow[0] == 'switch':
                self.line(d, TOPIC[p[0]] + ':')
                self.cases(d + 1, [slug('exam_topic', k) for k in range(1, len(follow[1]))], follow[1][1:])
                i += 1
            elif name == 'random' and follow[0] == 'switch':
                refs = follow[1][1:]
                self.line(d, 'random:' if p[0] == len(refs) else f'random {p[0]}:')
                self.cases(d + 1, map(str, range(1, len(refs) + 1)), refs)
                i += 1
            elif name == 'switch':
                self.line(d, 'switch:')
                self.cases(d + 1, map(str, range(1, len(p))), p[1:])
            else:
                types = [f[0] for t in spec(name).get('params', []) for f in (t['pack'] if isinstance(t, dict) else [[t]])]
                values = [v for t, v in zip(spec(name).get('params', []), p)
                          for v in (events.unpack(t, v) if isinstance(t, dict) else [v])]
                self.line(d, ' '.join([name.lstrip('!'), *map(slug, types, values)]))
            ended = ended or _ends(*cmds[i - 1])

    def cases(self, depth, heads, refs):
        for head, ref in zip(heads, refs):
            self.branch(depth, head, ref) if ref else self.line(depth, head)


def _quoted(text: Text) -> str:
    return eventtext.quote(text.lines[0][1])


@functools.cache
def label_names() -> dict:
    return {f'@{n}': s for n, s in jsonc.load_jsonc(LABEL_NAMES).items()}


def dump(scripts: list) -> str:
    """The file of an event.  `scripts`: Scripts of one group, by number, whose params name the
    scripts they lead to by number ('@12'); the ones nothing leads to are the events."""
    by_ref = {f'@{s.number}': s for s in scripts}
    users = {}
    for s in scripts:
        for n, (name, params) in enumerate(s.commands):
            for k, p in enumerate(params):
                if isinstance(p, str):
                    users.setdefault(p, []).append((s, n, name, k))
    roots = [r for r in by_ref if all(u[2] == 'appointment' or f'@{u[0].number}' == r for u in users.get(r, []))]
    leads, reached = {}, set()
    for r, us in users.items():
        for u in us:
            leads.setdefault(f'@{u[0].number}', []).append(r)
    todo = list(roots)
    while True:
        while todo:
            r = todo.pop()
            if r not in reached:
                reached.add(r)
                todo += leads.get(r, [])
        lost = [r for r in by_ref if r not in reached]
        if not lost:
            break                       # else they only lead to each other: the first is an event
        roots.append(lost[0])
        todo = [lost[0]]
    inline = {r for r in by_ref if r not in roots and users[r][0][2] != 'goto'
              and len({(id(s), n, k if name == 'switch' else 0) for s, n, name, k in users[r]}) == 1}
    labels, taken = {}, set()
    for r in by_ref:
        if r in roots:
            labels[r] = 'event ' + r[1:]
        elif r not in inline:
            _, _, name, k = users[r][0]
            keys_ = BRANCHES.get({'switch_dorm': 'by_dorm'}.get(name, name))
            key = keys_[k - (name != 'switch_dorm')] if keys_ else 'case' if name == 'switch' else name
            base = label_names().get(r) or LABELS.get(key, key.replace('if_', ''))
            labels[r] = next(n for i in range(1, 99) if (n := base if i == 1 else f'{base}_{i}') not in taken)
            taken.add(labels[r])
    for s in scripts:
        s.commands = [[name, [(p[1:] if name == 'appointment' else labels.get(p, by_ref[p])) if isinstance(p, str) else p
                              for p in params]] for name, params in s.commands]
    order, seen = [], set()

    def visit(r):                       # what a script leads to comes after it
        if r not in seen:
            seen.add(r)
            for to in reversed(leads.get(r, [])):
                visit(to)
            order.insert(0, r)
    for r in reversed(roots):
        visit(r)
    w = _Writer()
    for r in order:
        if r not in inline:
            w.out += [''] * bool(w.out)
            w.line(0, labels[r] + ':' if r in roots else f'label {labels[r]}:')
            w.script(1, by_ref[r])
    return '\n'.join(w.out) + '\n'


# ---- reading

class _Node:
    """A line: its words and "strings", what follows a colon on it, and the block below it."""
    def __init__(self, at, depth, words, colon, tail, gap):
        self.at, self.depth, self.words, self.colon, self.tail, self.gap = at, depth, words, colon, tail, gap
        self.block = []


TOKEN = re.compile(r'\s*(?:(#.*)|"((?:\\"|[^"])*)"|(:)(?=\s|$)|([^\s":]+)|(.))')


def _tree(src: str, where: str) -> list:
    root, stack, gap = [], [], False
    for n, raw in enumerate(src.splitlines(), 1):
        at, words, colon, tail = f'{where}:{n}', [], False, []
        for comment, string, sep, word, bad in TOKEN.findall(raw.rstrip()):
            if comment:
                break
            assert not bad, f'{at}: unexpected {bad!r}'
            if sep:
                assert not colon, f'{at}: two colons'
                colon = True
            else:
                (tail if colon else words).append(word or '"' + string.replace('\\"', '"'))
        if not words:
            gap = gap or not raw.strip()
            continue
        indent = raw[:len(raw) - len(raw.lstrip())]
        node = _Node(at, len(indent), words, colon, tail, gap)
        gap = False
        assert '\t' not in indent, f'{at}: indent with spaces'
        while stack and stack[-1].depth >= node.depth:
            stack.pop()
        siblings = stack[-1].block if stack else root
        assert not stack or (stack[-1].colon and not stack[-1].tail), f'{at}: unexpected indent'
        assert not siblings or siblings[0].depth == node.depth, f'{at}: the indent does not match the lines above'
        siblings.append(node)
        stack.append(node)
    return root


class _Reader:
    def __init__(self, where):
        self.where, self.labels = where, {}

    def fail(self, node, message):
        raise AssertionError(f'{node.at}: {message}')

    def ref(self, node, path):
        """What a branch leads to: "jump label" on the line, or the block below it."""
        if node.tail:
            if node.tail[0] != 'jump' or len(node.tail) not in (2, 3) or node.block:
                self.fail(node, 'expected "jump <label>" or a block')
            return ' '.join(node.tail[1:])
        if not node.colon:
            return 0
        s = Script(path)
        self.script(s, node)
        return s

    def branches(self, node, names, path, otherwise=None):
        refs = [0] * len(names)
        for b in node.block:
            heads = [w.strip(',') for w in b.words]
            if heads == ['otherwise'] and otherwise:
                if b is not node.block[-1]:
                    self.fail(b, '"otherwise" comes last')
                otherwise(b)
                continue
            if not set(heads) <= set(names) or not b.colon:
                self.fail(b, f'expected {", ".join(names)}' + ' ("otherwise:" is for a duel)' * (heads == ['otherwise']))
            ref = self.ref(b, f"{path} > {', '.join(heads)}")
            for h in heads:
                if refs[names.index(h)]:
                    self.fail(b, f'"{h}" twice')
                refs[names.index(h)] = ref
        return refs

    def cases(self, node, path):
        refs = [self.ref(b, f'{path} > {k}') for k, b in enumerate(node.block, 1)]
        return [len(refs), *refs]

    def script(self, script, node):
        if not node.block:
            self.fail(node, 'expected a block')
        if not self.block(script, node.block, _Stage()):
            self.fail(node.block[-1], 'the block must end with "end", "jump" or branches for every case')

    def block(self, script, nodes, stage) -> bool:
        """Adds the commands; True if they never go on past the last one."""
        cmds, speech, ended = script.commands, None, False
        for node in nodes:
            w, at, path = node.words, node.at, script.path
            if w == ['unused']:
                if not ended or node is not nodes[-1]:
                    self.fail(node, '"unused" follows the end of a block')
                script.tail = True
                self.block(script, node.block, stage)
                break
            said = self.speech(node, speech and speech[1])
            if ended and w[0] != 'cut' and not (said and speech and speech[0] == 'cut' and said is speech[1]):
                self.fail(node, 'never reached (put it in an "unused:" block)')
            if said:
                if not speech or said is not speech[1]:
                    speech = ('cut', said) if w[0] == 'cut' else ('say', said)
                    cmds.append(['cut', [said]] if w[0] == 'cut' else ['say', [said, said.speaker]])
                continue
            speech = None
            if w == ['stage'] and node.block:
                for n in node.block:
                    self.command(cmds, n, '!', stage, path)
                continue
            if w == ['falls_into', 'next']:
                script.falls = ended = True
                continue
            if w[0] == 'duel':
                over = []
                refs = self.branches(node, BRANCHES['duel'], path, over.append)
                cmds.append(['duel', [number('duel', w[1], at), *refs]])
                if over:
                    if all(refs):
                        self.fail(over[0], 'never reached: every result has a branch')
                    if node is not nodes[-1]:
                        self.fail(nodes[nodes.index(node) + 1], 'commands after a duel go in its "otherwise:"')
                    rest = over[0].block or [_Node(over[0].at, 0, over[0].tail, False, [], False)]
                    return self.block(script, rest, stage)
                ended = all(refs)
                continue
            self.command(cmds, node, '', stage, path)
            ended = ended or _ends(*cmds[-1])
        return ended

    def speech(self, node, before):
        """The Text a speech line belongs to (a new one, or `before` with the line added)."""
        w, en = list(node.words), events.enums()
        new = w[0] in ('say', 'cut', 'text')
        w = w[new:]
        who = 0
        if w and w[0] in en['character'][1]:
            who, w = en['character'][1][w[0]], w[1:]
        elif w and w[0].isdigit():
            who, w = int(w[0]), w[1:]
        expr = w.pop(0) if w and w[0] in en['expression'][1] else ''
        if not w or w[0][0] != '"' or node.colon:
            if new:
                self.fail(node, f'expected: {node.words[0]} <character> "text"')
            return None
        mark = w[1] if len(w) > 1 else ''
        if len(w) > 2 or mark not in eventtext.MARKS:
            self.fail(node, f'unexpected {w[1]!r} after the text')
        line = (expr, w[0][1:], mark)
        if before and not new and before.speaker == who:
            before.lines += [None, line] if node.gap else [line]
            return before
        return Text([line], who, node.at)

    def command(self, cmds, node, mode, stage, path):
        w, at, args = node.words[0], node.at, node.words[1:]

        def text(s):
            if s[:1] != '"':
                self.fail(node, f'expected a text, not {s!r}')
            return Text([('', s[1:], '')], 0, at)

        def take(count):
            if len(args) != count:
                self.fail(node, f'"{w}" needs {count} values')
        if node.block and not node.colon:
            self.fail(node, 'missing ":"')
        name, params, blocks = mode + w, None, False
        if w == 'npc':
            extra = dict(zip(args[3::2], args[4::2]))
            if len(args) < 3 or len(args) % 2 == 0 or not set(extra) <= {'slot', 'part'}:
                self.fail(node, 'expected: npc <character> <expression> <position> [slot <n>] [part <n>]')
            who, expr, pos = (number(k, v, at) for k, v in zip(('character', 'expression', 'position'), args))
            slot = int(extra.get('slot', stage.slot(who)))
            stage.place(who, slot)
            params = [slot + 1 << 14 | pos << 8 | who, expr << 8 | int(extra.get('part', 0)) + 1]
        elif w == 'move':
            wait = args[-1:] != ['together']
            args = args[:len(args) - (not wait)]
            take(3)
            who, pos = number('character', args[0], at), number('position', args[1], at)
            stage.move(who, pos)
            name, params = 'npc_move', [wait << 15 | pos << 8 | who, int(args[2])]
        elif w in ('expression', 'part'):
            take(2)
            v = number('expression', args[1], at) if w == 'expression' else int(args[1]) + 1
            name, params = 'npc_' + w, [number('character', args[0], at) << 8 | v]
        elif w == 'jump':
            if len(args) not in (1, 2):
                self.fail(node, 'expected: jump <label>')
            name, params = 'goto', [' '.join(args)]
        elif w in ('give_dp', 'lose_dp'):
            take(1)
            params = list(divmod(int(args[0]), 10000))
        elif w in ('start_timer', 'set_counter'):
            stay = args[-1:] == ['stay']
            args = args[:len(args) - stay]
            take(2)
            kind = 0 if w == 'set_counter' else STAY if stay else STOP
            name, params = 'set_counter', [kind | number('counter', args[0], at), int(args[1])]
        elif w in ('add_to_counter', 'subtract_from_counter'):
            take(2)
            name, params = 'add_counter', [(w[0] == 'a') << 15 | number('counter', args[0], at), int(args[1])]
        elif w == 'schedule':
            take(6)
            kind, who, room, period = (number(k, v, at) for k, v in zip(('schedule', 'character', 'room', 'period'), args))
            name, params = 'appointment', ['event ' + args[5], int(args[4]), kind << 12, period << 14 | who << 9 | room << 4, 0]
        elif w == 'ask':
            take(1)
            params, blocks = [text(args[0]), *self.branches(node, BRANCHES[w], path)], True
        elif w == 'written_exam':
            take(1)
            params, blocks = [int(args[0]), *self.branches(node, BRANCHES[w], path)], True
        elif w == 'by_dorm':
            name, params, blocks = 'switch_dorm', self.branches(node, BRANCHES[w], path), True
        elif w == 'if':
            blocks = True
            if args == ['has_spare_card']:
                name, params = 'if_spare_card', self.branches(node, BRANCHES['if has_spare_card'], path)
            else:
                ref = self.ref(node, f"{path} > {' '.join(node.words)}")
                name, kind = CONDITIONS.get(' '.join(args), CONDITIONS.get(' '.join(args[:-1]), (None, None)))
                if name is None or bool(kind) != (' '.join(args) not in CONDITIONS):
                    self.fail(node, 'unknown condition')
                params = [number(kind, args[-1], at), ref] if kind else [ref]
        elif w == 'ask_name':
            take(0)
            params, blocks = self.branches(node, BRANCHES[w], path), True
        elif w == 'menu':
            texts = [text(a) for a in args]
            if node.colon:
                take(1)
                for b in node.block:
                    if len(b.words) != 1:
                        self.fail(b, 'expected an option text')
                    texts.append(text(b.words[0]))
                cmds.append(['menu', [len(texts), *texts]])
                name, params, blocks = 'switch', self.cases(node, path), True
            else:
                params = [len(texts), *texts]
        elif w in ('random', 'switch', *TOPIC) and node.colon:
            for k, b in enumerate(node.block, 1):
                want = slug('exam_topic', k) if w in TOPIC else str(k)
                if b.words != [want]:
                    self.fail(b, f'expected case {want}')
            refs = self.cases(node, path)
            if w in TOPIC:
                cmds.append(['exam_topic', [TOPIC.index(w)]])
            elif w == 'random':
                cmds.append([w, [int(args[0]) if args else refs[0]]])
            name, params, blocks = 'switch', refs, True
        elif name in keys():
            types, params = spec(name).get('params', []), []
            fields = [(f[0], t) for t in types for f in (t['pack'] if isinstance(t, dict) else [[t]])]
            take(len(fields))
            values = iter([number(k, v, at) for (k, _), v in zip(fields, args)])
            for t in types:
                params.append(events.pack(t, [next(values) for _ in t['pack']]) if isinstance(t, dict) else next(values))
        else:
            self.fail(node, f'unknown command "{w}"')
        if (node.colon or node.block) and not blocks:
            self.fail(node, f'"{w}" has no branches')
        cmds.append([name, params])


def parse(src: str, where: str) -> list:
    """The scripts of a file: its events, then the branches in the order of their numbers (level by
    level from each event, those of `ask` last)."""
    r, top = _Reader(where), []
    for node in _tree(src, where):
        kind, *args = node.words
        if kind not in ('event', 'label') or len(args) != 1 or not node.colon or (kind == 'event' and not args[0].isdigit()):
            r.fail(node, 'expected "event <number>:" or "label <name>:"')
        name = args[0] if kind == 'label' else f'event {args[0]}'
        if name in r.labels:
            r.fail(node, f'{name} twice')
        r.labels[name] = s = Script(name if kind == 'event' else 'label ' + name, int(args[0]) if kind == 'event' else None)
        r.script(s, node)
        top.append(s)
    out, seen = [], set()

    def resolve(s):
        for _, params in s.commands:
            for k, p in enumerate(params):
                if isinstance(p, str):
                    assert p in r.labels, f'{where}: {s.path}: there is no label "{p}"'
                    params[k] = r.labels[p]
    for event in (s for s in top if s.event is not None):
        queue = [event]
        while queue:
            s = queue.pop(0)
            if id(s) in seen:
                continue
            seen.add(id(s))
            resolve(s)
            out.append(s)
            queue += s.branches()
    for s in top:
        assert id(s) in seen, f'{where}: nothing leads to {s.path}'
    return out


# ---- the texts of another language

def translation_path(scripts: list, region: str) -> str:
    return os.path.join(events.DIR, region, f'{scripts[0].event:04d}.txt')


def _sections(scripts: list) -> list:
    """[((path, nth script of that path), [Text])] of the scripts with texts."""
    out, seen = [], {}
    for s in scripts:
        seen[s.path] = n = seen.get(s.path, 0) + 1
        if s.texts():
            out.append(((s.path, n), s.texts()))
    return out


def dump_texts(scripts: list, texts: dict) -> str:
    """The texts of an event in another language: a section per script, with its texts in order.
    `texts`: {id(Text): Text}."""
    w = _Writer()
    for (path, _), originals in _sections(scripts):
        w.out += [''] * bool(w.out)
        w.line(0, path + ':')
        said = {id(p[0]): 'say ' if name == 'say' else 'cut ' for s in scripts for name, p in s.commands if name in ('say', 'cut')}
        for t in originals:
            w.speech(1, texts[id(t)], said.get(id(t), 'text '))
    return '\n'.join(w.out) + '\n'


def translation(scripts: list, region: str) -> list:
    """[(Text, its translation)] of an event's file in events/<region>/; a script without a section
    there is left out."""
    path = translation_path(scripts, region)
    if not os.path.exists(path):
        return []
    where, sections, seen, out = os.path.relpath(path, events.paths.ROOT), dict(_sections(scripts)), {}, []
    with open(path, encoding='utf-8') as f:
        tree = _tree(f.read(), where)
    reader = _Reader(where)
    for node in tree:
        name = ' '.join(node.words)
        seen[name] = n = seen.get(name, 0) + 1
        assert (name, n) in sections, f'{node.at}: the event has no texts at "{name}"'
        texts, last = [], None
        for line in node.block:
            last, before = reader.speech(line, last), last
            assert last, f'{line.at}: expected a text'
            if last is not before:
                texts.append(last)
        originals = sections[name, n]
        assert len(texts) == len(originals), f'{node.at}: {len(texts)} texts, the event has {len(originals)} there'
        for a, b in zip(originals, texts):
            assert a.speaker == b.speaker, f'{b.where}: another character speaks in the event ({a.where})'
        out += zip(originals, texts)
    return out
