#!/usr/bin/env python3
"""Sound archive (MATRIX1) export/import CLI.

The archive at bus 0x081EE230 holds 172 typed blocks (~4.1 MB): songs
(tracker format), SFX sequences, instrument definitions and PCM sample
banks.  See tools/gxda/sound.py (ported from the yugiohgx-da research
toolchain).

Subcommands:
  info                    print the block table
  blocks DIR              split all blocks to DIR as .bin files
  samples [DIR]           every sample of both banks as .wav at its real rate
                          (default src/audio/samples: arc_NNN.wav, dir_NN.wav)
  direct [DIR] [--force]  the pre-archive PCM bank, <name>.wav by sfx_direct.json
                          (default src/audio/direct; the build reads these);
                          existing files are kept unless --force
  sf2 [PATH]              SoundFont of both sample banks + the PSG voices
                          (default src/audio/gxda.sf2)
  midi [DIR] [--force]    every song as a lossless MIDI file for that SoundFont
                          (default src/audio/music/<name>.mid, names from
                          src/data/song_names.jsonc; the build
                          rebuilds the songs from these, gxda/songs.py);
                          existing files are kept unless --force
  preview [DIR]           the older playback-style MIDI rendering (vibrato as
                          pitch bends, mixed volumes; default tmp/music_preview)
The sample/song formats are in docs/RE/research/sound_engine.md (tools/gxda/music.py).
"""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import paths  # noqa: E402
from gxda import music, songs, sound  # noqa: E402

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
    elif cmd == 'samples':
        d = rest[0] if rest else os.path.join(out, 'samples')
        os.makedirs(d, exist_ok=True)
        n = 0
        for tag, table in (('arc', music.ARCHIVE), ('dir', music.DIRECT)):
            for i, smp in enumerate(music.samples(table)):
                sound.SoundArchive._write_wav(os.path.join(d, f'{tag}_{i:03d}.wav'), smp['data'], smp['rate'])
                n += 1
        print(f'{n} samples -> {d}')
    elif cmd == 'direct':
        args = [a for a in rest if not a.startswith('--')]
        d = args[0] if args else sound.DIRECT_DIR
        os.makedirs(d, exist_ok=True)
        rate = music.samples(music.DIRECT)[0]['rate']
        for i, (name, pcm) in enumerate(zip(sound.effect_names(), sound.direct_samples())):
            path, old = os.path.join(d, f'{name}.wav'), os.path.join(d, f'direct_{i:02d}.wav')
            if os.path.exists(old) and not os.path.exists(path):
                os.rename(old, path)        # from before the files had names
            if '--force' in rest or not os.path.exists(path):
                sound.SoundArchive._write_wav(path, pcm, rate)
        print(f'{sound.DIRECT_COUNT} direct samples -> {d}')
    elif cmd == 'sf2':
        p = rest[0] if rest else os.path.join(out, 'gxda.sf2')
        keys, waves = music.used_psg(len(music.samples(music.ARCHIVE)))
        with open(p, 'wb') as f:
            f.write(music.soundfont(keys, waves))
        print(f'sf2 -> {p}')
    elif cmd == 'midi':
        args = [a for a in rest if not a.startswith('--')]
        d = args[0] if args else songs.DIR
        songs.export(d, '--force' in rest)
        print(f'{songs.song_count()} songs -> {d}')
    elif cmd == 'preview':
        d = rest[0] if rest else os.path.join(paths.ROOT, 'tmp', 'music_preview')
        os.makedirs(d, exist_ok=True)
        n_arc = len(music.samples(music.ARCHIVE))
        for n in range(music.song_count()):
            with open(os.path.join(d, f'song_{n:02d}.mid'), 'wb') as f:
                f.write(music.song_midi(n, n_arc)[0])
        print(f'{music.song_count()} songs -> {d}')
    else:
        print(f'unknown command: {cmd}', file=sys.stderr)
        print(__doc__)
        return 1
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
