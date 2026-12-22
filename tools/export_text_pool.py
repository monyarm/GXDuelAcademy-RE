#!/usr/bin/env python3
"""Extract src/data/text_pool.json (US) or text_pool_jp.json (JP)
(gitignored, ROM-derived; format in gxda/textpool.py).  Never overwrites
unless --force."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, strtab, textpool  # noqa: E402

import format_text_pool  # noqa: E402


def mail_ids() -> set:
    """The text ids of the PDA mails."""
    with open(os.path.join(paths.DATA_DIR, 'pda_mails.json'), encoding='utf-8') as f:
        return {m['text'] for m in json.load(f)} - {None}


def extract_region(region: str = 'us', force: bool = False) -> int:
    """The strings neither the events nor an id run owns."""
    out_path = textpool.JSON_JP if region == 'jp' else textpool.JSON
    if os.path.exists(out_path) and not force:
        return 0
    owned = format_text_pool.event_texts(region).keys() | textpool.run_ids(region)
    out = {str(i): strtab.split_lines(textpool.rom_text(off, region))
           for i, off in textpool.real_ids(region).items() if i not in owned}
    with open(out_path, 'w', encoding='utf-8') as f:
        json.dump(out, f, ensure_ascii=False, indent=1)
        f.write('\n')
    print(f'Extracted {out_path}')
    return 0


def main() -> int:
    argv = sys.argv[1:]
    force = '--force' in argv
    region = 'us'
    if '--region' in argv:
        region = argv[argv.index('--region') + 1]
    return extract_region(region, force)


if __name__ == '__main__':
    sys.exit(main())
