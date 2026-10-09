#!/usr/bin/env python3
"""Sound archive (MATRIX1) export/import CLI.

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
  direct [DIR]            export the pre-archive PCM bank (default src/audio/direct)
  sfz [DIR]               build SFZ soundfont (all blocks as instruments)
  sf2 PATH                build SF2 soundfont (FluidSynth compatible)
  import midi DIR         import songs from .mid files (with SysEx or sidecar .json)
  import samples DIR      import sample banks and instruments from .wav files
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
    elif cmd == 'direct':
        d = rest[0] if rest else os.path.join(out, 'direct')
        os.makedirs(d, exist_ok=True)
        for i, pcm in enumerate(sound.direct_samples()):
            sound.SoundArchive._write_wav(os.path.join(d, f'direct_{i:02d}.wav'), pcm, 16000)
        print(f'{sound.DIRECT_COUNT} direct samples -> {d}')
    elif cmd == 'sfz':
        d = rest[0] if rest else os.path.join(out, 'sfz')
        print(f'sfz -> {sa.build_sfz(d)}')
    elif cmd == 'sf2':
        p = rest[0] if rest else os.path.join(out, 'ygogxda.sf2')
        print(f'sf2 -> {sa.build_sf2(p)}')
    elif cmd == 'import':
        if not rest:
            print('usage: export_sound.py import <midi|samples> [DIR]',
                  file=sys.stderr)
            return 1
        subcmd, *rest2 = rest
        if subcmd == 'midi':
            d = rest2[0] if rest2 else os.path.join(out, 'midi')
            imported = sa.import_all_songs_from_midi(d)
            print(f'{len(imported)} songs imported from {d}')
        elif subcmd == 'samples':
            d = rest2[0] if rest2 else os.path.join(out, 'samples')
            imported = sa.import_all_samples_from_wav(d)
            print(f'{len(imported)} samples imported from {d}')
        else:
            print(f'unknown import subcommand: {subcmd}', file=sys.stderr)
            return 1
    else:
        print(f'unknown command: {cmd}', file=sys.stderr)
        print(__doc__)
        return 1
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
