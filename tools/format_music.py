#!/usr/bin/env python3
"""Generate music.S (the song table at file 0x191970 and every song's data)
from the lossless MIDI files src/audio/music/<name>.mid (gxda/songs.py);
the song data is written to tmp/generated/music/song_NN.bin."""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, paths, songs  # noqa: E402


def main() -> int:
    os.makedirs(paths.generated('music'), exist_ok=True)
    w = cdata.CData().label('song_table')
    data = []
    for i, name in enumerate(songs.names()):
        with open(os.path.join(songs.DIR, f'{name}.mid'), 'rb') as f:
            song = songs.from_midi(f.read())
        blob, offs = songs.song_bytes(song)
        data.append(blob)
        w.expr_words([f'(u32)song_data_{i:02d}'], [f'song_data_{i:02d}']).hwords16(offs)
    for i, blob in enumerate(data):
        with open(paths.generated(f'music/song_{i:02d}.bin'), 'wb') as f:
            f.write(blob)
        w.label(f'song_data_{i:02d}').bytes(blob)
    asmout.write_file(paths.generated('c_src/music.c'),
                      w.render('format_music.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())
