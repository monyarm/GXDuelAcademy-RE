#!/usr/bin/env python3
"""Generate sound_tables.S, the sound engine's lookup tables (file
0x5E66C0..0x5EF650, see RE/research/sound_engine.md).  Tables that follow
a formula are computed here (verified exactly against the ROM by the
build); the rest stay labeled original.gba slices:

  sound_waves        0x5E66C0  16-byte GB wave-channel shapes x 16 volumes:
                               nibble round(n * v / 15) of the shape in
                               committed src/data/wave_shapes.json
                               ({"fixed": hex} = the same bytes at every
                               volume; `--export` re-extracts it)
  sound_noise        0x5E70C0  noise settings: 0x8000 | GB NR43 value
  sound_volume       0x5E70CC  [volume 0-255][pan 0-63] output levels
                               (_F_080EFA64 reads [channel volume][left /
                               right pan]): (v * H + K) >> 14 per pan
                               column [H, K] in committed src/data/pan_gains.json
                               (`--export` re-extracts it).  H / 16384 is the
                               pan gain (about p / 61, slightly S-shaped,
                               1 from p = 61); K is a small rounding bias
                               the original float-made table needs (no
                               single bias fits every column)
  sound_unused_psg_mix  0x5EB0CC  nothing reads it: [a][b][c] =
                               (a * b // 15) << 4 | a * c // 15 (GB-style
                               master x left/right nibbles)
  sound_unused_pitch 0x5EC0CC  nothing reads it: 1536 u16
                               round(256 * 2^(n/384))
  sound_pcm_pitch    0x5ECCCC  1536 u16: 4096 * 2^(n/384)
  sound_psg_pitch    0x5ED8CC  2688 u16: 0x8000 | GB frequency register
                               int(2048 - 131072 / f), f = C2 * 2^(n/384)
  sound_psg_steps    0x5EEDCC  per semitone n, 4 down + 4 up fine steps:
                               the PSG pitch at n*32 -+ k, kept at least one
                               register apart and within the neighbouring
                               semitones
  sound_vibrato_lfo  0x5EF30C  256 s16: int(4096 * sin(2 pi i / 256))
  sound_rate_scale   0x5EF50C  per mixing rate: 4096 * rate / 21024
  sound_timer_reload 0x5EF518  per mixing rate: 0x10000 - 2^24 / rate
  sound_channel_map  0x5EF52C  8 bytes 0 0 0 0 11 10 9 8, unread
  sound_channel_rot  0x5EF534  4 rows: channels 0-3, then 4-7 rotated by k
  sound_interleave   0x5EF554  4 rows of 16: (i mod 2^r) * 16/2^r + i / 2^r
  sound_music_index  0x5EF594  music id -> song: 0 for stop / weekday, id - 2
  sound_sfx_index    0x5EF5F4  sound id -> sfx: 0 for stop, id - 1
  sound_rate_tune    0x5EF640  per mixing rate: 4096 * 21024 / rate
The mixing rates are the standard GBA ones (21024 ... 10512 Hz).
"""

import json
import math
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths, rom  # noqa: E402

WAVES = os.path.join(paths.DATA_DIR, 'wave_shapes.json')
PAN_GAINS = os.path.join(paths.DATA_DIR, 'pan_gains.json')
VOLUME_AT, VOLUME_LEVELS, PANS, GAIN_BITS = 0x5E70CC, 256, 64, 14
WAVES_AT, WAVES_END, VOLUMES = 0x5E66C0, 0x5E70C0, 16

C2 = 440 * 2 ** (-33 / 12)
RATES = [21024, 18157, 15768, 13379, 10512]
MUSIC_IDS, SFX_IDS = (0x5EF5F4 - 0x5EF594) // 2, (0x5EF640 - 0x5EF5F4) // 2   # table sizes
PCM_STEPS, PSG_STEPS, LFO_STEPS = 1536, 2688, 256
NOISE_NR43 = [0x00, 0x88, 0x60, 0x00, 0x00, 0x00]


def pcm_pitch(n: int) -> int:
    return round(4096 * 2 ** (n / 384))


def psg_pitch(n: int) -> int:
    return 0x8000 | min(2047, int(2048 - 131072 / (C2 * 2 ** (n / 384))))


def lfo(i: int) -> int:
    return int(4096 * math.sin(2 * math.pi * i / LFO_STEPS))


def scaled(shape: bytes, v: int) -> bytes:
    n = [x for b in shape for x in (b >> 4, b & 15)]
    n = [(x * v + 7) // 15 for x in n]
    return bytes(n[i] << 4 | n[i + 1] for i in range(0, len(n), 2))


def wave_bytes(shape) -> bytes:
    if isinstance(shape, dict):
        return bytes.fromhex(shape['fixed']) * VOLUMES
    return b''.join(scaled(bytes.fromhex(shape), v) for v in range(VOLUMES))


def export_waves() -> None:
    data = rom.read(WAVES_AT, WAVES_END - WAVES_AT)
    shapes = []
    for k in range(0, len(data), 16 * VOLUMES):
        loud = data[k + 16 * (VOLUMES - 1):k + 16 * VOLUMES]
        shapes.append(loud.hex() if wave_bytes(loud.hex()) == data[k:k + 16 * VOLUMES] else {'fixed': loud.hex()})
        assert wave_bytes(shapes[-1]) == data[k:k + 16 * VOLUMES]
    with open(WAVES, 'w', encoding='utf-8') as f:
        json.dump(shapes, f, indent=1)
        f.write('\n')


def volume_bytes(gains: list) -> bytes:
    return bytes((v * h + k) >> GAIN_BITS for v in range(VOLUME_LEVELS) for h, k in gains)


def export_pan_gains() -> None:
    """Per pan column the [H, K] with (v * H + K) >> 14 == table[v][p] for
    every v: the valid H nearest the full-volume level * 16384 / 255, with
    its smallest valid K (the valid K for one H form an interval)."""
    data = rom.read(VOLUME_AT, VOLUME_LEVELS * PANS)
    one = 1 << GAIN_BITS
    gains = []
    for p in range(PANS):
        col = data[p::PANS]
        aim = col[-1] * one // (VOLUME_LEVELS - 1)
        for h in sorted(range(max(0, aim - one // 64), aim + one // 64), key=lambda h: abs(h - aim)):
            lo = max(0, max(x * one - v * h for v, x in enumerate(col)))
            if lo <= min((x + 1) * one - 1 - v * h for v, x in enumerate(col)):
                gains.append([h, lo])
                break
    assert volume_bytes(gains) == data
    with open(PAN_GAINS, 'w', encoding='utf-8') as f:
        f.write('[\n' + ',\n'.join(f' {g}' for g in gains) + '\n]\n')


def psg_steps() -> list[int]:
    def reg(i):
        return psg_pitch(i) & 0x7FF if i >= 0 else int(2048 - 131072 / (C2 * 2 ** (i / 384)))
    out = []
    for n in range(PSG_STEPS // 32):
        b = reg(32 * n)
        down, up = [b], [b]
        for k in (1, 2, 3):
            down.append(max(min(reg(32 * n - k), down[-1] - 1), reg(32 * (n - 1))))
            up.append(min(max(reg(32 * n + k), up[-1] + 1), reg(32 * (n + 1))))
        out += [0x8000 | v for v in down + up]
    return out


def main() -> int:
    if '--export' in sys.argv:
        export_waves()
        export_pan_gains()
        print(f'Extracted {WAVES}, {PAN_GAINS}')
        return 0
    w = asmout.Writer().raw(asmout.header('format_sound_tables.py'))
    with open(WAVES, encoding='utf-8') as f:
        waves = b''.join(wave_bytes(x) for x in json.load(f))
    w.label('sound_waves')
    for i in range(0, len(waves), 16):
        w.raw('    .byte ' + ', '.join(f'0x{b:02X}' for b in waves[i:i + 16]))
    # noise settings n (D0 command on the noise track): GB NR43 value | 0x8000
    # (restart), written to REG_SOUND4CNT_H by _F_080EFA64
    w.label('sound_noise').hwords([0x8000 | v for v in NOISE_NR43])
    with open(PAN_GAINS, encoding='utf-8') as f:
        vol = volume_bytes(json.load(f))
    w.label('sound_volume')
    for i in range(0, len(vol), 16):
        w.raw('    .byte ' + ', '.join(str(b) for b in vol[i:i + 16]))
    w.label('sound_unused_psg_mix').bytes(
        [(a * b // 15) << 4 | a * c // 15 for a in range(16) for b in range(16) for c in range(16)])
    w.label('sound_unused_pitch').hwords([round(256 * 2 ** (n / 384)) for n in range(PCM_STEPS)])
    w.label('sound_pcm_pitch').hwords([pcm_pitch(n) for n in range(PCM_STEPS)])
    w.label('sound_psg_pitch').hwords([psg_pitch(n) for n in range(PSG_STEPS)])
    w.label('sound_psg_steps').hwords(psg_steps())
    w.label('sound_vibrato_lfo').hwords([lfo(i) & 0xFFFF for i in range(LFO_STEPS)])
    w.label('sound_rate_scale').hwords([4096 * r // 21024 for r in RATES]).balign(4)
    w.label('sound_timer_reload').words([0x10000 - round(2 ** 24 / r) for r in RATES])
    w.label('sound_channel_map').bytes([0] * 4 + [11 - k for k in range(4)])   # nothing reads it
    w.label('sound_channel_rot')
    for k in range(4):
        w.bytes([0, 1, 2, 3] + [4 + (i - k) % 4 for i in range(4)])
    w.label('sound_interleave')
    for r in range(4):
        w.bytes([(i % 2 ** r) * (16 >> r) + (i >> r) for i in range(16)])
    w.label('sound_music_index').hwords([0, 0] + list(range(MUSIC_IDS - 2)))
    w.label('sound_sfx_index').hwords([0] + list(range(SFX_IDS - 1)))
    w.label('sound_rate_tune').hwords([4096 * 21024 // r for r in RATES]).balign(16)
    asmout.write_file(paths.generated('sound_tables.S'), w.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())
