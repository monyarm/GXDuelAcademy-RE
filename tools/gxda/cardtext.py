"""The markup of card.json descriptions <-> the game's text codes.

`<power_bond>` is that card's name in quotes and in colour, `<~>` the card itself, `{name Sheep Token}`
a name no card has, `{quoted Toon}` one in quotes without the colour.  ATK and DEF are coloured by themselves (JP: also the numbers); `{raw ATK}` leaves
them plain."""

import re

from gxda import slug

STATS = {'us': ('ATK', 'DEF'), 'jp': ('\u653b\u6483\u529b', '\u5b88\u5099\u529b')}
QUOTES = {'us': '""', 'jp': '\u300c\u300d'}
DIGITS = '[\uff10-\uff19]+'


def _pattern(region: str) -> str:
    """What gets a colour by itself."""
    return '|'.join(STATS[region] + ((DIGITS,) if region == 'jp' else ()))


def _colour(m) -> str:
    return ('@4' if m[0] in STATS['us'] + STATS['jp'] else '@6') + m[0] + '@7'


def names(cards: list, region: str) -> dict:
    """slug -> the name a description of the region shows."""
    return dict(zip(slug.unique_slugs([c['name'] for c in cards]), (c['name_jp' if region == 'jp' else 'name'] for c in cards)))


def expand(cards: list, region: str = 'us') -> list:
    """The descriptions with the game's codes."""
    known, (left, right) = names(cards, region), QUOTES[region]
    token = re.compile(r'\{\{.*?\}\}|<(?P<card>~|\w+)>|\{(?P<word>name|quoted|raw) (?P<text>[^{}]*)\}|' + _pattern(region))
    out = []
    for own, c in zip(known.values(), cards):
        def code(m):
            if m['card']:
                assert m['card'] == '~' or m['card'] in known, f"card.json: {c['name']}: unknown card {m[0]}"
                name = own if m['card'] == '~' else known[m['card']]
                return f'@5{left}{name}{right}@7'
            if m['word']:
                return {'raw': m['text'], 'name': f"@5{left}{m['text']}{right}@7",
                        'quoted': f"{left}@7{m['text']}{right}@7"}[m['word']]
            return m[0] if m[0].startswith('{{') else _colour(m)
        out.append(token.sub(code, c['description_jp' if region == 'jp' else 'description']))
    return out


def collapse(cards: list, texts: list, region: str = 'us') -> list:
    """Inverse of expand: the markup for the game's texts."""
    left, right = QUOTES[region]
    known = names(cards, region)
    slugs = {n: s for s, n in reversed(known.items())}
    plain = _pattern(region)
    token = re.compile(rf'\{{\{{.*?\}}\}}|@5{left}(?P<name>[^@]*?){right}@7|{left}@7(?P<quoted>[^@]*?){right}@7|@[46](?P<stat>{plain})@7|(?P<plain>{plain})')

    def markup(text, own):
        def code(m):
            if m['name'] is not None:
                n = m['name']
                return '<~>' if n == own else f'<{slugs[n]}>' if n in slugs else f'{{name {n}}}'
            if m['quoted'] is not None:
                return f"{{quoted {m['quoted']}}}"
            return m['stat'] or (f"{{raw {m['plain']}}}" if m['plain'] else m[0])
        return token.sub(code, text)
    return [markup(t, own) for t, own in zip(texts, known.values())]
