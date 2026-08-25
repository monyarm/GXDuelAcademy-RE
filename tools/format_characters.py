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

Conventions (derived from the original ROM):
  - Array order in characters.json is character-ID order; the tables cover
    IDs 5..40, so index 0 in the JSON is ID 5.
  - Empty entries ({} in the JSON) are "reserved." slots: both table
    entries point at the shared "reserved." string that happens to be the
    first string of the system_strings blob (label `system_strings`),
    EXCEPT ID 5's short-name slot, which points at a blank string inside
    debug_strings.S (label `roster_short_empty`).
  - Entries with "short_uses_full": true alias their full-name string for
    the short table (the original ROM does this for Dimitri, Torrey,
    Sadie and Proctor); every other character has its own short string.
"""

import json
import os
import re

from format_cards import HEADER

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CHARACTERS_JSON = os.path.join(BASE, 'src', 'data', 'characters.json')
GENERATED_DIR = os.path.join(BASE, 'tmp', 'generated')
NAMES_OUT = os.path.join(GENERATED_DIR, 'roster_en_names.S')
TABLES_OUT = os.path.join(GENERATED_DIR, 'roster_en_tables.S')

FIRST_CHARACTER_ID = 5

# Shared labels defined outside the generated files.
RESERVED_LABEL = 'system_strings'      # first string of system_strings blob
SHORT_EMPTY_LABEL = 'roster_short_empty'  # blank in debug_strings.S


def _slugify(name: str) -> str:
    slug = re.sub(r'[^a-zA-Z0-9]+', '_', name).strip('_').lower()
    return slug or 'unnamed'


def _unique_slugs(values, prefix):
    slugs = []
    seen = {}
    for v in values:
        base = f'{prefix}{_slugify(v)}' if not prefix else \
            f'{prefix}_{_slugify(v)}'
        if base in seen:
            seen[base] += 1
            slugs.append(f'{base}_{seen[base]}')
        else:
            seen[base] = 0
            slugs.append(base)
    return slugs


def generate(characters: list):
    ids = list(range(FIRST_CHARACTER_ID, FIRST_CHARACTER_ID + len(characters)))
    full_slugs = _unique_slugs([c.get('en', '') for c in characters], '')
    short_slugs = _unique_slugs([c.get('en_short', '') for c in characters], '')

    names = [HEADER,
             '@ Character roster EN names (see src/data/characters.json).\n'
             '@ Included from system_string.S at the original byte positions.\n']
    tables = [HEADER,
              '@ Roster pointer tables: full names (file 0x17F0BC8) and\n'
              '@ short names (file 0x17F0C58); one .word per character ID.\n'
              '.balign 4\n']

    # Full-name strings and full table.
    full_entries = []           # (id, label or reserved-marker)
    for cid, card, slug in zip(ids, characters, full_slugs):
        if not card:
            full_entries.append((cid, RESERVED_LABEL))
            continue
        label = f'char_full_{slug}'
        names.append(f'{label}:\n')
        en = card['en'].replace('\\', '\\\\').replace('"', '\\"')
        names.append(f'    .asciz "{en}"\n    .balign 2\n')
        full_entries.append((cid, label))

    # Short-name strings: only entries whose short text is stored separately.
    short_entries = []
    for cid, card, fslug, sslug in zip(ids, characters, full_slugs, short_slugs):
        if not card:
            short_entries.append((cid, SHORT_EMPTY_LABEL if cid == FIRST_CHARACTER_ID
                                  else RESERVED_LABEL))
            continue
        if card.get('short_uses_full'):
            short_entries.append((cid, f'char_full_{fslug}'))
            continue
        label = f'char_short_{sslug}'
        names.append(f'{label}:\n')
        sh = card['en_short'].replace('\\', '\\\\').replace('"', '\\"')
        names.append(f'    .asciz "{sh}"\n    .balign 2\n')
        short_entries.append((cid, label))

    tables.append('@ full names\n')
    for cid, entry in full_entries:
        comment = '' if characters[cid - FIRST_CHARACTER_ID] else \
            f'   @ id {cid} reserved.'
        tables.append(f'.word {entry}{comment}\n')
    tables.append('@ short names\n')
    for cid, entry in short_entries:
        comment = ''
        if not characters[cid - FIRST_CHARACTER_ID]:
            comment = f'   @ id {cid} reserved.' + \
                (' (blank)' if cid == FIRST_CHARACTER_ID else '')
        elif characters[cid - FIRST_CHARACTER_ID].get('short_uses_full'):
            comment = f'   @ id {cid} aliases full name'
        tables.append(f'.word {entry}{comment}\n')

    return ''.join(names), ''.join(tables)


def main():
    with open(CHARACTERS_JSON, encoding='utf-8') as f:
        characters = json.load(f)
    assert isinstance(characters, list)

    names, tables = generate(characters)
    with open(NAMES_OUT, 'w', encoding='utf-8') as f:
        f.write(names)
    with open(TABLES_OUT, 'w', encoding='utf-8') as f:
        f.write(tables)
    print(f'Generated {NAMES_OUT}')
    print(f'Generated {TABLES_OUT}')


if __name__ == '__main__':
    main()
