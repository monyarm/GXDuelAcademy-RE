#!/usr/bin/env python3
"""Generate sound_tables.S, the sound engine's lookup tables (file
0x5E66C0..0x5EF650, see RE/research/sound_engine.md).  Tables that follow
a formula are computed here (verified exactly against the ROM by the
build); the rest stay labeled original.gba slices:

  sound_waves        0x5E66C0  16-byte GB wave-channel shapes      (raw)
  sound_noise        0x5E70C0  noise settings                       (raw)
  sound_volume       0x5E70CC  64-column volume/pan rows           (raw)
  sound_pcm_pitch    0x5ECCCC  1536 u16: 4096 * 2^(n/384)
  sound_psg_pitch    0x5ED8CC  2688 u16: 0x8000 | GB frequency register
                               int(2048 - 131072 / f), f = C2 * 2^(n/384)
  sound_psg_steps    0x5EEDCC  per semitone, 4 down + 4 up fine steps
                               (hand-tuned at the top end)          (raw)
  sound_vibrato_lfo  0x5EF30C  256 s16: int(4096 * sin(2 pi i / 256))
  (misc)             0x5EF50C  small engine tables + mixer tuning   (raw)
"""

import math
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths  # noqa: E402

C2 = 440 * 2 ** (-33 / 12)
PCM_STEPS, PSG_STEPS, LFO_STEPS = 1536, 2688, 256


def pcm_pitch(n: int) -> int:
    return round(4096 * 2 ** (n / 384))


def psg_pitch(n: int) -> int:
    return 0x8000 | min(2047, int(2048 - 131072 / (C2 * 2 ** (n / 384))))


def lfo(i: int) -> int:
    return int(4096 * math.sin(2 * math.pi * i / LFO_STEPS))


def raw(w, label: str, start: int, end: int) -> None:
    w.label(label).raw(f'    .incbin "original.gba", 0x{start:X}, 0x{end - start:X}')


def main() -> int:
    w = asmout.Writer().raw(asmout.header('format_sound_tables.py'))
    raw(w, 'sound_waves', 0x5E66C0, 0x5E70C0)
    raw(w, 'sound_noise', 0x5E70C0, 0x5E70CC)
    raw(w, 'sound_volume', 0x5E70CC, 0x5ECCCC)
    w.label('sound_pcm_pitch').hwords([pcm_pitch(n) for n in range(PCM_STEPS)])
    w.label('sound_psg_pitch').hwords([psg_pitch(n) for n in range(PSG_STEPS)])
    raw(w, 'sound_psg_steps', 0x5EEDCC, 0x5EF30C)
    w.label('sound_vibrato_lfo').hwords([lfo(i) & 0xFFFF for i in range(LFO_STEPS)])
    raw(w, 'sound_misc_tables', 0x5EF50C, 0x5EF650)
    asmout.write_file(paths.generated('sound_tables.S'), w.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())
