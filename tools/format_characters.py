#!/usr/bin/env python3
"""
Generates the character-roster data from src/data/characters.json.

Outputs (all in tmp/generated/):
  roster_en_names.S   Labeled EN full-name and short-name strings, included
                      in place of the hand-written name runs inside
                      src/asm/data/text/system_string.S.
  roster_en_tables.S  The two 36-entry pointer tables at file offsets
                      0x17F0BC8 (full names) and 0x17F0C58 (short names),
                      emitted as absolute `.word label` references.
  roster_en_bios.S / roster_en_bio_ptrs.S
                      "bio" strings (system_string.S) and their table
                      (file 0x17F3360), ordered by "bio_slot".
  roster_en_duel_replies.S / roster_en_duel_reply_ptrs.S
                      "duel_accept"/"duel_decline" strings, interleaved per
                      character (event_data.S), and the accept and decline
                      tables (file 0x17F31EC / 0x17F320C), indexed by array
                      position up to the last character with replies; 0 for
                      characters without.
  roster_en_duel_quotes.S / roster_en_duel_quote_table.S
                      "duel_quotes" in-duel lines (system_string.S, situation
                      by situation in character order) and their table (file
                      0x17D8364): the u16 "duel_portrait" per character (the
                      character id when absent), then one row of 8-byte
                      records {u16 flag, u8 expression, u8 0, text} per
                      situation of src/data/duel_quote_situations.jsonc, after
                      an unused first row; characters without quotes point at
                      the shared empty string `quote_none`.

Conventions (derived from the original ROM):
  - Array order in characters.json is character-ID order; the tables cover
    IDs 5..40, so index 0 in the JSON is ID 5.
  - Empty entries ({} in the JSON) are "reserved." slots: both table
    entries point at the shared "reserved." string that happens to be the
    first string of the system_strings blob (label `system_strings`),
    EXCEPT ID 5's short-name slot, which points at a blank string inside
    debug_strings.S (label `roster_short_empty`).
  - Entries without names.short alias their full-name string for the
    short table (the original ROM does this for Dimitri, Torrey, Shadow
    Duelist, Sadie and Proctor).  A names.short equal to names.en is still
    stored as its own string, as the ROM does for e.g. Sartyr.
"""

import json
import os

from gxda import asmout, cdata, eventtext, jsonc, paths, strtab
from gxda.slug import unique_slugs

CHARACTERS_JSON = paths.CHARACTERS_JSON
GENERATED_DIR = paths.GENERATED_DIR
NAMES_OUT = paths.generated('include/cdata/roster_en_names.inc')
TABLES_OUT = paths.generated('c_src/roster_en_tables.c')
BIO_PTRS_OUT = paths.generated('c_src/roster_en_bio_ptrs.c')
REPLY_PTRS_OUT = paths.generated('c_src/roster_en_duel_reply_ptrs.c')

FIRST_CHARACTER_ID = 5

# Shared labels defined outside the generated files.
RESERVED_LABEL = 'system_strings'      # first string of system_strings blob
SHORT_EMPTY_LABEL = 'roster_short_empty'  # blank in debug_strings.S


def _unique_slugs(values, prefix):
    return unique_slugs(values, prefix=prefix, strip_escapes=False,
                        fallback='unnamed')


def generate(characters: list):
    ids = list(range(FIRST_CHARACTER_ID, FIRST_CHARACTER_ID + len(characters)))
    full_slugs = _unique_slugs([c.get('names', {}).get('en', '') for c in characters], '')
    short_slugs = _unique_slugs([c.get('names', {}).get('short', '') for c in characters], '')

    names = cdata.CData()
    tables = cdata.CData().balign(4)

    # Full-name strings and full table.
    full_entries = []           # (id, label or reserved-marker)
    for cid, card, slug in zip(ids, characters, full_slugs):
        card_names = card.get('names', {})
        if 'en' not in card_names:   # reserved slot (may still carry a portrait name)
            full_entries.append((cid, RESERVED_LABEL))
            continue
        label = f'char_full_{slug}'
        names.label(label)
        names.asciz_text(card_names['en'])
        names.balign(2)
        full_entries.append((cid, label))

    # Short-name strings: only entries whose short text is stored separately.
    short_entries = []
    for cid, card, fslug, sslug in zip(ids, characters, full_slugs, short_slugs):
        card_names = card.get('names', {})
        if 'en' not in card_names:   # reserved slot (may still carry a portrait name)
            short_entries.append((cid, SHORT_EMPTY_LABEL if cid == FIRST_CHARACTER_ID
                                  else RESERVED_LABEL))
            continue
        if 'short' not in card_names:   # short-name table reuses the full name
            short_entries.append((cid, f'char_full_{fslug}'))
            continue
        label = f'char_short_{sslug}'
        names.label(label)
        names.asciz_text(card_names['short'])
        names.balign(2)
        short_entries.append((cid, label))

    def emit_ptrs(label, entries):
        tokens = [entry for _, entry in entries]
        tables.label(label).expr_words([f'(u32){entry}' for entry in tokens], tokens)

    emit_ptrs('char_full_name_ptrs', full_entries)
    emit_ptrs('char_short_name_ptrs', short_entries)
    return (names.render('format_characters.py', include_header=False),
            tables.render('format_characters.py'))


def generate_bios(characters: list) -> tuple[str, str]:
    bios = sorted((c['bio_slot'], c['bio']) for c in characters if 'bio' in c)
    assert [slot for slot, _ in bios] == list(range(len(bios))), 'bio_slot gaps'
    w = cdata.CData()
    labels = strtab.emit_strings(w, 'char_bio', [b for _, b in bios])
    t = cdata.CData().label('char_bio_table')
    t.expr_words([f'(u32){label}' for label in labels], labels)
    return (w.render('format_characters.py', include_header=False),
            t.render('format_characters.py'))


def duel_replies_cdata(characters: list, region: str = None):
    """CData for the duel accept/decline replies plus the two pointer lists."""
    cd = cdata.CData()
    accept, decline = [], []
    last = max(i for i, c in enumerate(characters) if 'duel_accept' in c)
    for i, c in enumerate(characters[:last + 1]):
        for key, table in (('duel_accept', accept), ('duel_decline', decline)):
            if key in c:
                text = c.get(f'{key}_jp', c[key]) if region == 'jp' else c[key]
                text = [eventtext.encode_mail(line, region or 'us', f'characters.json: {key} of {i}')
                        for line in ([text] if isinstance(text, str) else text)]
                table += strtab.emit_strings(cd, f'char_{key}_{i}', [text], region)
            else:
                table.append(0)
    return cd, accept, decline


def generate_duel_replies(characters: list) -> tuple[object, str]:
    cd, accept, decline = duel_replies_cdata(characters)
    t = cdata.CData()
    for label, entries in (('char_duel_accept_table', accept),
                           ('char_duel_decline_table', decline)):
        exprs = ['0' if not entry else f'(u32){entry}' for entry in entries]
        externs = {entry for entry in entries if entry}
        t.label(label).expr_words(exprs, externs)
    return cd, t.render('format_characters.py')

def generate_duel_quotes(characters: list) -> tuple[str, str]:
    situations = jsonc.load_jsonc(os.path.join(paths.DATA_DIR, 'duel_quote_situations.jsonc'))
    w = cdata.CData()
    t = cdata.CData().label('char_duel_portraits')
    t.hwords16([c.get('duel_portrait', i) for i, c in enumerate(characters)])
    t.label('char_duel_quote_table')
    for _ in range(len(characters)):
        t.hwords16([0, 0]).expr_words(['(u32)quote_none'], ['quote_none'])
    for situation in situations:
        for i, c in enumerate(characters):
            q = c.get('duel_quotes', {}).get(situation)
            if q is None:
                assert 'duel_quotes' not in c, f'character {i}: no "{situation}" line'
                t.hwords16([0, 0]).expr_words(['(u32)quote_none'], ['quote_none'])
                continue
            q = q if isinstance(q, dict) else {'text': q}
            label = f'char_quote_{situation}_{i}'
            w.label(label).asciz_text(strtab.join_lines(q['text'])).balign(2)
            t.hwords16([q.get('flag', 0)]).bytes([q.get('expression', 0), 0])
            t.expr_words([f'(u32){label}'], [label])
    return (w.render('format_characters.py', include_header=False),
            t.render('format_characters.py'))


def main():
    with open(CHARACTERS_JSON, encoding='utf-8') as f:
        characters = json.load(f)
    assert isinstance(characters, list)

    names, tables = generate(characters)
    bios_text, bio_ptrs = generate_bios(characters)
    _, reply_ptrs = generate_duel_replies(characters)
    quotes_text, quote_table = generate_duel_quotes(characters)
    outputs = [
        (NAMES_OUT, names),
        (TABLES_OUT, tables),
        (paths.generated('include/cdata/roster_en_bios.inc'), bios_text),
        (BIO_PTRS_OUT, bio_ptrs),
        (REPLY_PTRS_OUT, reply_ptrs),
        (paths.generated('include/cdata/roster_en_duel_quotes.inc'), quotes_text),
        (paths.generated('c_src/roster_en_duel_quote_table.c'), quote_table),
    ]
    for path, content in outputs:
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, 'w', encoding='utf-8') as f:
            f.write(content)
        print(f'Generated {path}')


if __name__ == '__main__':
    main()
