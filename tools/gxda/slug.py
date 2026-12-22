"""GAS label slug generation.

Single implementation of the slug logic previously duplicated across
format_cards / format_shop / format_characters /
format_decks.  Variants differ only in whether `\\xNN` escape tokens are
stripped first (data strings containing raw-byte escapes) and the
fallback label used when nothing survives.
"""

import re

ESCAPE_TOKEN = re.compile(r'\\x[0-9a-fA-F]{2}')
NON_ALNUM = re.compile(r'[^a-zA-Z0-9]+')


def slugify(text: str, strip_escapes: bool = False, fallback: str = 'item') -> str:
    """Lower-case alnum+underscore slug; apostrophes vanish, other runs collapse to single `_`."""
    if strip_escapes:
        text = ESCAPE_TOKEN.sub('', text)
    slug = NON_ALNUM.sub('_', re.sub("['\u2019]", '', text)).strip('_').lower()
    return slug or fallback


def unique_slugs(items, prefix: str = '', strip_escapes: bool = False,
                 fallback: str = 'item'):
    """Slugs for `items`, disambiguated with `_1`, `_2`, ... suffixes.

    With an empty prefix the bare slug is used (characters-style); with a
    prefix it is joined by `_` (cards/shop-style).  Numbering matches the
    original per-script implementations: the second occurrence of a base
    slug gets `_1`, the third `_2`, and so on.
    """
    slugs = []
    seen: dict = {}
    for item in items:
        base_slug = slugify(item, strip_escapes=strip_escapes, fallback=fallback)
        base = f'{prefix}_{base_slug}' if prefix else f'{prefix}{base_slug}'
        if base in seen:
            seen[base] += 1
            slugs.append(f'{base}_{seen[base]}')
        else:
            seen[base] = 0
            slugs.append(base)
    return slugs
