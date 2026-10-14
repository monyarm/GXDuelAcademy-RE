#!/usr/bin/env python3
"""Generate music.S (the song table at file 0x191970 and every song's data)
from the lossless MIDI files src/audio/music/song_NN.mid (gxda/songs.py);
the song data is written to tmp/generated/music/song_NN.bin."""

import os
import struct
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths, songs  # noqa: E402

MIDI_DIR = os.path.join(paths.ROOT, 'src', 'audio', 'music')


def main() -> int:
    n = songs.song_count()
    if any(not os.path.exists(os.path.join(MIDI_DIR, f'song_{i:02d}.mid')) for i in range(n)):
        subprocess.run([sys.executable, os.path.join(paths.ROOT, 'tools', 'export_sound.py'), 'midi'], check=True)
    os.makedirs(paths.generated('music'), exist_ok=True)
    w = asmout.Writer().raw(asmout.header('format_music.py')).label('song_table')
    data = []
    for i in range(n):
        with open(os.path.join(MIDI_DIR, f'song_{i:02d}.mid'), 'rb') as f:
            song = songs.from_midi(f.read())
        blob, offs = songs.song_bytes(song)
        data.append(blob)
        w.words([f'song_data_{i:02d}']).hwords(offs)
    for i, blob in enumerate(data):
        with open(paths.generated(f'music/song_{i:02d}.bin'), 'wb') as f:
            f.write(blob)
        w.label(f'song_data_{i:02d}').raw(f'    .incbin "music/song_{i:02d}.bin"')
    asmout.write_file(paths.generated('music.S'), w.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())
