# Research-only tooling

These scripts are one-off analysis aids used during reverse engineering.
They are **not** build inputs — `make` never runs them, and they are not
covered by `tools/selftest.py`. Expect rough edges.

- `bytetoascii.py` — hex/byte dump to ASCII view
- `nibbledecode.py` — 4bpp nibble decoding experiments
- `redundant_bytes.py` — locate byte sequences already covered by incbins
- `card_blob_match.py` — card-blob matching experiments
- `string_fix.py` — SJIS/string table repair experiments (superseded for
  build purposes by `gxda.textcodec`)
- `find_strings.py` — ROM string scanning
- `extractbin.py` — raw blob extraction helper
- `clean_asm.py` — disassembly output cleanup
- `fix_sjis.py` — `.sjis` → `.asciz` downgrade pass over assembly files
  (build pipeline now uses `gxda.textcodec`, which encodes strictly)
