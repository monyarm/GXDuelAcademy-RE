"""Mechanical C rewrites that move agbcc/old_agbcc output, for tools/lift.py's --levers hill-climb.

Ported from outmatch (harness/rom_levers.py and csource.py, MIT, (c) 2026 Simeon Armenchev), after decompdecomp's
agbcc guide: local declaration order and first use drive register allocation; narrow types add truncation shifts;
loop shape changes block layout; `if (a && b)` against a nested if; temporaries; casts on subexpressions;
`register`.  Every variant is only a candidate: the judge (instruction diff against the target) decides.
"""

from __future__ import annotations

import re

_MASK = re.compile(r'//[^\n]*|/\*.*?\*/|"(?:\\.|[^"\\\n])*"|\'(?:\\.|[^\'\\\n])*\'', re.S)


def _blank(text: str) -> str:
    """`text` with comments and literals replaced by spaces, positions preserved."""
    return _MASK.sub(lambda m: " " * len(m.group(0)), text)


def _skip_parens(masked: str, at: int) -> int:
    """Index just past the ')' balancing the '(' at `at`, or -1."""
    depth = 0
    for i in range(at, len(masked)):
        c = masked[i]
        if c == "(":
            depth += 1
        elif c == ")":
            depth -= 1
            if depth == 0:
                return i + 1
    return -1


DECL = re.compile(r"^(?P<ind>[ \t]+)(?P<reg>register\s+)?(?P<type>(?:const\s+)?(?:unsigned\s+|signed\s+)?\w+)"
                  r"(?P<ptr>\s+\**\s*|\s*\*+\s*)(?P<name>\w+)(?P<rest>\s*(?:=[^;]*)?;)\s*$")
NOT_TYPES = {"return", "goto", "break", "continue", "case", "else", "do"}
NARROW = ["u8", "s8", "u16", "s16"]
WIDE = ["int", "s32", "u32"]
CASTS = ["(s32)", "(u32)", "(u16)", "(s16)", "(u8)"]


def _decls(lines: list[str]) -> list[int]:
    out = []
    for i, ln in enumerate(lines):
        m = DECL.match(ln)
        if m and m.group("type").split()[-1] not in NOT_TYPES and "(" not in ln.split("=")[0]:
            out.append(i)
    return out


HELPERS = {"Self_s16"}     # functions the levers themselves prepend


def _body(src: str) -> tuple[str, str, str] | None:
    """(head up to and with '{', body, closing '}' and after) of the first function definition in `src`
    (the levers' own helper functions skipped)."""
    masked = _blank(src)
    for m in re.finditer(r"\)\s*\{", masked):
        op = _match_open_paren(masked, m.start())
        name = re.search(r"(\w+)\s*$", masked[:op]) if op >= 0 else None
        if name and name.group(1) in HELPERS:
            continue
        start, depth = m.end(), 1
        for i in range(start, len(masked)):
            depth += {"{": 1, "}": -1}.get(masked[i], 0)
            if depth == 0:
                return src[:start], src[start:i], src[i:]
        return None
    return None


def _match_open_paren(masked: str, close_at: int) -> int:
    """Index of the '(' that matches the ')' at CLOSE_AT, or -1."""
    depth = 0
    for i in range(close_at, -1, -1):
        if masked[i] == ")":
            depth += 1
        elif masked[i] == "(":
            depth -= 1
            if depth == 0:
                return i
    return -1


def _block_end(text: str, open_at: int) -> int:
    """Index of the '}' closing the '{' at open_at, or -1."""
    masked, depth = _blank(text), 0
    for i in range(open_at, len(masked)):
        depth += {"{": 1, "}": -1}.get(masked[i], 0)
        if depth == 0:
            return i
    return -1


def decl_order(lines: list[str]) -> list[list[str]]:
    """Each pair of adjacent local declarations swapped (allocation follows declaration order)."""
    d, out = _decls(lines), []
    for a, b in zip(d, d[1:]):
        if b == a + 1 and "=" not in lines[a] and "=" not in lines[b]:
            new = list(lines)
            new[a], new[b] = new[b], new[a]
            out.append(new)
    return out


def retype(lines: list[str]) -> list[list[str]]:
    """Each local's type widened (narrow types add truncation shifts) or narrowed."""
    out = []
    for i in _decls(lines):
        m = DECL.match(lines[i])
        t = m.group("type").split()[-1]
        if m.group("ptr").strip():
            continue
        for new_t in (WIDE if t in NARROW or t in ("char", "short") else NARROW if t in WIDE + ["unsigned", "long"] else []):
            new = list(lines)
            new[i] = lines[i][:m.start("type")] + new_t + lines[i][m.end("type"):]
            out.append(new)
    return out


def register(lines: list[str]) -> list[list[str]]:
    out = []
    for i in _decls(lines):
        m = DECL.match(lines[i])
        new = list(lines)
        new[i] = (lines[i].replace("register ", "", 1) if m.group("reg")
                  else lines[i][:m.start("type")] + "register " + lines[i][m.start("type"):])
        out.append(new)
    return out


def loops(body: str) -> list[str]:
    """for -> while, while -> guarded do/while (block layout differs)."""
    out, masked = [], _blank(body)
    for m in re.finditer(r"\bfor\s*\(", masked):
        close = _skip_parens(masked, m.end() - 1)
        parts = masked[m.end():close - 1].split(";")
        brace = masked.find("{", close)
        if close < 0 or len(parts) != 3 or brace < 0 or masked[close:brace].strip():
            continue
        end = _block_end(body, brace)
        inner = body[brace + 1:end]
        if end < 0 or re.search(r"\bcontinue\b", _blank(inner)):
            continue
        a, b, c = (body[m.end():close - 1].split(";") + ["", "", ""])[:3]
        init = f"{a.strip()};\n" if a.strip() else ""
        step = f"    {c.strip()};\n" if c.strip() else ""
        out.append(body[:m.start()] + init + f"while ({b.strip() or '1'}) {{" + inner + step + "}" + body[end + 1:])
    for m in re.finditer(r"\bwhile\s*\(", masked):
        if masked[:m.start()].rstrip().endswith("}"):  # the tail of a do/while
            continue
        close = _skip_parens(masked, m.end() - 1)
        brace = masked.find("{", close)
        if close < 0 or brace < 0 or masked[close:brace].strip():
            continue
        end = _block_end(body, brace)
        if end < 0 or re.search(r"\bcontinue\b", _blank(body[brace + 1:end])):
            continue
        cond = body[m.end():close - 1]
        out.append(body[:m.start()] + f"if ({cond}) {{ do {{" + body[brace + 1:end] + f"}} while ({cond}); }}"
                   + body[end + 1:])
    return out


def conditions(body: str) -> list[str]:
    """`if (a && b) {X}` -> `if (a) { if (b) {X} }` (no else), and back."""
    out, masked = [], _blank(body)
    for m in re.finditer(r"\bif\s*\(", masked):
        close = _skip_parens(masked, m.end() - 1)
        cond = masked[m.end():close - 1]
        depth, cut = 0, -1
        for i, ch in enumerate(cond):
            depth += {"(": 1, ")": -1}.get(ch, 0)
            if depth == 0 and cond[i:i + 2] == "&&":
                cut = i
                break
        brace = masked.find("{", close)
        if cut < 0 or brace < 0 or masked[close:brace].strip():
            continue
        end = _block_end(body, brace)
        if end < 0 or re.match(r"\s*else\b", masked[end + 1:]):
            continue
        real = body[m.end():close - 1]
        a, b = real[:cut].strip(), real[cut + 2:].strip()
        out.append(body[:m.start()] + f"if ({a}) {{ if ({b}) {{" + body[brace + 1:end] + "} }" + body[end + 1:])
    for m in re.finditer(r"\bif\s*\(([^()]*(?:\([^()]*\)[^()]*)*)\)\s*\{\s*if\s*\(([^()]*(?:\([^()]*\)[^()]*)*)\)\s*\{",
                         masked):
        outer = masked.find("{", m.start())
        end_o, inner_open = _block_end(body, outer), m.end() - 1
        end_i = _block_end(body, inner_open)
        if end_o < 0 or end_i < 0 or masked[end_i + 1:end_o].strip() or re.match(r"\s*else\b", masked[end_o + 1:]):
            continue
        out.append(body[:m.start()] + f"if (({m.group(1)}) && ({m.group(2)})) {{" + body[inner_open + 1:end_i] + "}"
                   + body[end_o + 1:])
    return out


def goto_loops(body: str) -> list[str]:
    """while/do-while loops as goto loops: no loop notes, so loop.c leaves the counter alone
    and its refs stay low; global-alloc may then give it a callee-saved register instead
    of spilling it around calls (gba-matching-decomp matching_tips T303)."""
    out, masked = [], _blank(body)
    for k, m in enumerate(re.finditer(r"\bwhile\s*\(", masked)):
        tail_of_do = masked[:m.start()].rstrip().endswith("}")
        close = _skip_parens(masked, m.end() - 1)
        if close < 0:
            continue
        cond = body[m.end():close - 1]
        if tail_of_do:      # do { B } while (c);  ->  top: B if (c) goto top;
            end = masked[:m.start()].rstrip()
            open_at = _match_open(masked, len(end) - 1)
            do_at = masked[:open_at].rstrip()
            semi = masked.find(";", close)
            if open_at < 0 or not do_at.endswith("do") or semi < 0 or masked[close:semi].strip():
                continue
            inner = body[open_at + 1:len(end) - 1]
            if re.search(r"\b(break|continue)\b", _blank(inner)):
                continue
            out.append(body[:len(do_at) - 2] + f"lv_top{k}:\n{{" + inner + f"}}\nif ({cond}) goto lv_top{k};"
                       + body[semi + 1:])
            continue
        brace = masked.find("{", close)
        if brace < 0 or masked[close:brace].strip():
            continue
        end = _block_end(body, brace)
        inner = body[brace + 1:end]
        if end < 0 or re.search(r"\b(break|continue)\b", _blank(inner)):
            continue
        out.append(body[:m.start()] + f"lv_top{k}:\nif (!({cond})) goto lv_end{k};\n{{" + inner
                   + f"}}\ngoto lv_top{k};\nlv_end{k}:;" + body[end + 1:])
    return out


def _match_open(masked: str, close_at: int) -> int:
    """Index of the '{' that matches the '}' at CLOSE_AT, or -1."""
    depth = 0
    for i in range(close_at, -1, -1):
        if masked[i] == "}":
            depth += 1
        elif masked[i] == "{":
            depth -= 1
            if depth == 0:
                return i
    return -1


def const_sets(body: str) -> list[str]:
    """`x = K;` wrapped in `do { x = K; } while (0);`: a single-set constant pseudo gets its
    live length doubled and loses global-alloc; the loop weights its refs so the constant
    stays in a callee-saved register across calls (gba-matching-decomp matching_tips T347)."""
    out = []
    for m in re.finditer(r"^([ \t]*)(\w+\s*=(?!=)\s*(?:0x[0-9A-Fa-f]+|-?\d+)\s*;)", body, re.M):
        out.append(body[:m.start(2)] + f"do {{ {m.group(2)} }} while (0);" + body[m.end(2):])
    return out


def init_near_loop(body: str) -> list[str]:
    """Move a counter's `v = K;` from earlier in the function to just before the loop that
    tests it: the pseudo's birth point changes allocation order (matching_tips T336)."""
    out = []
    for m in re.finditer(r"^[ \t]*(\w+)\s*=(?!=)\s*[^;=]+;[ \t]*\n", body, re.M):
        v = m.group(1)
        rest = body[m.end():]
        loop = re.search(r"^[ \t]*(?:while\s*\([^\n]*\b%s\b|do\s*\{)" % re.escape(v), rest, re.M)
        if not loop or loop.start() == 0 or re.search(r"\b%s\b" % re.escape(v), _blank(rest[:loop.start()])):
            continue
        out.append(body[:m.start()] + rest[:loop.start()] + m.group(0) + rest[loop.start():])
    return out


def temps(body: str) -> list[str]:
    """Drop a temporary that is only returned; return a ternary as if/return and back."""
    out = []
    for m in re.finditer(r"^([ \t]*)(?:[\w\s\*]*?\s)?(\w+)\s*=(?!=)\s*([^;]+);\s*\n\s*return\s+\2\s*;", body, re.M):
        out.append(body[:m.start()] + f"{m.group(1)}return {m.group(3).strip()};" + body[m.end():])
    for m in re.finditer(r"if\s*\(([^;{}]+)\)\s*return\s+([^;]+);\s*\n(\s*)return\s+([^;]+);", body):
        out.append(body[:m.start()] + f"return ({m.group(1)}) ? ({m.group(2)}) : ({m.group(4)});" + body[m.end():])
    for m in re.finditer(r"return\s+\(?([^;?]+?)\)?\s*\?\s*\(?([^;:]+?)\)?\s*:\s*\(?([^;]+?)\)?\s*;", body):
        out.append(body[:m.start()] + f"if ({m.group(1)}) return {m.group(2)};\n    return {m.group(3)};" + body[m.end():])
    return out


def casts(body: str) -> list[str]:
    """A cast on an assignment's right-hand side (changes when truncation happens)."""
    out = []
    for m in re.finditer(r"(?<![=!<>+\-*/&|^])=(?!=)\s*([^;]+);", body):
        rhs = m.group(1)
        if rhs.lstrip().startswith("("):
            continue
        for c in CASTS:
            out.append(body[:m.start(1)] + f"{c}({rhs})" + body[m.end(1):])
    return out




# ---------------------------------------------------------------------------------------------
# A small C expression tokenizer, for the levers that must not change the meaning: they look at
# operator precedence, side effects and the identifiers a statement touches.

_OPS = sorted(["<<=", ">>=", "->", "++", "--", "<<", ">>", "<=", ">=", "==", "!=", "&&", "||", "+=", "-=",
               "*=", "/=", "%=", "&=", "|=", "^=", "+", "-", "*", "/", "%", "<", ">", "&", "|", "^", "=", "?",
               ":", ",", "!", "~", "(", ")", "[", "]", "{", "}", ";", "."], key=len, reverse=True)
_TOK = re.compile(r"\s*(?:(?P<num>0[xX][0-9A-Fa-f]+[uUlL]*|\d+[uUlL]*)|(?P<id>[A-Za-z_]\w*)|(?P<op>"
                  + "|".join(map(re.escape, _OPS)) + "))")
TYPE_WORDS = {"u8", "s8", "u16", "s16", "u32", "s32", "u64", "s64", "vu8", "vu16", "vu32", "vs8", "vs16", "vs32",
              "int", "char", "short", "long", "unsigned", "signed", "void", "const", "volatile", "struct", "union",
              "bool8", "bool16", "bool32", "register"}
KEYWORDS = {"return", "if", "else", "while", "for", "do", "switch", "case", "default", "break", "continue",
            "goto", "sizeof", "asm", "__asm__"}
ASSIGN_OPS = {"=", "+=", "-=", "*=", "/=", "%=", "&=", "|=", "^=", "<<=", ">>="}
PREC = {"*": 13, "/": 13, "%": 13, "+": 12, "-": 12, "<<": 11, ">>": 11, "<": 10, "<=": 10, ">": 10, ">=": 10,
        "==": 9, "!=": 9, "&": 8, "^": 7, "|": 6, "&&": 5, "||": 4, "?": 3, ":": 3, ",": 1,
        **{a: 2 for a in ASSIGN_OPS}}
CMP_FLIP = {"<": ">", ">": "<", "<=": ">=", ">=": "<=", "==": "==", "!=": "!="}
CMP_NEG = {"<": ">=", ">=": "<", ">": "<=", "<=": ">", "==": "!=", "!=": "=="}


class Tok:
    __slots__ = ("kind", "text", "start", "end", "depth", "binary")

    def __init__(self, kind, text, start, end):
        self.kind, self.text, self.start, self.end, self.depth, self.binary = kind, text, start, end, 0, False

    def __repr__(self):
        return f"{self.text}@{self.start}"


def _tokens(text: str) -> list[Tok] | None:
    """Tokens of TEXT (comments and literals blanked first: a literal leaves no token), each with
    its paren/bracket depth and, for + - * &, whether it is the binary operator.  None when
    something is not C we understand."""
    masked, out, pos = _blank(text), [], 0
    while pos < len(masked):
        m = _TOK.match(masked, pos)
        if not m or m.end() == pos:
            if masked[pos:].strip():
                return None
            break
        kind = m.lastgroup
        out.append(Tok(kind, m.group(kind), m.start(kind), m.end()))
        pos = m.end()
    depth, opens = 0, []
    for k, tk in enumerate(out):
        if tk.text in ("(", "["):
            tk.depth = depth
            opens.append(k)
            depth += 1
            continue
        if tk.text in (")", "]"):
            depth -= 1
            tk.depth = depth
            if depth < 0:
                return None
            o = opens.pop()
            inner = out[o + 1:k]
            # a cast's ')' is followed by an operand, not an operator
            tk.kind = "cast" if (tk.text == ")" and inner and all(
                x.text in TYPE_WORDS or x.text == "*" or (x.kind == "id" and j and inner[j - 1].text in ("struct", "union"))
                for j, x in enumerate(inner)) and inner[0].text in TYPE_WORDS) else "close"
            continue
        tk.depth = depth
        if tk.kind == "op" and tk.text in ("+", "-", "*", "&"):
            prev = out[k - 1] if k else None
            tk.binary = bool(prev) and (prev.kind in ("num", "close") or (prev.kind == "id" and prev.text not in KEYWORDS)
                                        or prev.text in ("++", "--"))
        elif tk.kind == "op":
            tk.binary = tk.text in PREC
    return out if depth == 0 else None


def _is_call(toks: list[Tok], k: int) -> bool:
    """TOKS[k] is an identifier being called."""
    tk = toks[k]
    return (tk.kind == "id" and tk.text not in TYPE_WORDS and tk.text not in ("sizeof", "if", "while", "for", "switch",
                                                                              "return")
            and k + 1 < len(toks) and toks[k + 1].text == "(")


def _pure(expr: str) -> bool:
    """EXPR has no side effects we can see: no assignment, ++/--, call, asm or volatile access."""
    toks = _tokens(expr)
    if toks is None:
        return False
    for k, tk in enumerate(toks):
        if tk.text in ASSIGN_OPS or tk.text in ("++", "--", "asm", "__asm__", "volatile") or _is_call(toks, k):
            return False
        if tk.kind == "id" and (tk.text.startswith("REG_") or tk.text.startswith("vu") or tk.text.startswith("vs")):
            return False
    return True


def _ids(expr: str) -> set[str]:
    toks = _tokens(expr) or []
    return {t.text for t in toks if t.kind == "id" and t.text not in TYPE_WORDS and t.text not in KEYWORDS}


def _top_ops(toks: list[Tok]) -> list[int]:
    """Indices of the binary operators at depth 0."""
    return [k for k, t in enumerate(toks) if t.depth == 0 and t.kind == "op" and t.binary]


def _var_types(head: str, body: str) -> dict:
    """Name -> type of the scalar (non-pointer) parameters and locals."""
    out = {}
    params = re.search(r"\(([^()]*)\)\s*\{?\s*$", _blank(head))
    if params:
        for p in params.group(1).split(","):
            m = re.match(r"\s*(?:const\s+)?((?:unsigned\s+|signed\s+)?\w+)\s+(\w+)\s*$", p)
            if m:
                out[m.group(2)] = m.group(1)
    for ln in body.split("\n"):
        m = DECL.match(ln)
        if m and not m.group("ptr").strip() and m.group("type").split()[-1] not in NOT_TYPES:
            out[m.group("name")] = m.group("type").split()[-1]
    return out


def _locals(head: str, body: str) -> set[str]:
    """Parameters and locals (pointers too) whose address is never taken."""
    names = set()
    params = re.search(r"\(([^()]*)\)\s*\{?\s*$", _blank(head))
    if params:
        names |= {m.group(1) for p in params.group(1).split(",") for m in [re.search(r"(\w+)\s*$", p)] if m}
    for ln in body.split("\n"):
        m = DECL.match(ln)
        if m and m.group("type").split()[-1] not in NOT_TYPES:
            names.add(m.group("name"))
    taken = set(re.findall(r"&\s*(\w+)", _blank(body)))
    return names - taken - TYPE_WORDS


def _with_decls(text: str, decls: list[str]) -> str:
    """TEXT with the lines DECLS (not already there) inserted just before its function."""
    new = [d for d in dict.fromkeys(decls) if d not in text]
    if not new:
        return text
    parts = _body(text)
    head = parts[0] if parts else text
    masked = _blank(head)
    op = masked.rfind("(")
    cut = max(masked.rfind(";", 0, op), masked.rfind("}", 0, op))
    at = cut + 1 if cut >= 0 else 0
    at = text.find("\n", at) + 1 if cut >= 0 and text.find("\n", at) >= 0 else at
    return text[:at] + "".join(d + "\n" for d in new) + text[at:]


def _cond_spans(body: str) -> list[tuple[int, int]]:
    """(start, end) of the conditions of `if (...)` and `while (...)`."""
    masked, out = _blank(body), []
    for m in re.finditer(r"\b(?:if|while)\s*\(", masked):
        close = _skip_parens(masked, m.end() - 1)
        if close > 0:
            out.append((m.end(), close - 1))
    return out


def _const_value(text: str) -> int | None:
    """The value of an integer constant expression TEXT, None when it is not one."""
    import ast
    s = re.sub(r"(0[xX][0-9A-Fa-f]+|\d+)[uUlL]+", r"\1", text.strip())
    if not s or not re.fullmatch(r"[\s\dxXa-fA-F()+\-*<>]+", s):
        return None
    try:
        node = ast.parse(s, mode="eval").body
    except SyntaxError:
        return None

    def ev(n):
        if isinstance(n, ast.Constant) and isinstance(n.value, int):
            return n.value
        if isinstance(n, ast.UnaryOp) and isinstance(n.op, ast.USub):
            return -ev(n.operand)
        if isinstance(n, ast.BinOp) and isinstance(n.op, (ast.Add, ast.Sub, ast.Mult, ast.LShift, ast.RShift)):
            a, b = ev(n.left), ev(n.right)
            return {ast.Add: a + b, ast.Sub: a - b, ast.Mult: a * b}.get(type(n.op)) if not isinstance(
                n.op, (ast.LShift, ast.RShift)) else (a << b if isinstance(n.op, ast.LShift) else a >> b)
        raise ValueError
    try:
        return ev(node)
    except (ValueError, TypeError):
        return None


# ---------------------------------------------------------------------------------------------
# split_base / int_to_sym: agbcc folds `&X + K` into one pool word (`.word K ; X`) whenever the C
# takes the object's address through a cast; the original code indexed the declared object, so
# it loads X and K apart (`ldr r0,=X; ldr r1,=K; adds` or `[r0,#K]`).  An alias of the object
# with the access's element type (`extern u16 X__u16[] asm("X");`) gives the same access as an
# ARRAY_REF, which agbcc does not fold.

SIZES = {"u8": 1, "s8": 1, "vu8": 1, "u16": 2, "s16": 2, "vu16": 2, "u32": 4, "s32": 4, "vu32": 4, "int": 4,
         "void*": 4}
_CAST = r"\(\s*(?P<t>void\s*\*|struct\s+\w+|[A-Za-z_]\w*)\s*\*\s*\)"
_BASE = re.compile(r"\(\s*(?:u32|s32|int)\s*\)\s*(?:&\s*(\w+)|(\w+)__u8)\s*$")


def _norm_type(t: str) -> str:
    return re.sub(r"\s+", "", t) if t.startswith("void") else re.sub(r"\s+", " ", t)


def _alias(sym: str, t: str) -> tuple[str, str]:
    """(name, declaration) of SYM's alias array with element type T."""
    if t == "void*":
        return f"{sym}__vp", f'extern void *{sym}__vp[] asm("{sym}");'
    if t.startswith("struct "):
        return f"{sym}__{t[7:]}", f'extern {t} {sym}__{t[7:]}[] asm("{sym}");'
    return f"{sym}__{t}", f'extern {t} {sym}__{t}[] asm("{sym}");'


@__import__("functools").lru_cache(maxsize=None)
def _macro_names() -> frozenset:
    """Names gba.h defines as macros (hardware addresses, not linkable symbols)."""
    from gxda import paths
    import os
    try:
        with open(os.path.join(paths.INCLUDE_DIR, "gba", "gba.h")) as f:
            return frozenset(re.findall(r"^#define\s+(\w+)", f.read(), re.M))
    except OSError:
        return frozenset()


def _sym_ok(sym: str) -> bool:
    if sym in _macro_names():
        return False
    return not _symbols() or sym in _symbol_names()


@__import__("functools").lru_cache(maxsize=None)
def _symbol_names() -> frozenset:
    return frozenset(n for names in _symbol_table().values() for n in names)


def _addr_terms(content: str):
    """(sym, K, [other terms]) of an address sum `(u32)&SYM + K + ...` (K summed from the constant
    terms), or None when CONTENT is not such a sum."""
    toks = _tokens(content)
    if not toks:
        return None
    tops = _top_ops(toks)
    if any(PREC[toks[k].text] < 12 or toks[k].text == "-" for k in tops):
        return None
    cuts = [-1] + [k for k in tops if toks[k].text == "+"] + [len(toks)]
    sym, k, others = None, 0, []   # others: the non-constant terms, None where the constant goes
    for a, b in zip(cuts, cuts[1:]):
        s = content[toks[a].end if a >= 0 else 0:toks[b].start if b < len(toks) else len(content)].strip()
        base = _BASE.match(s)
        v = _const_value(s)
        if base and sym is None:
            sym = base.group(1) or base.group(2)
        elif v is not None:
            if None not in others:
                others.append(None)
            k += v
        else:
            others.append(s)
    return (sym, k, others) if sym else None


def _scaled(term: str, size: int) -> str | None:
    """TERM / SIZE when TERM is visibly a multiple of SIZE (`x << n`, `x * N`, `N * x`), else None."""
    if size == 1:
        return term
    s = term.strip()
    while s.startswith("(") and _skip_parens(_blank(s), 0) == len(s):
        s = s[1:-1].strip()
    toks = _tokens(s)
    if not toks:
        return None
    tops = _top_ops(toks)
    if len(tops) != 1:
        return None
    op = toks[tops[0]]
    left, right = s[:op.start].strip(), s[op.end:].strip()
    shift = size.bit_length() - 1
    if op.text == "<<":
        n = _const_value(right)
        if n is None or n < shift:
            return None
        return left if n == shift else f"({left} << {n - shift})"
    if op.text == "*":
        for x, c in ((left, right), (right, left)):
            n = _const_value(c)
            if n is not None and n % size == 0:
                return x if n == size else f"({x} * {n // size})"
    return None


def _stride(term: str):
    """(x, N) of a top-level product `x * N` / `N * x`, else None."""
    s = term.strip()
    toks = _tokens(s)
    if not toks:
        return None
    tops = _top_ops(toks)
    if len(tops) != 1 or toks[tops[0]].text != "*":
        return None
    left, right = s[:toks[tops[0]].start].strip(), s[toks[tops[0]].end:].strip()
    for x, c in ((left, right), (right, left)):
        n = _const_value(c)
        if n is not None and n > 0:
            return x, n
    return None


def _index_forms(sym: str, t: str, k: int, others: list[str]) -> list[tuple[str, list[str]]]:
    """(replacement lvalue, declarations) of `*(T *)((u32)&SYM + K + others)`, best guess first."""
    if t not in SIZES and not t.startswith("struct "):
        return []
    size = SIZES.get(t)
    order, others = others, [o for o in others if o is not None]
    out = []
    if size and k % size == 0:
        scaled = [None if o is None else _scaled(o, size) for o in order]
        if all(s is not None for s, o in zip(scaled, order) if o is not None):
            name, decl = _alias(sym, t)
            idx = " + ".join(str(k // size) if o is None else s for s, o in zip(scaled, order)
                             if o is not None or k or not others)
            out.append((f"{name}[{idx or 0}]", [decl]))
    if size and len(others) == 1:
        st = _stride(others[0])
        if st and 0 <= k and k + size <= st[1] and k % size == 0 and st[1] % size == 0:
            x, n = st
            tag = f"{sym}__s{k}_{n}"
            fields = (f"u8 pad[{k}]; " if k else "") + f"{'void *' if t == 'void*' else t + ' '}f; " + (
                f"u8 pad2[{n - k - size}]; " if n - k - size else "")
            decl = f'struct {tag} {{ {fields}}}; extern struct {tag} {tag}[] asm("{sym}");'
            out.append((f"{tag}[{x}].f", [decl]))
    return out


def _split_sites(body: str):
    """(start, end, [(replacement, decls)]) of each folded-address access in BODY."""
    masked, sites = _blank(body), []
    for m in re.finditer(r"\*\s*" + _CAST + r"\s*\(", masked):
        prev = masked[:m.start()].rstrip()[-1:]
        if prev and (prev.isalnum() or prev in "_)]"):
            continue                    # a multiplication, not a dereference
        open_at = m.end() - 1
        close = _skip_parens(masked, open_at)
        if close < 0:
            continue
        parsed = _addr_terms(body[open_at + 1:close - 1])
        t = _norm_type(m.group("t"))
        if not parsed or not _sym_ok(parsed[0]):
            continue
        forms = _index_forms(parsed[0], t, parsed[1], parsed[2])
        if forms:
            sites.append((m.start(), close, forms))
    for m in re.finditer(r"\(\s*" + _CAST + r"\s*&\s*(?P<sym>\w+)\s*\)\s*\[", masked):
        t, sym = _norm_type(m.group("t")), m.group("sym")
        if (t in SIZES or t.startswith("struct ")) and _sym_ok(sym):
            name, decl = _alias(sym, t)
            sites.append((m.start(), m.end(), [(name + "[", [decl])]))
    return sorted(sites)


def _apply_sites(text: str, finder, pick=0) -> tuple[str, list[str]]:
    """TEXT with every site FINDER reports rewritten (alternative PICK where there is one)."""
    decls = []
    for _ in range(64):
        sites = finder(text)
        if not sites:
            break
        start, end, forms = sites[0]
        rep, d = forms[min(pick, len(forms) - 1)]
        text = text[:start] + rep + text[end:]
        decls += d
    return text, decls


def _pointer_locals(body: str) -> list[tuple[str, list[str]]]:
    """`p = (T *)((u32)&X + K);` for a pointer local P: P's uses rewritten as X__T[K/sz (+ c)] —
    when P never changes, or when it steps one element per iteration together with a counter
    C that starts at 0 (asmlift's form of a strength-reduced `X__T[K/sz + c]` loop)."""
    out, masked = [], _blank(body)
    for m in re.finditer(r"^([ \t]*)(\w+)\s*=\s*" + _CAST + r"\s*(\(.*\))\s*;[ \t]*\n", masked, re.M):
        p, t = m.group(2), _norm_type(m.group("t"))
        close = _skip_parens(masked, m.start(4))
        if t not in SIZES or close != m.end(4):
            continue
        parsed = _addr_terms(body[m.start(4) + 1:m.end(4) - 1])
        size = SIZES[t]
        if not parsed or any(parsed[2]) or parsed[1] % size or not _sym_ok(parsed[0]):
            continue
        name, decl = _alias(parsed[0], t)
        base = parsed[1] // size
        out.append((body[:m.start(2)] + f"{p} = &{name}[{base}];" + body[m.end() - 1:], [decl]))
        uses, incs, bad = [], [], False
        decl_re = re.compile(r"^[ \t]*(?:register\s+)?(?:const\s+)?\w+\s*\*\s*%s\s*;" % re.escape(p))
        for u in re.finditer(r"\b%s\b" % re.escape(p), masked):
            if m.start() <= u.start() < m.end():
                continue
            ls = masked.rfind("\n", 0, u.start()) + 1
            le = masked.find("\n", u.start())
            line = masked[ls:le if le >= 0 else len(masked)]
            if decl_re.match(line):
                continue
            if re.fullmatch(r"\s*(?:%s\s*=\s*%s\s*\+\s*1|%s\s*\+\+|\+\+\s*%s|%s\s*\+=\s*1)\s*;\s*" % ((re.escape(p),) * 5),
                            line):
                if (ls, le + 1) not in incs:
                    incs.append((ls, le + 1))
                continue
            before = masked[:u.start()].rstrip()
            after = masked[u.end():].lstrip()
            if after.startswith("["):
                uses.append(("idx", u.start(), u.end()))
            elif before.endswith("*") and not after.startswith(("++", "--", "->")) and \
                    not re.search(r"[\w)\]]\s*\*$", before):
                uses.append(("deref", masked.rfind("*", 0, u.start()), u.end()))
            else:
                bad = True
        if bad or not uses:
            continue

        def rewrite(idx_expr):
            text = body
            for kind, a, b in sorted(uses, key=lambda x: -x[1]):
                if kind == "deref":
                    text = text[:a] + f"{name}[{idx_expr}]" + text[b:]
                else:
                    br = _blank(text).find("[", b)
                    text = text[:a] + name + f"[{idx_expr} + " + text[br + 1:]
            return text
        if any(u[1] < m.start() for u in uses):
            continue
        if not incs:
            new = rewrite(str(base))      # uses follow the init, so its position holds
            out.append((new[:m.start()] + new[m.end():], [decl]))
            continue
        counter = _walk_counter(body, masked, m, incs[0], uses) if len(incs) == 1 else None
        if counter is None:
            continue
        a, b = incs[0]
        new = rewrite(f"{base} + {counter}" if base else counter)
        shift = len(new) - len(body)      # every use lies before the step
        new = new[:a + shift] + new[b + shift:]
        out.append((new[:m.start()] + new[m.end():], [decl]))
    return out


def _enclosing_open(masked: str, at: int) -> int:
    """Index of the innermost '{' whose block contains AT, or -1."""
    depth = 0
    for i in range(at, -1, -1):
        if masked[i] == "}":
            depth += 1
        elif masked[i] == "{":
            if depth == 0:
                return i
            depth -= 1
    return -1


def _walk_counter(body: str, masked: str, init, inc, uses) -> str | None:
    """The counter C of the loop around INC (P's step) when P[0] there is always X[base + C]:
    a do/while or while block that also steps C by one at its top level, after every use of P;
    C a 32-bit local set to 0 once before the loop, in the same block as P's init."""
    a, b = inc
    open_at = _enclosing_open(masked, a)
    while open_at >= 0:
        lead = masked[:open_at].rstrip()
        if lead.endswith("do") or re.search(r"\bwhile\s*\(.*\)$", lead.split("\n")[-1]):
            break
        if _block_end(body, open_at) < b:
            return None
        open_at = _enclosing_open(masked, open_at - 1) if open_at else -1
    if open_at < 0:
        return None
    end = _block_end(body, open_at)
    block = masked[open_at + 1:end]
    if re.search(r"\b(?:continue|break|goto|return)\b|^\s*\w+\s*:(?!:)", block, re.M):
        return None
    # P's step must be at the loop block's top level
    if masked[open_at + 1:a].count("{") != masked[open_at + 1:a].count("}"):
        return None
    if any(not (open_at < u[1] < a) for u in uses):
        return None
    types = _var_types("", body)
    for c in re.finditer(r"^[ \t]*(\w+)\s*(?:=\s*\1\s*\+\s*1|\+\+|\+=\s*1)\s*;", block, re.M):
        name = c.group(1)
        c_at = open_at + 1 + c.start()
        if name == init.group(2) or types.get(name) not in ("u32", "s32", "int", "unsigned"):
            continue
        if masked[open_at + 1:c_at].count("{") != masked[open_at + 1:c_at].count("}"):
            continue
        if any(u[1] > c_at for u in uses) or re.search(r"\b%s\b" % name, masked[open_at + 1:c_at]) and \
                re.search(r"\b%s\s*(?:=(?!=)|\+\+|--|[-+*/&|^]=)" % name, masked[open_at + 1:c_at]):
            continue
        sets = [s for s in re.finditer(r"\b%s\s*(?:=(?!=)|\+\+|--|(?:<<|>>|[-+*/%%&|^])=)" % name, masked)
                if not (open_at < s.start() < end)]
        if len(sets) != 1 or not re.match(r"%s\s*=\s*0\s*;" % name, masked[sets[0].start():]):
            continue
        loop_start = masked.rfind("\n", 0, open_at) + 1
        first = min(sets[0].start(), init.start())
        last = max(sets[0].start(), init.start())
        between = masked[first:loop_start]
        if last > loop_start or between.count("{") != between.count("}") or \
                re.search(r"^\s*\w+\s*:(?!:)", between, re.M):
            continue
        if re.search(r"\b(?:%s|%s)\s*(?:=(?!=)|\+\+|--)" % (name, init.group(2)), masked[last:loop_start].split(";", 1)[-1]):
            continue
        return name
    return None


def split_base(head: str, body: str, tail: str) -> list[str]:
    """Casted-address accesses `*(T *)((u32)&X + K)`, `((T *)&X)[i]`, pointer locals set to one,
    as indexes into an alias of X: one variant per site, all sites, all sites with the per-element
    struct form where an access has a stride (`X__sK_N[i].f`)."""
    out = []
    for start, end, forms in _split_sites(body):
        for rep, decls in forms:
            out.append(_with_decls(head + body[:start] + rep + body[end:] + tail, decls))
    if out:
        for pick in (0, 1):
            new, decls = _apply_sites(body, _split_sites, pick)
            out.append(_with_decls(head + new + tail, decls))
    for new, decls in _pointer_locals(body):
        out.append(_with_decls(head + new + tail, decls))
    return out


@__import__("functools").lru_cache(maxsize=None)
def _symbol_table() -> dict:
    """Address -> names of tmp/rebuilt.elf's symbols plus the RAM equates of src/asm/const.inc."""
    import os
    import subprocess
    from gxda import paths
    table = {}
    elf = os.path.join(paths.ROOT, "tmp", "rebuilt.elf")
    if os.path.exists(elf):
        try:
            nm = subprocess.run(["arm-none-eabi-nm", elf], capture_output=True, text=True).stdout
        except OSError:
            nm = ""
        for ln in nm.splitlines():
            f = ln.split()
            if len(f) == 3 and re.fullmatch(r"\w+", f[2]) and not f[2].startswith((".", "$")):
                table.setdefault(int(f[0], 16), []).append(f[2])
    try:
        for m in re.finditer(r"^\s*\.equ\s+(\w+)\s*,\s*(0x0[23][0-9A-Fa-f]{6})\b", open(
                os.path.join(paths.ASM_DIR, "const.inc")).read(), re.M):
            table.setdefault(int(m.group(2), 16), []).append(m.group(1))
    except OSError:
        pass
    return table


@__import__("functools").lru_cache(maxsize=None)
def _symbols() -> tuple:
    """Sorted (address, name) of the RAM and ROM symbols, a named one preferred where several
    share an address; empty when there is no build."""
    out = []
    table = _symbol_table()
    for a, names in table.items():
        if 0x02000000 <= a < 0x04000000 or 0x08000000 <= a < 0x0A000000:
            names = sorted(set(names), key=lambda n: (n.startswith(("UnkRam_", "F_", "_F_")), n))
            out.append((a, names[0]))
    return tuple(sorted(out))


def _resolve(addr: int) -> list[tuple[str, int]]:
    """(symbol, offset) choices for ADDR: the nearest symbol at or below it, and the nearest named
    one (not an UnkRam_ placeholder) when that is another."""
    import bisect
    table = _symbols()
    i = bisect.bisect_right(table, (addr, "￿")) - 1
    out = []
    if i >= 0 and addr - table[i][0] < 0x20000:
        out.append((table[i][1], addr - table[i][0]))
        j = i
        while j >= 0 and table[j][1].startswith("UnkRam_"):
            j -= 1
        if j != i and j >= 0 and addr - table[j][0] < 0x10000:
            out.append((table[j][1], addr - table[j][0]))
    return out


def int_to_sym(head: str, body: str, tail: str) -> list[str]:
    """m2c's integer addresses `(T *)0x0202816A` as `(T *)(SYM__u8 + off)` (a symbol_ref keeps
    its base live where a CONST_INT is rematerialised), and `*(T *)0x...` and
    `M2C_FIELD((void *)0x..., T *, off)` directly as SYM__T[i] (split_base's form)."""
    masked = _blank(body)
    sites = []      # (start, end, [(replacement, decls)])
    for m in re.finditer(r"(?P<deref>\*\s*)?\((?P<cast>[^()]*?\*)\s*\)\s*(?P<a>0[xX]0[2389][0-9A-Fa-f]{6})\b", masked):
        choices = _resolve(int(m.group("a"), 16))
        prev = masked[:m.start()].rstrip()[-1:]
        deref = bool(m.group("deref")) and not (prev and (prev.isalnum() or prev in "_)]"))
        ct = re.fullmatch(r"\s*(void\s*\*|[A-Za-z_]\w*)\s*\*\s*", m.group("cast"))
        forms, star = [], (m.group("deref") or "")
        for sym, off in choices:
            name, decl = _alias(sym, "u8")
            cast = m.group("cast").strip()
            forms.append((star + (f"({cast})({name} + {off})" if off else f"({cast}){name}"), [decl]))
            if deref and ct:
                tt = _norm_type(ct.group(1))
                if tt in SIZES and off % SIZES[tt] == 0:
                    n2, d2 = _alias(sym, tt)
                    forms.insert(len(forms) - 1, (f"{n2}[{off // SIZES[tt]}]", [d2]))
        if forms:
            sites.append((m.start(), m.end(), forms))
    for m in re.finditer(r"M2C_FIELD\(\s*\(void\s*\*\)\s*(0[xX]0[2389][0-9A-Fa-f]{6})\s*,\s*(void\s*\*|\w+)\s*\*\s*,"
                         r"\s*(0[xX][0-9A-Fa-f]+|\d+)\s*\)", masked):
        tt = _norm_type(m.group(2))
        forms = []
        for sym, off in _resolve(int(m.group(1), 16)):
            off += int(m.group(3), 0)
            if tt in SIZES and off % SIZES[tt] == 0:
                n2, d2 = _alias(sym, tt)
                forms.append((f"{n2}[{off // SIZES[tt]}]", [d2]))
        if forms:
            sites.append((m.start(), m.end(), forms))
    sites.sort(key=lambda s: (s[0], -s[1]))
    out = []
    for start, end, forms in sites:
        for rep, decls in forms:
            out.append(_with_decls(head + body[:start] + rep + body[end:] + tail, decls))
    for pick in (0, -1):        # every site: index forms first, or the plain symbol
        chosen, last = [], -1
        for s in sites:
            if s[0] >= last:
                chosen.append(s)
                last = s[1]
        text, decls = body, []
        for start, end, forms in reversed(chosen):
            rep, d = forms[pick]
            text = text[:start] + rep + text[end:]
            decls += d
        if len(chosen) > 1:
            out.append(_with_decls(head + text + tail, decls))
    return out


# ---------------------------------------------------------------------------------------------
# Statement-shape levers.  Each parses only what it is sure of and leaves the rest alone.

_SIMPLE_LV = re.compile(r"^[A-Za-z_]\w*(?:(?:\.|->)\w+|\[\s*\w+\s*\])*$")
_NOT_STMT = re.compile(r"^\s*(?:return|break|continue|goto|case|default|if|else|while|for|do|switch|asm|__asm__)\b"
                       r"|^\s*\w+\s*:(?!:)")


def _if_else(body: str):
    """(if_at, cond_start, cond_end, then_open, then_close, else_open, else_close) of each
    `if (C) {A} else {B}` with both arms braced."""
    masked, out = _blank(body), []
    for m in re.finditer(r"\bif\s*\(", masked):
        close = _skip_parens(masked, m.end() - 1)
        if close < 0:
            continue
        t_open = close + len(masked[close:]) - len(masked[close:].lstrip())
        if masked[t_open:t_open + 1] != "{":
            continue
        t_close = _block_end(body, t_open)
        e = re.match(r"\s*else\s*\{", masked[t_close + 1:]) if t_close >= 0 else None
        if not e:
            continue
        e_open = t_close + e.end()
        e_close = _block_end(body, e_open)
        if e_close >= 0:
            out.append((m.start(), m.end(), close - 1, t_open, t_close, e_open, e_close))
    return out


def _last_stmt(masked: str, open_at: int, close_at: int) -> tuple[int, int] | None:
    """(start, end) of the last statement of the block OPEN_AT..CLOSE_AT when it is one simple
    line (no braces) at the block's top level."""
    inner = masked[open_at + 1:close_at].rstrip()
    if not inner.endswith(";"):
        return None
    ls = inner.rfind("\n") + 1
    line = inner[ls:]
    if "{" in line or "}" in line or line.count(";") != 1:
        return None
    return open_at + 1 + ls + len(line) - len(line.lstrip()), open_at + 1 + len(inner)


def unsink_join(head: str, body: str, tail: str) -> list[str]:
    """`if (c) {A; v = e1;} else {B; v = e2;} S;` with S moved into both arms (always the same
    program: S ran after either arm); and when S uses v once and v is dead after it, with e1/e2
    put in for v (`if (c) {A; S[e1];} else {B; S[e2];}`)."""
    masked, out = _blank(body), []
    for if_at, cs, ce, t_open, t_close, e_open, e_close in _if_else(body):
        nxt = re.match(r"[ \t]*\n([ \t]*)([^\n{}]*;)[ \t]*(?=\n)", masked[e_close + 1:])
        if not nxt or _NOT_STMT.match(nxt.group(2)) or nxt.group(2).count(";") != 1 or \
                re.match(r"\s*(?:return\s*;|\w+\s*:)", nxt.group(2)):
            continue
        if re.match(r"\s*else\b", masked[e_close + 1:]):
            continue
        s_start, s_end = e_close + 1 + nxt.start(2), e_close + 1 + nxt.end(2)
        stmt = body[s_start:s_end]
        if DECL.match("    " + stmt.strip()):
            continue
        rest = body[s_end:]
        pre = re.match(r"[ \t]*\n", body[e_close + 1:])
        cut_from = e_close + 1 + (pre.end() - 1 if pre else 0)

        def at_line(close: int) -> int:     # the start of the '}' line when it holds only the '}'
            ls = masked.rfind("\n", 0, close) + 1
            return ls if not masked[ls:close].strip() else close
        tc, ec = at_line(t_close), at_line(e_close)
        ind = nxt.group(1) + "    "
        line = f"{ind}{stmt}\n"
        out.append(head + body[:tc] + (line if tc < t_close else " " + stmt + " ") + body[tc:ec]
                   + (line if ec < e_close else " " + stmt + " ") + body[ec:cut_from] + body[s_end:] + tail)
        lt, le = _last_stmt(masked, t_open, t_close), _last_stmt(masked, e_open, e_close)
        if not lt or not le:
            continue
        at, ae = (re.match(r"(\w+)\s*=(?!=)\s*(.*);$", masked[a:b].strip()) for a, b in (lt, le))
        if not at or not ae or at.group(1) != ae.group(1):
            continue
        v = at.group(1)
        e1, e2 = (body[x[0]:x[1]].strip()[len(m.group(0)) - len(m.group(2)) - 1:-1].strip()
                  for x, m in ((lt, at), (le, ae)))
        uses = list(re.finditer(r"\b%s\b" % re.escape(v), _blank(stmt)))
        if len(uses) != 1 or v not in _locals(head, body) or re.search(r"\b%s\b" % re.escape(v), _blank(rest)) \
                or not _pure(e1) or not _pure(e2) or "++" in stmt or "--" in stmt or \
                len(re.findall(r"(?<![=!<>])=(?!=)", _blank(stmt))) > 1 or \
                re.search(r"\b%s\s*(?:=(?!=)|[-+*/%%&|^]=|<<=|>>=)" % re.escape(v), _blank(stmt)):
            continue
        st_toks = _tokens(stmt) or []
        if any(_is_call(st_toks, k) for k in range(len(st_toks))) and not (
                _const_value(e1) is not None and _const_value(e2) is not None):
            continue
        vt = _var_types(head, body).get(v)
        if not vt:
            continue
        # v's type converted e1/e2 on the way: keep that conversion unless it cannot matter
        # (a 32-bit v stored straight into a narrower or equal lvalue)
        plain = vt in ("s32", "u32", "int") and re.fullmatch(r"[^=]+=\s*%s\s*;" % re.escape(v), stmt.strip())
        u = uses[0]
        sub1 = stmt[:u.start()] + (f"{e1}" if plain else f"({vt})({e1})") + stmt[u.end():]
        sub2 = stmt[:u.start()] + (f"{e2}" if plain else f"({vt})({e2})") + stmt[u.end():]
        new = (body[:lt[0]] + sub1 + body[lt[1]:le[0]] + sub2 + body[le[1]:cut_from] + body[s_end:])
        out.append(head + new + tail)
    return out


def void_ret(head: str, body: str, tail: str) -> list[str]:
    """A value-returning function made void (asmlift returns whatever r0 held at the exit), when
    no caller can see the value: every caller in src/asm, src/c and the data is a direct call
    whose result is overwritten before it is read."""
    m = re.search(r"(?P<ret>(?:(?:unsigned|signed|const|struct)\s+)?\w+(?:\s*\*)*)\s*\b(?P<name>\w+)\s*\([^()]*\)\s*\{\s*$",
                  _blank(head))
    if not m or m.group("ret").strip() == "void" or not _return_unused(m.group("name")):
        return []
    new_head = head[:m.start("ret")] + "void " + head[m.end("ret"):].lstrip()
    out_body, masked = body, _blank(body)
    for r in reversed(list(re.finditer(r"\breturn\b([^;]*);", masked))):
        expr = body[r.start(1):r.end(1)].strip()
        rep = "return;" if not expr or _pure(expr) else f"{{ {expr}; return; }}"
        out_body = out_body[:r.start()] + rep + out_body[r.end():]
    return [new_head + out_body + tail]


@__import__("functools").lru_cache(maxsize=4096)
def _file_lines(path: str) -> list[str]:
    try:
        with open(path, errors="replace") as f:
            return f.read().split("\n")
    except OSError:
        return []


def _ref_hits(name: str) -> list[tuple[str, int]] | None:
    """(path, line index) of every whole-word mention of NAME in the sources, the data and the
    generated assembly (grep), None when grep fails."""
    import subprocess
    from gxda import paths
    cmd = ["grep", "-rnwI", "--include=*.S", "--include=*.s", "--include=*.inc", "--include=*.c", "--include=*.h",
           "--include=*.json", "--include=*.jsonc", "-e", name, paths.SRC_DIR, paths.GENERATED_DIR]
    try:
        p = subprocess.run(cmd, capture_output=True, text=True, errors="replace")
    except OSError:
        return None
    if p.returncode > 1:
        return None
    out = []
    for ln in p.stdout.splitlines():
        m = re.match(r"(.*?):(\d+):", ln)
        if m:
            out.append((m.group(1), int(m.group(2)) - 1))
    return out


_WRITE_ONLY = {"mov", "movs", "ldr", "ldrh", "ldrb", "ldrsh", "ldrsb", "adr", "add", "adds", "sub", "subs", "lsl",
               "lsls", "lsr", "lsrs", "asr", "asrs", "neg", "negs", "mvn", "mvns"}


@__import__("functools").lru_cache(maxsize=None)
def _return_unused(name: str) -> bool:
    """True when every reference to function NAME is a `bl NAME` whose r0 is written before it is
    read on the straight-line path after the call (or a C statement `NAME(...);`)."""
    word = re.compile(r"\b%s\b" % re.escape(name))
    hits = _ref_hits(name)
    if not hits:
        return False
    calls = 0
    for path, i in hits:
        if path.endswith((".json", ".jsonc")):
            return False            # a table (card effects, ...) holds the function
        is_c = path.endswith((".c", ".h"))
        lines = _file_lines(path)
        if i >= len(lines):
            return False
        code = re.sub(r"//.*", "", lines[i]) if is_c else re.sub(r"//.*|@.*", "", lines[i])
        if not word.search(code):
            continue                # a comment
        s = code.strip()
        if is_c:
            if re.fullmatch(r"%s\s*\(.*\)\s*;" % re.escape(name), s):
                calls += 1
                continue
            if re.match(r"(?:extern\s+)?[\w\s\*]+\b%s\s*\([^()]*\)\s*;$" % re.escape(name), s):
                continue
            return False
        if re.fullmatch(r"(?:\.(?:global|globl|thumb_func|type|size|func|endfunc)\b.*|%s:.*)" % re.escape(name), s):
            continue
        if not re.fullmatch(r"bl\s+%s" % re.escape(name), s) or not _r0_dead_after(lines, i + 1):
            return False
        calls += 1
    return calls > 0


def _r0_dead_after(lines: list[str], i: int) -> bool:
    """The first instruction from LINES[i] on that mentions r0 writes it without reading it
    (labels are passed through; any branch, call or return before that counts as a read)."""
    for raw in lines[i:i + 40]:
        s = re.sub(r"@.*|//.*", "", raw).strip()
        if not s or s.startswith(".") or re.fullmatch(r"[\w.]+:", s):
            if s.startswith((".word", ".hword", ".byte", ".ltorg", ".pool")):
                return False
            continue
        op, rest = (re.split(r"\s+", s, maxsplit=1) + [""])[:2]
        ops = [x.strip() for x in rest.split(",")]
        if op.startswith("b") and op not in ("bic", "bics"):
            return False
        if op.startswith(("pop", "push", "stm", "ldm", "str", "cmp", "cmn", "tst")):
            if re.search(r"\br0\b", rest) or op.startswith("pop") and "pc" in rest:
                return False
            continue
        if not re.search(r"\br0\b", rest):
            continue
        if ops and ops[0] == "r0" and op in _WRITE_ONLY and not re.search(r"\br0\b", ",".join(ops[1:])) and (
                len(ops) >= 3 or op in ("mov", "movs", "ldr", "ldrh", "ldrb", "ldrsh", "ldrsb", "adr", "neg", "negs",
                                        "mvn", "mvns")):
            return True
        return False
    return False


def switch_chain(head: str, body: str, tail: str) -> list[str]:
    """An if/else-if chain of `v == K` tests on one side-effect-free v as a switch (agbcc lays a
    switch out as a compare chain with the bodies after it), and a break-terminated switch back
    to an if/else chain."""
    masked, out = _blank(body), []

    def chain(at: int):
        """([(K, body_open, body_close)], default (open, close) or None, end) of the if chain at AT."""
        m = re.match(r"if\s*\(", masked[at:])
        if not m:
            return None
        close = _skip_parens(masked, at + m.end() - 1)
        cond = body[at + m.end():close - 1].strip()
        c = re.fullmatch(r"(.+?)\s*==\s*(.+)", cond)
        if not c:
            return None
        lhs, rhs = c.group(1).strip(), c.group(2).strip()
        k = re.fullmatch(r"-?(?:0[xX][0-9A-Fa-f]+|\d+)[uU]?|[A-Z][A-Z0-9_]*", rhs)
        if not k:
            lhs, rhs = rhs, lhs
            k = re.fullmatch(r"-?(?:0[xX][0-9A-Fa-f]+|\d+)[uU]?|[A-Z][A-Z0-9_]*", rhs)
        if not k or not _SIMPLE_LV.match(lhs) or not _pure(lhs):
            return None
        b_open = close + len(masked[close:]) - len(masked[close:].lstrip())
        if masked[b_open:b_open + 1] != "{":
            return None
        b_close = _block_end(body, b_open)
        cases = [(lhs, rhs, b_open, b_close)]
        e = re.match(r"\s*else\s*", masked[b_close + 1:])
        if not e:
            return cases, None, b_close + 1
        at2 = b_close + 1 + e.end()
        if masked.startswith("if", at2):
            sub = chain(at2)
            if not sub:
                return None
            return cases + sub[0], sub[1], sub[2]
        if masked[at2:at2 + 1] != "{":
            return None
        e_close = _block_end(body, at2)
        inner = masked[at2 + 1:e_close].strip()
        if inner.startswith("if"):
            sub = chain(at2 + 1 + masked[at2 + 1:e_close].index("if"))
            if sub and not masked[sub[2]:e_close].strip():
                return cases + sub[0], sub[1], e_close + 1
        return cases, (at2, e_close), e_close + 1

    for m in re.finditer(r"(?<!else )\bif\s*\(", masked):
        if re.search(r"\belse\s*$", masked[:m.start()]):
            continue
        got = chain(m.start())
        if not got:
            continue
        cases, default, end = got
        vals = [_const_value(k) if _const_value(k) is not None else k for _, k, _, _ in cases]
        if len(cases) < 2 or len({c[0] for c in cases}) != 1 or len(set(vals)) != len(vals):
            continue
        blocks = [(o, c) for _, _, o, c in cases] + ([default] if default else [])
        if any(re.search(r"\bbreak\b", masked[o:c]) for o, c in blocks):
            continue
        text = f"switch ({cases[0][0]}) {{\n"
        for _, k, o, c in cases:
            text += f"case {k}: {body[o:c + 1]} break;\n"
        if default:
            text += f"default: {body[default[0]:default[1] + 1]} break;\n"
        out.append(head + body[:m.start()] + text + "}" + body[end:] + tail)
    for m in re.finditer(r"\bswitch\s*\(", masked):
        close = _skip_parens(masked, m.end() - 1)
        v = body[m.end():close - 1].strip()
        s_open = masked.find("{", close)
        if not _SIMPLE_LV.match(v) or not _pure(v) or masked[close:s_open].strip():
            continue
        s_close = _block_end(body, s_open)
        # the labels at the switch's top level
        labels, depth = [], 0
        for k in range(s_open + 1, s_close):
            ch = masked[k]
            depth += {"{": 1, "}": -1}.get(ch, 0)
            if depth == 0:
                lm = re.match(r"\b(case\s+([^:]+?)|default)\s*:(?!:)", masked[k:])
                if lm and (k == 0 or not (masked[k - 1].isalnum() or masked[k - 1] == "_")):
                    labels.append((k, k + lm.end(), lm.group(2)))
        if not labels or masked[s_open + 1:labels[0][0]].strip():
            continue
        groups, cur = [], None
        for i, (a, b, val) in enumerate(labels):
            nxt = labels[i + 1][0] if i + 1 < len(labels) else s_close
            code = body[b:nxt]
            if cur is None:
                cur = [[], ""]
                groups.append(cur)
            cur[0].append(val)
            if code.strip():
                cur[1] = code
                cur = None
        if cur is not None or not groups:
            continue
        ok, arms, default = True, [], None
        for gi, (vals, code) in enumerate(groups):
            mc = _blank(code)
            stripped = mc.rstrip()
            if stripped.endswith("break;"):
                code_body = code[:len(stripped) - len("break;")]
            elif re.search(r"(?:^|[;{}:])\s*return\b[^;]*;\s*$", stripped) and \
                    not re.search(r"(?:\)|\belse)\s*return\b[^;]*;\s*$", stripped):
                code_body = code        # ends in an unconditional return: no fallthrough
            elif gi == len(groups) - 1:
                code_body = code        # the last group leaves the switch at its end
            else:
                ok = False
                break
            if re.search(r"\bbreak\b", _blank(code_body)):
                ok = False
                break
            if None in vals:
                if default is not None or len(vals) != 1:
                    ok = False
                    break
                default = code_body
            else:
                arms.append((vals, code_body))
        if not ok or not arms:
            continue
        text = ""
        for i, (vals, code) in enumerate(arms):
            cond = " || ".join(f"{v} == {x.strip()}" for x in vals)
            text += ("if" if i == 0 else " else if") + f" ({cond}) {{{code}}}"
        if default is not None:
            text += f" else {{{default}}}"
        out.append(head + body[:m.start()] + text + body[s_close + 1:] + tail)
    return out


def cross_jump_block(head: str, body: str, tail: str) -> list[str]:
    """`asm("");` at the end of one arm of an if/else whose arms end in the same statement:
    stops the cross-jump pass from merging the tails (pokeemerald's BLOCK_CROSS_JUMP)."""
    masked, out = _blank(body), []
    for if_at, cs, ce, t_open, t_close, e_open, e_close in _if_else(body):
        lt, le = _last_stmt(masked, t_open, t_close), _last_stmt(masked, e_open, e_close)
        if not lt or not le or re.sub(r"\s+", "", body[lt[0]:lt[1]]) != re.sub(r"\s+", "", body[le[0]:le[1]]):
            continue
        jump = re.match(r"\s*(?:return|goto|break|continue)\b", masked[lt[0]:lt[1]])
        for a, b in (lt, le):
            if jump:        # before the jump: after it the asm would be dead code
                out.append(head + body[:a] + 'asm(""); ' + body[a:] + tail)
            else:
                out.append(head + body[:b] + ' asm("");' + body[b:] + tail)
    return out


INT_TYPES = {"u8", "s8", "u16", "s16", "u32", "s32", "int", "char", "short", "long", "unsigned"}


def match_trick(head: str, body: str, tail: str) -> list[str]:
    """`{ v++; v--; }` after a local's first assignment (pmd-red's ASM_MATCH_TRICK): a no-op that
    adds references, which moves register allocation."""
    out, types, lines = [], _var_types(head, body), body.split("\n")
    for v, t in types.items():
        if t not in INT_TYPES:
            continue
        for i, ln in enumerate(lines):
            if not re.match(r"^[ \t]*(?:[\w\s]+\s)?%s\s*=(?!=)[^;]*;\s*$" % re.escape(v), ln):
                continue
            prev = lines[i - 1].rstrip() if i else ""
            if prev.endswith(")") or prev.endswith("else") or re.match(r"\s*(?:for|while|if)\b", ln):
                break
            ind = re.match(r"[ \t]*", ln).group(0)
            out.append(head + "\n".join(lines[:i + 1] + [f"{ind}{{ {v}++; {v}--; }}"] + lines[i + 1:]) + tail)
            break
    return out


SELF_S16 = "static inline s16 Self_s16(s16 a) { return a; }"


def narrow_args(head: str, body: str, tail: str) -> list[str]:
    """pmd-red's s16/s8 idioms: an s16 variable passed to a call wrapped in Self_s16(); an
    `x == K` / `x != K` on an s8/s16 x compared as `(x << 24) != ((s8)(K) << 24)`."""
    out, types, masked = [], _var_types(head, body), _blank(body)
    toks = _tokens(body) or []
    for k, tk in enumerate(toks):
        if not _is_call(toks, k) or tk.text in HELPERS:
            continue
        depth, start = 0, toks[k + 1].end
        for j in range(k + 1, len(toks)):
            t = toks[j]
            if t.text in ("(", "["):
                depth += 1
            elif t.text in (")", "]"):
                depth -= 1
            if (t.text == "," and depth == 1) or depth == 0:
                arg = body[start:t.start]
                if types.get(arg.strip()) == "s16":
                    lead = len(arg) - len(arg.lstrip())
                    a, b = start + lead, start + len(arg.rstrip())
                    out.append(_with_decls(head + body[:a] + f"Self_s16({arg.strip()})" + body[b:] + tail, [SELF_S16]))
                start = t.end
                if depth == 0:
                    break
    bound = r"(?:^|(?<=[(,?:=;])|(?<=&&)|(?<=\|\|))"
    for m in re.finditer(bound + r"(\s*)(\w+)\s*(==|!=)\s*(-?(?:0[xX][0-9A-Fa-f]+|\d+))(?=\s*(?:[),;?:]|&&|\|\|))", masked):
        v, k = m.group(2), int(m.group(4), 0)
        shift = {"s8": 24, "s16": 16}.get(types.get(v))
        lim = {24: 128, 16: 32768}.get(shift)
        if not shift or not -lim <= k < lim:
            continue
        t = "s8" if shift == 24 else "s16"
        rep = f"({v} << {shift}) {m.group(3)} (({t})({m.group(4)}) << {shift})"
        out.append(head + body[:m.start(2)] + rep + body[m.end(4):] + tail)
    return out


def commute(head: str, body: str, tail: str) -> list[str]:
    """Operands of a `+` or `*` swapped where precedence keeps the meaning (both operands atoms,
    the neighbours bind looser): operand order picks which value is loaded first and whether
    loop.c strength-reduces an index."""
    toks, out = _tokens(body), []
    if not toks:
        return out

    def atom(i: int, step: int):
        """(first, last) token index of the operand starting at I going STEP (+1 right, -1 left)."""
        if not 0 <= i < len(toks):
            return None
        t = toks[i]
        if t.kind in ("num",) or (t.kind == "id" and t.text not in TYPE_WORDS and t.text not in KEYWORDS):
            if step > 0 and i + 1 < len(toks) and toks[i + 1].text in ("(", "[", ".", "->", "++", "--"):
                return None
            if step < 0 and i > 0 and toks[i - 1].text in (".", "->"):
                return None
            return i, i
        if step > 0 and t.text == "(":
            d = 0
            for j in range(i, len(toks)):
                d += {"(": 1, ")": -1}.get(toks[j].text, 0)
                if d == 0:
                    if toks[j].kind == "cast" or (j + 1 < len(toks) and toks[j + 1].text in ("(", "[", ".", "->", "++", "--")):
                        return None
                    return i, j
        if step < 0 and t.kind == "close" and t.text == ")":
            d = 0
            for j in range(i, -1, -1):
                d += {")": 1, "(": -1}.get(toks[j].text, 0)
                if d == 0:
                    if j and (toks[j - 1].kind in ("id", "close", "cast") and toks[j - 1].text not in KEYWORDS):
                        return None     # a call or a cast operand
                    return j, i
        return None

    for k, op in enumerate(toks):
        if op.text not in ("+", "*") or not op.binary:
            continue
        left, right = atom(k - 1, -1), atom(k + 1, 1)
        if not left or not right:
            continue
        if op.text == "+":      # a product is one operand of a sum
            while left[0] >= 2 and toks[left[0] - 1].binary and toks[left[0] - 1].text in ("*", "/", "%"):
                more = atom(left[0] - 2, -1)
                if not more:
                    break
                left = (more[0], left[1])
            while right[1] + 2 < len(toks) and toks[right[1] + 1].binary and toks[right[1] + 1].text in ("*", "/", "%"):
                more = atom(right[1] + 2, 1)
                if not more:
                    break
                right = (right[0], more[1])
        before = toks[left[0] - 1] if left[0] else None
        after = toks[right[1] + 1] if right[1] + 1 < len(toks) else None
        p = PREC[op.text]
        if before is not None and not (before.text in ("(", "[", ",", ";", "?", ":", "{", "}", "return") or
                                       (before.binary and (PREC.get(before.text, 99) < p or before.text == op.text))):
            continue
        if before is not None and before.kind == "cast":
            continue
        if after is not None and not (after.text in (")", "]", ",", ";", "?", ":") or
                                      (after.binary and PREC.get(after.text, 99) <= p)):
            continue
        a0, a1 = toks[left[0]].start, toks[left[1]].end
        b0, b1 = toks[right[0]].start, toks[right[1]].end
        out.append(head + body[:a0] + body[b0:b1] + body[a1:b0] + body[a0:a1] + body[b1:] + tail)
    return out


def _negate(cond: str) -> str:
    """!(COND), spelled as the opposite comparison where COND is one comparison."""
    toks = _tokens(cond)
    if toks:
        tops = _top_ops(toks)
        cmps = [k for k in tops if toks[k].text in CMP_NEG]
        # one comparison, every other top-level operator binding tighter: flip it
        if len(cmps) == 1 and all(PREC[toks[j].text] > PREC[toks[cmps[0]].text] for j in tops if j != cmps[0]):
            k = cmps[0]
            return cond[:toks[k].start] + CMP_NEG[toks[k].text] + cond[toks[k].end:]
        if not tops and toks[0].text == "!" and (len(toks) == 2 or (toks[1].text == "(" and _skip_parens(
                _blank(cond), toks[1].start) == len(cond.rstrip()))):
            return cond[toks[0].end:].strip()
    return f"!({cond.strip()})"


def negate_else(head: str, body: str, tail: str) -> list[str]:
    """`if (c) {A} else {B}` as `if (!c) {B} else {A}`: GCC lays the arms out in source order,
    so this flips branch polarity and block order."""
    out = []
    for if_at, cs, ce, t_open, t_close, e_open, e_close in _if_else(body):
        cond = body[cs:ce]
        new = (body[:cs] + _negate(cond) + body[ce:t_open] + body[e_open:e_close + 1] + body[t_close + 1:e_open]
               + body[t_open:t_close + 1] + body[e_close + 1:])
        out.append(head + new + tail)
    return out


def stmt_order(head: str, body: str, tail: str) -> list[str]:
    """Two adjacent one-line statements swapped when they share no identifier, neither calls a
    function, and at most one touches memory (locals whose address is never taken are not
    memory): statement order sets pseudo creation order."""
    lines, out = body.split("\n"), []
    local = _locals(head, body)

    def info(ln: str):
        s = ln.strip()
        if not s.endswith(";") or "{" in s or "}" in s or s.count(";") != 1 or _NOT_STMT.match(s) or \
                DECL.match("    " + s) and not re.match(r"\w+\s*=", s):
            return None
        toks = _tokens(s)
        if not toks or any(_is_call(toks, k) for k in range(len(toks))) or "asm" in s:
            return None
        ids = _ids(s)
        mem = bool(ids - local) or any(t.text in ("[", "->", ".") or (t.text == "*" and not t.binary) for t in toks)
        return ids, mem
    for i in range(1, len(lines)):
        a, b = info(lines[i - 1]), info(lines[i])
        if not a or not b or a[0] & b[0] or (a[1] and b[1]):
            continue
        prev = lines[i - 2].rstrip() if i >= 2 else ""
        if prev.endswith(")") or prev.endswith("else") or prev.rstrip().endswith("do"):
            continue
        new = list(lines)
        ia, ib = (re.match(r"[ \t]*", x).group(0) for x in (lines[i - 1], lines[i]))
        if ia != ib:
            continue
        new[i - 1], new[i] = lines[i], lines[i - 1]
        out.append(head + "\n".join(new) + tail)
    return out


def _cmp_operands(cond: str):
    """(start, end) spans in COND of the operands joined by its top-level && / || (itself when none)."""
    toks = _tokens(cond)
    if not toks:
        return None, []
    tops = _top_ops(toks)
    for op in ("||", "&&"):
        cut = [k for k in tops if toks[k].text == op]
        if cut:
            if any(PREC[toks[k].text] < PREC[op] for k in tops):
                return None, []
            edges = [0] + [toks[k].end for k in cut]
            ends = [toks[k].start for k in cut] + [len(cond)]
            return op, list(zip(edges, ends))
    return None, [(0, len(cond))]


def cmp_swap(head: str, body: str, tail: str) -> list[str]:
    """`a < b` as `b > a` in if/while conditions (a two-register cmp keeps source order)."""
    out = []
    for cs, ce in _cond_spans(body):
        cond = body[cs:ce]
        _, spans = _cmp_operands(cond)
        for a, b in spans:
            part = cond[a:b]
            toks = _tokens(part)
            if not toks:
                continue
            tops = _top_ops(toks)
            cmps = [k for k in tops if toks[k].text in CMP_FLIP]
            if len(cmps) != 1 or any(PREC[toks[k].text] < PREC[toks[cmps[0]].text] for k in tops) or \
                    any(PREC[toks[k].text] == PREC[toks[cmps[0]].text] for k in tops if k != cmps[0]):
                continue
            c = toks[cmps[0]]
            lhs, rhs = part[:c.start], part[c.end:]
            new = f"{rhs.strip()} {CMP_FLIP[c.text]} {lhs.strip()}"
            lead = part[:len(part) - len(part.lstrip())]
            trail = part[len(part.rstrip()):]
            out.append(head + body[:cs + a] + lead + new + trail + body[cs + b:] + tail)
    return out


def ternary(head: str, body: str, tail: str) -> list[str]:
    """`x = c ? a : b;` as `if (c) { x = a; } else { x = b; }`, and back."""
    out, masked = [], _blank(body)
    for m in re.finditer(r"^([ \t]*)([^\n;=]+?)\s*=(?!=)([^\n;]*);[ \t]*$", masked, re.M):
        lv, rhs = body[m.start(2):m.end(2)].strip(), body[m.start(3):m.end(3)]
        if not _SIMPLE_LV.match(lv) or not _pure(lv):
            continue
        toks = _tokens(rhs)
        if not toks:
            continue
        q = [k for k, t in enumerate(toks) if t.depth == 0 and t.text == "?"]
        c = [k for k, t in enumerate(toks) if t.depth == 0 and t.text == ":"]
        if len(q) != 1 or len(c) != 1 or c[0] < q[0] or any(t.depth == 0 and t.text in ASSIGN_OPS | {","} for t in toks):
            continue
        cond, a, b = rhs[:toks[q[0]].start].strip(), rhs[toks[q[0]].end:toks[c[0]].start].strip(), rhs[toks[c[0]].end:].strip()
        ind = m.group(1)
        new = f"{ind}if ({cond}) {{\n{ind}    {lv} = {a};\n{ind}}} else {{\n{ind}    {lv} = {b};\n{ind}}}"
        out.append(head + body[:m.start()] + new + body[m.end():] + tail)
    for if_at, cs, ce, t_open, t_close, e_open, e_close in _if_else(body):
        arms = []
        for o, c in ((t_open, t_close), (e_open, e_close)):
            inner = masked[o + 1:c].strip()
            am = re.fullmatch(r"([^;=]+?)\s*=(?!=)([^;]*);", inner)
            arms.append(am and (am.group(1).strip(), body[o + 1:c].strip()[am.start(2):am.end(2)].strip()))
        if not all(arms) or arms[0][0] != arms[1][0] or not _SIMPLE_LV.match(arms[0][0]) or not _pure(arms[0][0]):
            continue
        if re.search(r"\belse\s*$", masked[:if_at]):
            continue
        lv = arms[0][0]
        new = f"{lv} = ({body[cs:ce].strip()}) ? ({arms[0][1]}) : ({arms[1][1]});"
        out.append(head + body[:if_at] + new + body[e_close + 1:] + tail)
    return out


def logic_order(head: str, body: str, tail: str) -> list[str]:
    """Adjacent operands of a condition's top-level && or || swapped, only when both are free of
    side effects and the left one does not guard the right (`p && p->x`, `i < n && a[i]`)."""
    out = []
    for cs, ce in _cond_spans(body):
        cond = body[cs:ce]
        op, spans = _cmp_operands(cond)
        if not op:
            continue
        for (a0, a1), (b0, b1) in zip(spans, spans[1:]):
            x, y = cond[a0:a1], cond[b0:b1]
            if not _pure(x) or not _pure(y) or len(spans) > 2 and (not all(_pure(cond[s:e]) for s, e in spans)):
                continue
            guarded = _ids(x) & _ids(y)
            if guarded and re.search(r"[\[*]|->", _blank(y) + _blank(x)):
                continue
            new = cond[:a0] + x[:len(x) - len(x.lstrip())] + y.strip() + x[len(x.rstrip()):] + cond[a1:b0] + \
                y[:len(y) - len(y.lstrip())] + x.strip() + y[len(y.rstrip()):] + cond[b1:]
            out.append(head + body[:cs] + new + body[ce:] + tail)
    return out


_CONST_RETURN = re.compile(r"\s*return\s+(-?\w+)\s*;")


def _plain_ifs(body: str):
    """(if_at, condition, block text, end) of each `if (C) {B}` / `if (C) stmt;` without an else."""
    masked = _blank(body)
    for m in re.finditer(r"\bif\s*\(", masked):
        close = _skip_parens(masked, m.end() - 1)
        if close < 0:
            continue
        at = close + len(masked[close:]) - len(masked[close:].lstrip())
        if masked[at:at + 1] == "{":
            end = _block_end(body, at) + 1
            block = body[at + 1:end - 1]
        else:
            if re.match(r"(?:if|for|while|do|switch)\b", masked[at:]):
                continue
            end = masked.find(";", at) + 1
            block = body[at:end]
        if end > 0 and not re.match(r"\s*else\b", masked[end:]):
            yield m.start(), body[m.end():close - 1], block, end


def early_returns(head: str, body: str, tail: str) -> list[str]:
    """`if (a && b) {B} return K;` with the leading operands as guards `if (!a) return K;` (agbcc repeats
    an extraction per statement, and lays out the first return first), all operands negated in one
    `if (!a || !b) return K;`, and guards of the same K joined back."""
    out = []
    for at, cond, block, end in _plain_ifs(body):
        ret = _CONST_RETURN.match(body, end)
        op, spans = _cmp_operands(cond)
        parts = [cond[s:e].strip() for s, e in spans]
        if ret and parts:
            give = f"return {ret.group(1)};"
            leaves = re.search(r"\breturn\b[^;{}]*;\s*$", _blank(block)) is not None
            rest = f"{block.strip()}\n" + ("" if leaves else f"{give}\n")
            forms = [f"if ({_negate(cond) if op is None else ' || '.join(map(_negate, parts))}) {give}\n{rest}"] \
                if op != "||" else [f"if ({' && '.join(map(_negate, parts))}) {give}\n{rest}"]
            if op == "&&":
                forms.append("".join(f"if ({_negate(c)}) {give}\n" for c in parts) + rest)
                for k in range(1, len(parts)):
                    guard = f"if ({' || '.join(map(_negate, parts[:k]))}) {give}\n"
                    forms.append(guard + f"if ({' && '.join(parts[k:])}) {{ {block.strip()} }}\n{give}\n")
                    forms.append(guard + f"if ({' || '.join(map(_negate, parts[k:]))}) {give}\n{rest}")
            out += [head + body[:at] + f + body[ret.end():].lstrip("\n") + tail for f in forms]
        # guards: `if (a) return K; if (b) return K;` <-> `if (a || b) return K;`
        own = _CONST_RETURN.fullmatch(block.rstrip() if block.strip() else "x")
        if own:
            if op == "||":
                split = "\n".join(f"if ({c}) return {own.group(1)};" for c in parts)
                out.append(head + body[:at] + split + body[end:] + tail)
            for at2, cond2, block2, end2 in _plain_ifs(body):
                if at2 > end and not body[end:at2].strip() and block2.strip() == block.strip():
                    out.append(head + body[:at] + f"if ({cond.strip()} || {cond2.strip()}) return {own.group(1)};"
                               + body[end2:] + tail)
    return out


_CASE_CONST = r"-?(?:0[xX][0-9A-Fa-f]+|\d+)[uU]?|[A-Z][A-Z0-9_]*"


def equality_switch(head: str, body: str, tail: str) -> list[str]:
    """`x == A || x == B` (or one `x == K`, the last operand of an &&) as a switch with those cases:
    agbcc compares a switch value in a register of its own, in case order."""
    out = []

    def test(c: str):
        m = re.fullmatch(rf"\(?\s*(.+?)\s*(==|!=)\s*({_CASE_CONST})\s*\)?", c.strip())
        return m.groups() if m and _pure(m.group(1)) else None

    for at, cond, block, end in _plain_ifs(body):
        op, spans = _cmp_operands(cond)
        parts = [cond[s:e].strip() for s, e in spans]
        tests = [test(c) for c in parts]
        if not parts or re.search(r"\bbreak\b", _blank(block)):
            continue
        tail_break = "" if re.search(r"\breturn\b[^;{}]*;\s*$", _blank(block)) else " break;"
        same = all(tests) and len({(v, o) for v, o, _ in tests}) == 1
        if same and (len(parts) == 1 or op == {"==": "||", "!=": "&&"}[tests[0][1]]):
            v, o, _ = tests[0]
            labels = " ".join(f"case {k}:" for _, _, k in tests)
            arms = f"{labels} {block.strip()}{tail_break}" if o == "==" else \
                f"{labels} break; default: {block.strip()}{tail_break}"
            out.append(head + body[:at] + f"switch ({v}) {{ {arms} }}" + body[end:] + tail)
        elif op == "&&" and tests[-1] and tests[-1][1] == "==":
            v, _, k = tests[-1]
            out.append(head + body[:at] + f"if ({' && '.join(parts[:-1])}) {{ switch ({v}) {{ case {k}: "
                       f"{block.strip()}{tail_break} }} }}" + body[end:] + tail)
    return out


def compare_sign(head: str, body: str, tail: str) -> list[str]:
    """The signedness of an ordered comparison: `x > 5` as `x > 5u` or `(u32)x > 5` / `(s32)x > 5` (a
    bitfield or a narrow local promotes to int, so bhi/bls needs the unsigned spelling)."""
    out = []
    for s, e in _cond_spans(body):
        cond = body[s:e]
        for a, b in _cmp_operands(cond)[1]:
            m = re.fullmatch(r"(\s*)([^<>=!]+?)\s*(<=|>=|<|>)\s*([^<>=!]+?)(\s*)", cond[a:b])
            if not m or _tokens(m.group(2)) is None:
                continue
            x, y = m.group(2), m.group(4)
            forms = [f"({c})({x}) {m.group(3)} {y}" for c in ("u32", "s32") if not x.startswith(f"({c})")]
            if re.fullmatch(r"0[xX][0-9A-Fa-f]+|\d+", y):
                forms.insert(0, f"{x} {m.group(3)} {y}u")
            out += [head + body[:s + a] + m.group(1) + f + m.group(5) + body[s + b:] + tail for f in forms]
    return out


def narrow_bool(head: str, body: str, tail: str) -> list[str]:
    """`return x != 0;` through a u8/u16 local (neg; orr; lsr #31 on the narrow value)."""
    return [head + body[:m.start()] + f"{{ {t} v_nz = {m.group(1)}; return v_nz != 0; }}" + body[m.end():] + tail
            for m in re.finditer(r"\breturn\s+([^;?]+?)\s*!=\s*0\s*;", body) for t in ("u8", "u16")]


def local_init(head: str, body: str, tail: str) -> list[str]:
    """A local declared without a value starting at 0 (the zero register is then live, and reused, before
    the first real assignment); and a local that only names an expression replaced by it, each use
    computing it again (agbcc then folds the bitfield shift of each use into the use)."""
    out, lines = [], body.split("\n")
    for i in _decls(lines):
        m = DECL.match(lines[i])
        name, rest = m.group("name"), m.group("rest").strip()
        if rest == ";" and "*" not in m.group("ptr"):
            out.append(lines[:i] + [lines[i].replace(";", " = 0;")] + lines[i + 1:])
        value = rest[1:-1].strip() if rest.startswith("=") else ""
        after = "\n".join(lines[i + 1:])
        uses = re.findall(rf"(?<![\w.>]){name}\b", _blank(after))
        if value and _tokens(value) and len(_tokens(value)) > 1 and _pure(value) and 1 <= len(uses) <= 8 and \
                not re.search(rf"(?<![\w.>]){name}\s*(?:[-+*/%&|^]|<<|>>)?=(?!=)|(?:\+\+|--|&)\s*{name}\b|"
                              rf"(?<![\w.>]){name}\s*(?:\+\+|--)", _blank(after)):
            out.append(lines[:i] + [re.sub(rf"(?<![\w.>]){name}\b", lambda _: f"({value})", after)])
    return [head + "\n".join(v) + tail for v in out]


def _lines_family(f):
    def run(head: str, body: str, tail: str) -> list[str]:
        return [head + "\n".join(v) + tail for v in f(body.split("\n"))]
    run.__name__ = f.__name__
    return run


def _body_family(f):
    def run(head: str, body: str, tail: str) -> list[str]:
        return [head + v + tail for v in f(body)]
    run.__name__ = f.__name__
    return run


# in round-robin order: the cap keeps the first few of every family, not all of the first ones
def pass_param(head: str, body: str, tail: str) -> list[str]:
    """One more parameter, handed on to the calls that take only the ones before it: a decompiler cannot
    see an argument that stays in its register (`EffectX(args)` calling `EffectY(args)` for
    `EffectX(args, target)` calling `EffectY(args, target)`), but agbcc keeps that register free."""
    m = re.search(r"\(([^()]*)\)\s*\{\s*$", head)
    if not m:
        return []
    names = [p.split()[-1].lstrip("*") for p in m.group(1).split(",") if p.strip() not in ("", "void")]
    if not names or len(names) > 3:
        return []
    typ, name = ("u16", "target") if len(names) == 1 else ("s32", f"a{len(names)}")
    if re.search(rf"\b{name}\b", head[m.start():] + body):
        return []
    new = f"{head[:m.end(1)]}, {typ} {name}{head[m.end(1):]}"
    calls = list(re.finditer(rf"\b(?!if\b|while\b|switch\b)\w+\(\s*{r'\s*,\s*'.join(map(re.escape, names))}\s*(?=\))", body))
    out = [new + body + tail]
    for pick in ([calls] if len(calls) > 1 else []) + [[c] for c in calls]:
        b = body
        for c in reversed(pick):
            b = f"{b[:c.end()]}, {name}{b[c.end():]}"
        out.append(new + b + tail)
    return out if calls else []


def loop_macro(head: str, body: str, tail: str) -> list[str]:
    """A whole-line statement (a call, or an assignment) in `do { ... } while (0)`, what a function-like
    macro expands to: old_agbcc counts references inside the loop as more frequent, so the names in it
    get their registers earlier."""
    out, lines = [], body.split("\n")
    for i, ln in enumerate(lines):
        s = ln.strip()
        if not s.endswith(";") or "{" in s or "while (0)" in s or s.count(";") != 1 or _NOT_STMT.match(s) or \
                not re.match(r"[\w.\->\[\]]+\s*(?:\(|(?:[|&+\-^]|<<|>>)?=(?!=)|\+\+|--)", s):
            continue
        prev = lines[i - 1].rstrip() if i else ""
        if prev and not prev.endswith((";", "{", "}", ":", ")", "else")):
            continue        # the rest of a longer statement
        pad = re.match(r"[ \t]*", ln).group(0)
        out.append(head + "\n".join([*lines[:i], f"{pad}do {{ {s} }} while (0);", *lines[i + 1:]]) + tail)
    return out


FAMILIES = [split_base, int_to_sym, _lines_family(decl_order), _lines_family(retype), _lines_family(register),
            _body_family(loops), _body_family(goto_loops), _body_family(conditions), _body_family(temps),
            _body_family(casts), _body_family(const_sets), _body_family(init_near_loop), unsink_join, void_ret,
            switch_chain, cross_jump_block, match_trick, narrow_args, commute, negate_else, stmt_order, cmp_swap,
            ternary, logic_order, early_returns, equality_switch, compare_sign, narrow_bool, local_init,
            pass_param, loop_macro]


def labelled_variants(src: str, family: str = "agbcc", cap: int = 240) -> list[tuple[str, str]]:
    """(lever family, text) of every single rewrite of the function's C, the families interleaved
    round-robin before the cap so that a family late in the list still gets its first variants."""
    if family not in ("agbcc", "gcc"):
        return []
    parts = _body(src)
    if not parts:
        return []
    per = []
    for f in FAMILIES:
        try:
            vs = f(*parts)
        except (RecursionError, IndexError, ValueError, AttributeError, TypeError):
            vs = []                     # a lever that trips on odd C just has nothing to offer
        per.append([(f.__name__, v) for v in dict.fromkeys(vs) if v != src])
    out, seen = [], set()
    for i in range(max((len(p) for p in per), default=0)):
        for p in per:
            if i < len(p) and p[i][1] not in seen:
                seen.add(p[i][1])
                out.append(p[i])
    return out[:cap]


def variants(src: str, family: str = "agbcc", cap: int = 240) -> list[str]:
    """Every single rewrite of the function's C (see labelled_variants); gcc-family levers."""
    return [v for _, v in labelled_variants(src, family, cap)]
