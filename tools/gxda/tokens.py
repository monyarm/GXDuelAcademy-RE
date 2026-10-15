"""Token cards: layout and loading of src/data/tokens.json.

ROM (file offsets):
  0x10A0490  name pool: every name .asciz padded to 2 bytes (an unnamed
             token has an empty string), in record order
  0x10A053E  records, 16 bytes: u16 ordinal, u16 name offset (twice, both
             the same), u16 art index (record position + 1), u8 attribute,
             u8 race, u16 level, u16 atk, u16 def; padded to 4
  0x10A0610  art pointer table, one per art index; entry 0 repeats entry 1
  0x10A0648  art, per token 64-color palette (128 B) + 80x80 8bpp bitmap
  0x10B51C8  thumbnails, 32x32 8bpp (1024 B) per art index incl. dummy 0
  0x10B89C8  thumbnail palettes, 32 colors (64 B) per art index incl. 0
Record count = (art pointer table - records) // 16.

Unused JP data (left from the Japanese build, before the EN data):
  0x10A01C4  JP name pool (glyph pairs, gxda.textcodec decode_jp), per
             token its name then its kana reading, each padded to 2 bytes
  0x10A03BE  JP records: as the EN records with the name and reading offsets
  0x10A048E  u16 token count"""

import json
import os

from gxda import paths

JSON = os.path.join(paths.DATA_DIR, 'tokens.json')
NAMES, RECORDS, ART_TABLE = 0x10A0490, 0x10A053E, 0x10A0610
JP_NAMES, JP_RECORDS = 0x10A01C4, 0x10A03BE
RECORD = 16
COUNT = (ART_TABLE - RECORDS) // RECORD
ART, ART_PAL, ART_BMP = 0x10A0648, 128, 6400
THUMBS, THUMB_PALS, THUMB_BMP, THUMB_PAL = 0x10B51C8, 0x10B89C8, 1024, 64


ART_DIR, THUMB_DIR = 'cards/tokens', 'card_thumbs/tokens'   # under src/png


def stem(token: dict) -> str:
    """Image file stem: the token name without the implied " Token", or
    ord_<ordinal> for unnamed tokens."""
    return token['name'].removesuffix(' Token') or f"ord_{token['ordinal']}"


def load() -> list:
    with open(JSON, encoding='utf-8') as f:
        return json.load(f)
