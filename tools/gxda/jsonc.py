"""JSONC loader: JSON with full-line and/or trailing // comments."""

import json


def load_jsonc(path: str):
    """Parse a JSONC file, stripping `//` comments.

    Full-line comments are dropped outright; trailing comments after a
    value are removed with a quote-aware scan (a `//` inside a string
    literal is preserved).
    """
    lines = []
    for line in open(path, encoding='utf-8'):
        stripped = line.lstrip()
        if stripped.startswith('//'):
            continue
        lines.append(_strip_trailing_comment(line))
    return json.loads('\n'.join(lines))


def _strip_trailing_comment(line: str) -> str:
    in_string = False
    escape = False
    for i, ch in enumerate(line):
        if in_string:
            if escape:
                escape = False
            elif ch == '\\':
                escape = True
            elif ch == '"':
                in_string = False
            continue
        if ch == '"':
            in_string = True
        elif ch == '/' and line[i:i + 2] == '//':
            return line[:i]
    return line
