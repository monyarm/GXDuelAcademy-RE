"""Access to src/data/card.json (the curated card list)."""

import json
import os
import re

from gxda import jsonc, paths, textcodec

REGIONS_JSONC = os.path.join(paths.DATA_DIR, 'regions.jsonc')


def load() -> list:
    with open(paths.CARD_JSON, encoding='utf-8') as f:
        cards = json.load(f)
    assert isinstance(cards, list), 'card.json must be a JSON array'
    return cards


def by_passcode(cards: list | None = None) -> dict:
    """{passcode -> card} index (passcodes are unique keys across tools)."""
    cards = cards if cards is not None else load()
    return {c['passcode']: c for c in cards}


def passcode_to_ordinal(cards: list | None = None) -> dict:
    return {c['passcode']: c['ordinal'] for c in
            (cards if cards is not None else load())}


def key_to_ordinal(key: str, pc_to_ord: dict) -> int:
    """`ORD:<n>` tokens bypass the passcode index (unshipped cards)."""
    if key.startswith('ORD:'):
        return int(key[4:])
    return pc_to_ord[key]


def ordinal_token(key: str, pc_to_ord: dict) -> int:
    """Like key_to_ordinal but asserts unknown non-ORD keys loudly."""
    o = pc_to_ord.get(key)
    if o is None:
        assert key.startswith('ORD:'), key
        o = int(key[4:])
    return o


def art_file_stems(cards: list) -> list:
    """File stems for extracted card artwork, in ROM array order.

    The ROM stores 1201 fixed-stride artwork slots (palettes and
    bitmaps); slot 0 is a dummy and slot i holds card.json[i-1].  Stems
    are the zero-padded passcode; the dummy slot is '_dummy'.
    """
    stems = ['_dummy']
    stems += [str(c['passcode']).zfill(8) for c in cards]
    assert len(stems) == 1201, f'expected 1200 cards, got {len(cards)}'
    assert len(set(stems)) == 1201, 'passcodes are not unique'
    return stems


def region_text_transforms(region: str = 'jp') -> dict:
    """Per-card text transforms from src/data/regions.jsonc (`region` -> `card_text_transforms`)."""
    cfg = jsonc.load_jsonc(REGIONS_JSONC)
    return cfg.get(region, {}).get('card_text_transforms', {})


def _render_glyph_tokens(text: str) -> str:
    """Replace `{{glyph}}` tokens with the decoded glyph character (e.g. `{{plus}}` -> `＋`)."""
    def repl(match):
        pair = textcodec.glyph_by_name(match.group(1))
        if pair is None:
            raise ValueError(f'unknown glyph token {match.group(0)}')
        return textcodec.decode_glyphs(pair)
    return textcodec.TOKEN_SYNTAX.sub(repl, text)


def apply_text_transform(text: str, ops: list) -> str:
    """Apply an ordered list of region text transform operations to a card string."""
    for op in ops:
        kind = op[0]
        if kind == 'strip_name_markup':
            text = re.sub(r'@5"(.*?)"@7', r'\1', text)
            text = _render_glyph_tokens(text)
        elif kind == 'replace':
            if len(op) != 3:
                raise ValueError(f'replace transform needs old and new text: {op!r}')
            text = text.replace(op[1], op[2])
        elif kind == 'slice_from':
            marker = op[1]
            idx = text.find(marker)
            if idx < 0:
                raise ValueError(f'slice_from marker not found: {marker!r}')
            text = text[idx:]
        elif kind == 'set':
            if len(op) != 2:
                raise ValueError(f'set transform needs replacement text: {op!r}')
            text = op[1]
        else:
            raise ValueError(f'unknown card text transform {kind!r}')
    return text


def transformed_card_texts(cards: list, field: str, region: str = 'jp') -> list:
    """Card strings for `field` after applying the region's per-card transforms."""
    transforms = region_text_transforms(region).get(field, {})
    valid = {str(i) for i in range(1, len(cards) + 1)}
    bad = sorted(set(transforms) - valid)
    if bad:
        raise ValueError(f'{region} {field} card transforms reference unknown cards: {bad}')
    out = []
    for i, card in enumerate(cards, 1):
        ops = transforms.get(str(i))
        text = card[field]
        if ops:
            text = apply_text_transform(text, ops)
        out.append(text)
    return out
