"""Lines of the .evt files as a tree, and the reusable scenes in them (src/data/events/lib.evt, or
the event's own file):

  scene <who> enters from right [<mood=neutral>] [to <place=center>] [together]:
      npc <who> <mood> off_right
      move <who> <place> 30 [together]

`expand` replaces a line that fits the head of a scene with its body; `fold` finds bodies in an
exported file and writes the line instead.  A head is words and <parameters>; a [group] may be left
out, with the default its parameter has.  In a body, a [group] is there only if the call has it.
`{who}` inside a text is the parameter too."""

import copy
import functools
import os
import re

from gxda import duels, paths

PATH = os.path.join(paths.DATA_DIR, 'events', 'lib.evt')
INDENT = '    '
RETURNS = 'returns'         # the scene a duel's result starts with
TOKEN = re.compile(r'\s*(?:(#.*)|"((?:\\"|[^"])*)"|(:)(?=\s|$)|([^\s":]+)|(.))')
PARAM = re.compile(r'<(\w+)(?:=([^>]*))?>')
MAX_DEPTH = 20


class Node:
    """A line: its words and "strings", what follows a colon on it, and the block below it."""
    def __init__(self, at, depth, words, colon=False, tail=(), gap=False):
        self.at, self.depth, self.words, self.colon, self.tail, self.gap = at, depth, words, colon, list(tail), gap
        self.block = []


def tree(src: str, where: str) -> list:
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
        node = Node(at, len(indent), words, colon, tail, gap)
        gap = False
        assert '\t' not in indent, f'{at}: indent with spaces'
        while stack and stack[-1].depth >= node.depth:
            stack.pop()
        siblings = stack[-1].block if stack else root
        assert not stack or (stack[-1].colon and not stack[-1].tail), f'{at}: unexpected indent'
        assert not siblings or siblings[0].depth == node.depth, f'{at}: the indent does not match the lines above'
        if not stack and words == ['end'] and root:
            root[-1].block.append(node)         # the end of an event or label stands below its name
            continue
        siblings.append(node)
        stack.append(node)
    return root


def groups(words: list, at: str) -> list:
    """[(words, whether they are a [group])]: every word outside of brackets is its own item."""
    out, group = [], None
    for w in words:
        if w[0] == '"':
            assert group is None, f'{at}: a text inside [ ]'
            out.append(([w], False))
            continue
        if w[0] == '[':
            assert group is None, f'{at}: [ inside [ ]'
            group, w = [], w[1:]
        if group is None:
            out.append(([w], False))
            continue
        group.append(w.removesuffix(']'))
        if w[-1] == ']':
            out.append((group, True))
            group = None
    assert group is None, f'{at}: "]" is missing'
    return out


class Scene:
    def __init__(self, node: Node):
        self.at, self.head, self.body = node.at, groups(node.words[1:], node.at), node.block
        assert node.colon and node.block, f'{node.at}: expected "scene <words>:" and a block'
        words = [w for g, _ in self.head for w in g]
        self.defaults = {m[1]: m[2] for w in words if (m := PARAM.fullmatch(w))}
        assert any(not PARAM.fullmatch(w) for g, o in self.head if not o for w in g), f'{node.at}: a scene needs a name'
        for g, optional in self.head:
            assert not optional or sum(bool(PARAM.fullmatch(w)) for w in g) <= 1, f'{node.at}: one parameter in each [ ]'

    def call(self, words: list) -> dict | None:
        """{parameter or word of a group: value} if the line is a call of this scene."""
        return next((got for i, got in _match(self.head, words) if i == len(words)), None)

    def line(self, got: dict) -> str | None:
        """The call that gives these values; None if it cannot be written."""
        out = []
        for g, optional in self.head:
            param = next((m[1] for w in g if (m := PARAM.fullmatch(w))), None)
            value = got.get(param or g[0])
            if optional and (value is None and self.defaults.get(param) is None or value == self.defaults.get(param)):
                if value is None or param:
                    continue
            if param and value is None:
                return None
            out += [value if PARAM.fullmatch(w) else w for w in g]
        return ' '.join(out) if self.call(out) is not None else None


def _match(head: list, words: list, i: int = 0, got: dict | None = None):
    """(words used, values) for every way the words can fit the items, longest groups first."""
    got = got or {}
    if not head:
        yield i, got
        return
    (g, optional), rest = head[0], head[1:]
    here = words[i:i + len(g)]
    new = dict(got)
    for pattern, w in zip(g, here):
        m = PARAM.fullmatch(pattern)
        if m:
            if new.setdefault(m[1], w) != w:
                break
        elif pattern != w:
            break
        elif optional:
            new[pattern] = w
    else:
        if len(here) == len(g):
            yield from _match(rest, words, i + len(g), new)
    if optional:
        yield from _match(rest, words, i, got)


def _filled(node: Node, got: dict, at: str) -> Node:
    def word(w):
        if w[0] == '"':
            return re.sub(r'\{(\w+)\}', lambda m: '{' + got[m[1]] + '}' if got.get(m[1]) else m[0], w)
        return PARAM.sub(lambda m: got[m[1]] if got.get(m[1]) else m[0], w)

    def fill(words):
        return [word(w) for g, optional in groups(words, node.at)
                if not optional or all(got.get(PARAM.sub(r'\1', w)) for w in g if PARAM.fullmatch(w) or len(g) == 1) for w in g]
    out = Node(at, node.depth, fill(node.words), node.colon, fill(node.tail), node.gap)
    out.block = [_filled(b, got, at) for b in node.block]
    return out


def expand(nodes: list, scenes: list, depth: int = 0) -> list:
    """The nodes with calls replaced by bodies."""
    out = []
    for node in nodes:
        called = next(((s, got) for s in scenes if (got := s.call(node.words)) is not None), None)
        if not called:
            node.block = expand(node.block, scenes, depth)
            out.append(node)
            continue
        assert depth < MAX_DEPTH, f'{node.at}: the scene calls itself'
        assert not node.colon and not node.block, f'{node.at}: a scene has no block'
        scene, got = called
        got = {k: v for k, v in scene.defaults.items() if v is not None} | got
        body = [_filled(copy.deepcopy(b), got, node.at) for b in scene.body]
        body[0].gap = node.gap
        out += expand(body, scenes, depth + 1)
    return out


@functools.cache
def library() -> tuple:
    """The scenes of lib.evt."""
    if not os.path.exists(PATH):
        return ()
    with open(PATH, encoding='utf-8') as f:
        nodes = tree(f.read(), os.path.relpath(PATH, paths.ROOT))
    for n in nodes:
        assert n.words[0] == 'scene', f'{n.at}: only scenes stand here'
    return tuple(map(Scene, nodes))


# ---- what a duel's result starts with

@functools.cache
def opponents() -> dict:
    """duel name -> its opponent, where one character is."""
    entries = duels.load()
    names = duels.names(entries)
    return {n: 'proctor' if 'exam' in entries[i] else entries[i].get('opponent') for i, n in names.items()}


def results(nodes: list) -> list:
    """[(node whose block a duel's result starts, the opponent or None)]: the blocks below a duel, and
    the labels that only duels lead to.  None: several opponents."""
    out, by_label, others = [], {}, set()

    def visit(node):
        jump = node.tail or node.words
        if jump[0] == 'jump':
            others.add(' '.join(jump[1:]))
        for b in node.block:
            if node.words[0] != 'duel':
                visit(b)
            elif b.tail[:1] == ['jump']:
                by_label.setdefault(' '.join(b.tail[1:]), set()).add(opponents().get(node.words[1]))
            else:
                if b.block:
                    out.append((b, opponents().get(node.words[1])))
                visit(b)
    for n in nodes:
        visit(n)
    for n in nodes:
        who = by_label.get(n.words[-1]) if n.words[0] == 'label' and n.words[-1] not in others else None
        if who:
            out.append((n, who.pop() if len(who) == 1 else None))
    return out


def explicit(node: Node, scenes) -> bool:
    """The block says itself who is there."""
    first = expand([copy.deepcopy(node.block[0])], scenes)[0].words if node.block[0].words[0][0] != '"' else []
    return first in (['stage'], ['no_return'])


def add_returns(nodes: list, scenes: list):
    """After a duel the screen is empty: a result starts with "<opponent> returns", unless it says
    otherwise."""
    if not any(s.call(['x', RETURNS]) is not None for s in scenes):
        return
    for node, who in results(nodes):
        first = node.block[0]
        if first.words == ['no_return']:
            node.block.pop(0)
        elif not explicit(node, scenes):
            assert who, f'{first.at}: say who returns after the duel ("<character> returns", or "no_return")'
            node.block.insert(0, Node(first.at, first.depth, [who, RETURNS]))


# ---- export

def _flat(nodes: list, depth: int = 0) -> list:
    return [row for n in nodes for row in [(depth, n), *_flat(n.block, depth + 1)]]


def fold(lines: list) -> list:
    """The lines of a file with the bodies of the library's scenes replaced by calls, and without the
    returns that `add_returns` puts back."""
    scenes = [(s, _flat(expand(copy.deepcopy(s.body), library()))) for s in library()]
    scenes = [(s, rows) for s, rows in scenes if not any(w[0] == '"' for _, n in rows for w in n.words + n.tail)]
    scenes.sort(key=lambda s: -len(s[1]))       # stable: then in the order of the file

    def words(i):
        return lines[i].replace(':', ' :').split() if '"' not in lines[i] else ['"']

    def depth(i):
        return (len(lines[i]) - len(lines[i].lstrip())) // len(INDENT)

    def fits(i, rows, base, got):
        """The values that make the rows these lines."""
        if not rows:
            return got
        (d, node), rest = rows[0], rows[1:]
        if i >= len(lines) or not lines[i].strip() or depth(i) != base + d:
            return None
        here = words(i)
        for used, new in _match(groups(node.words + [':'] * node.colon, node.at), here, 0, got):
            if used == len(here) and (found := fits(i + 1, rest, base, new)) is not None:
                return found
        return None
    out, i = [], 0
    while i < len(lines):
        if lines[i].strip():
            for scene, rows in scenes:
                end = i + len(rows)
                if rows[-1][0] and end < len(lines) and depth(end) > depth(i) and lines[end].strip():
                    continue
                got = fits(i, rows, depth(i), {})
                call = got is not None and scene.line(got)
                if call:
                    out.append(INDENT * depth(i) + call)
                    i = end
                    break
            else:
                out.append(lines[i])
                i += 1
        else:
            out.append(lines[i])
            i += 1
    nodes = tree('\n'.join(out), '')
    for node, who in results(nodes):
        first = node.block[0]
        n = int(first.at[1:]) - 1
        if first.words == [who, RETURNS]:
            out[n] = None
        elif not explicit(node, library()):
            out[n] = INDENT * (first.depth // len(INDENT)) + 'no_return\n' + out[n]
    return [ln for ln in out if ln is not None]
