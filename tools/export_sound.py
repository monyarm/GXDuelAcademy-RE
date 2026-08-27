#!/usr/bin/env python3
"""Sound archive (MATRIX1) export CLI.

The archive at bus 0x081EE230 holds 172 typed blocks (~4.1 MB): songs
(tracker format), SFX sequences, instrument definitions and PCM sample
banks.  See tools/gxda/sound.py (ported from the yugiohgx-da research
toolchain).

Subcommands:
  info                    print the block table
  blocks DIR              split all blocks to DIR as .bin files
  midi [DIR]              export all songs as .mid (default src/audio/midi)
  samples [DIR]           export sample banks as .wav
  instruments [DIR]       export sfx_instr blocks as .wav
  sfz [DIR]               build SFZ soundfont (all blocks as instruments)
  sf2 PATH                build SF2 soundfont (FluidSynth compatible)
"""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import paths  # noqa: E402
from gxda import sound  # noqa: E402

DEFAULT_OUT = os.path.join(paths.ROOT, 'src', 'audio')


def main(argv):
    if not argv or argv[0] in ('-h', '--help'):
        print(__doc__)
        return 0
    cmd, *rest = argv
    out = DEFAULT_OUT
    sa = sound.SoundArchive()

    if cmd == 'info':
        print(sa.info())
    elif cmd == 'blocks':
        d = rest[0] if rest else os.path.join(out, 'blocks')
        print(f'blocks -> {sa.extract_blocks(d)}')
    elif cmd == 'midi':
        d = rest[0] if rest else os.path.join(out, 'midi')
        exported = sa.export_all_midis(d)
        print(f'{len(exported)} songs -> {d}')
    elif cmd == 'samples':
        d = rest[0] if rest else os.path.join(out, 'samples')
        exported = sa.export_all_samples(d)
        print(f'{len(exported)} sample banks -> {d}')
    elif cmd == 'instruments':
        d = rest[0] if rest else os.path.join(out, 'instruments')
        exported = sa.export_all_instruments(d)
        print(f'{len(exported)} instruments -> {d}')
    elif cmd == 'sfz':
        d = rest[0] if rest else os.path.join(out, 'sfz')
        print(f'sfz -> {sa.build_sfz(d)}')
    elif cmd == 'sf2':
        p = rest[0] if rest else os.path.join(out, 'ygogxda.sf2')
        print(f'sf2 -> {sa.build_sf2(p)}')
    else:
        print(f'unknown command: {cmd}', file=sys.stderr)
        print(__doc__)
        return 1
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
