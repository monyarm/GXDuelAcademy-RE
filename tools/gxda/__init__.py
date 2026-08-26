"""Shared library for GX Duel Academy build/export tooling.

Modules:
    paths     -- repo layout constants
    jsonc     -- JSON-with-comments loader
    slug      -- GAS label slugs
    textcodec -- Shift-JIS + \\xNN escape codec, GAS string escaping
    cards     -- src/data/card.json access
    asmout    -- assembly emission helpers
    rom       -- original.gba access

Import as `from gxda import ...` with tools/ on sys.path (the format_*.py
scripts get this automatically; standalone use needs PYTHONPATH=tools).
"""
