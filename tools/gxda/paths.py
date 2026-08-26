"""Repo layout constants (single source of truth)."""

import os

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SRC_DIR = os.path.join(ROOT, 'src')
DATA_DIR = os.path.join(SRC_DIR, 'data')
ASM_DIR = os.path.join(SRC_DIR, 'asm')
PNG_DIR = os.path.join(SRC_DIR, 'png')
GENERATED_DIR = os.path.join(ROOT, 'tmp', 'generated')
EXTRACT_DIR = os.path.join(ROOT, 'extract')
ROM_PATH = os.path.join(ROOT, 'original.gba')

CARD_JSON = os.path.join(DATA_DIR, 'card.json')
CHARACTERS_JSON = os.path.join(DATA_DIR, 'characters.json')
SHOP_JSON = os.path.join(DATA_DIR, 'shop.json')
UNIONS_JSON = os.path.join(DATA_DIR, 'unions.json')
TYPES_JSON = os.path.join(DATA_DIR, 'races.csv')  # legacy pointer; see gxda.types
TYPE_CSVS = ('races.csv', 'attributes.csv', 'categories.csv',
             'spelltrap_subtypes.csv')
SJIS_EXT_JSON = os.path.join(DATA_DIR, 'sjis_ext.json')
DECKS_DIR = os.path.join(DATA_DIR, 'decks')

ROM_BASE = 0x08000000


def off(bus_addr: int) -> int:
    """GBA bus address -> ROM file offset."""
    assert bus_addr >= ROM_BASE, hex(bus_addr)
    return bus_addr - ROM_BASE


def generated(name: str) -> str:
    return os.path.join(GENERATED_DIR, name)
