"""Music: the game's samples as a SoundFont and its songs as MIDI.

Formats and engine behaviour are documented in docs/RE/research/sound_engine.md
(read from the game code: SetVoiceSample, _F_080EFA64, _F_080F0BEC).  The
export is one-way (for listening/editing in a DAW); the ROM bytes are not
rebuilt from it.

SoundFont banks/programs (MIDI CC0 bank select + program change):
  bank 0/1   archive sample n = bank n // 128, program n % 128
  bank 2     pre-archive bank sample n (SFX bank, unused by songs)
  bank 3     PSG: programs 0-3 square duty 12.5/25/50/75 %,
             program 16 + w wave-channel waveform w
  bank 128   program 0: PSG noise kit (key = noise setting)
PCM samples have root key 60 = their recorded rate (note index 0).
"""

import struct

from gxda import paths, region_offsets, rom

MIXER_HZ = 21024                 # rate field 4096 = 21024 Hz (mixer table 0x5EF640, entry 0)
ARCHIVE, DIRECT = 0x1EE230, 0xF2D50
SONGS = 0x191970
SONG_SIZE, TRACKS = 36, 16
PSG_TRACKS = 4                   # tracks 0-3: square 1, square 2, wave, noise
WAVES, WAVES_ALT = 0x5E66C0, 0xF2710   # 16-byte waveforms, [id][volume]
NOISE = 0x5E70C0                 # noise note -> NR43-style setting (u16)
FPS = 16777216 / 280896          # GBA frame rate (sequencer runs once a frame)
PCM_ROOT = 60
PSG_ROOT = 36                    # PSG pitch 0 = GB register 44 = C2
CYCLE = 32                       # samples per cycle of the synthesized PSG waves
CYCLE_RATE = round(CYCLE * 440 * 2 ** ((PCM_ROOT - 69) / 12))   # one cycle = middle C


def _rom() -> bytes:
    if not hasattr(_rom, 'data'):
        _rom.data = rom.read(0, 0x2000000)
    return _rom.data


def _u32(off: int) -> int:
    return struct.unpack('<I', rom.read(off, 4))[0]


def _table(at: int) -> list[int]:
    """File offsets of a run of ROM pointers."""
    out = []
    while paths.ROM_BASE <= (p := _u32(at + 4 * len(out))) < paths.ROM_BASE + 0x2000000:
        out.append(p - paths.ROM_BASE)
    return out


def samples(table: int) -> list[dict]:
    """[dict(rate (Hz), data (signed 8-bit), loop (sample index or None))]."""
    region = rom.current_region()
    out = []
    for off in _table(table):
        rate, length, loop = struct.unpack('<IIi', rom.read_region(region, off, 12))
        out.append(dict(rate=round(rate * MIXER_HZ / 4096),
                        data=rom.read_region(region, off + 12, length & 0x7FFFFFFF),
                        loop=loop if 0 <= loop < length else None))
    return out


def song_count() -> int:
    lo, hi = struct.unpack('<HH', rom.read(SONGS, 4))
    songs_off = region_offsets.offsets_for(rom.current_region()).map_offset(SONGS)
    return ((lo | hi << 16) - paths.ROM_BASE - songs_off) // SONG_SIZE


def song(n: int) -> tuple[int, list[int]]:
    """(data base, 16 track offsets) of song n."""
    rec = rom.read(SONGS + SONG_SIZE * n, SONG_SIZE)
    lo, hi = struct.unpack_from('<HH', rec)
    return (lo | hi << 16) - paths.ROM_BASE, list(struct.unpack_from('<16H', rec, 4))


# ------------------------------------------------------------------ sequencer

def run_track(n: int, t: int, data: bytes, base: int, offsets: list) -> tuple[list, dict]:
    """Play track t of song n once (to its end or the song's loop/end) the
    way _F_080EFA64 does; returns ([event dicts at frame times], info)."""
    tb = offsets[t]                 # track base (relative to the song data); F3 moves it
    pos, ret_base, ret_pos, count = 0, 0, 0, 0
    st = dict(vel=0, inst=0, pitch=0, detune=0, master=128, duty=0)
    events, info = [], {}

    def rd(i):
        return data[base + tb + i]

    def delay(p):
        d = rd(p)
        if d >= 0xF0:
            return rd(p + 1) | rd(p + 2) << 8, p + 3
        if d >= 0xE0:
            return (d & 15) << 8 | rd(p + 1), p + 2
        return d, p + 1

    now, pos = delay(0)            # a track starts with a delay
    for _ in range(200000):
        c = rd(pos)
        p = pos + 1
        ev = None
        if c >= 0xFD:
            if c == 0xFF:
                info['end'] = 'loop' if rd(p) else 'stop'
            events.append(dict(t=now, kind='end'))
            info['length'] = now
            return events, info
        if c >= 0xF0:
            if c == 0xF0:
                v = rd(p)                  # 0-63 left .. 64-127 right
                ev = dict(kind='pan', value=min(127, v))
                p += 1
            elif c == 0xF2:
                v = rd(p)
                if v > 127:
                    st['detune'] = ((v & 15) << 8 | rd(p + 1)) - 0x400
                    p += 2
                else:
                    st['detune'] = v - 64
                    p += 1
                ev = dict(kind='detune', value=st['detune'])
            elif c == 0xF3:            # loop point: re-base the track here
                tb += p + (2 if t >= PSG_TRACKS else 0)
                p = 0
                info.setdefault('loop_start', now)
                ev = dict(kind='loop_start')
            elif c == 0xF1:            # vibrato depth (1/32 semitones at the LFO peak)
                ev = dict(kind='vib', value=rd(p) >> 1)
                p += 1
            elif c == 0xFB:
                st['master'] = rd(p)
                p += 1
            elif c != 0xFC:
                p += 1                 # F4/F5 envelope, F6-FA effects: not exported
        elif c >= 0xE0:                # rest
            ev = dict(kind='off')
        elif c >= 0xA0:                # note events
            if c & 8:
                v, p = rd(p), p + 1
            else:
                v = c & 7
            st['vel'] = v
            if c < 0xC0:               # A0/B0: note on with sample/instrument id
                i, p = rd(p), p + 1
                if i >= 0xF0:
                    i, p = (i & 15) << 8 | rd(p), p + 1
                st['inst'] = i
                off = 0
                if c >= 0xB0:
                    off, p = struct.unpack('b', bytes([rd(p)]))[0] << 5, p + 1
                st['pitch'] = off
                if t < 3:
                    st['duty'] = i
                ev = dict(kind='on')
            elif c < 0xD0:             # C0: retrigger / volume
                ev = dict(kind='on' if t < PSG_TRACKS else 'vol')
            else:                      # D0: set pitch
                v2, p = rd(p), p + 1
                st['pitch'] = v2 << 5 if t <= 2 else v2
                ev = dict(kind='on' if t < PSG_TRACKS else 'vol')
        elif c >= 0x90:                # call: replay events from another position
            ret_base, ret_pos = tb, p + 3
            tb, newpos = offsets[t], rd(p) | rd(p + 1) << 8
            count = rd(p + 2) + (0 if c & 15 == 15 else 1)
            if c & 15 != 15:
                st['duty'] = ((c & 15) - 4) & 0xFF
            p = newpos
            if c & 15 == 15:
                d, pos = delay(p)
                now += d
                continue
        else:                          # 00-8F: PSG duty / length byte
            st['duty'] = (c - 4) & 0xFF if c < 0x80 else ((c & 63) << 6) & 0xFF
        if ev:
            ev.update(t=now, **{k: st[k] for k in ('vel', 'inst', 'pitch', 'detune', 'master', 'duty')})
            events.append(ev)
        if ret_pos:
            count -= 1
            if count == 0:
                tb, p, ret_pos = ret_base, ret_pos, 0
        d, pos = delay(p)
        now += d
    raise ValueError(f'song {n} track {t}: no end')


# ------------------------------------------------------------------ MIDI

VIB = struct.unpack('<256h', rom.read(0x5EF30C, 512))   # vibrato LFO (one sine cycle, x4096)
TPQ = 96                                   # ticks per quarter; 1 tick = 1 frame
MPQN = round(1_000_000 * TPQ / FPS)


def _vlq(v: int) -> bytes:
    out = [v & 0x7F]
    v >>= 7
    while v:
        out.append(v & 0x7F | 0x80)
        v >>= 7
    return bytes(reversed(out))


def _mtrk(events: list) -> bytes:
    body, last = bytearray(), 0
    for tick, msg in sorted(events, key=lambda e: (e[0], e[1][0] & 0xF0 != 0x80)):
        body += _vlq(tick - last) + msg
        last = tick
    body += b'\x00\xff\x2f\x00'
    return b'MTrk' + struct.pack('>I', len(body)) + bytes(body)


def channel_of(t: int) -> int:
    """MIDI channel per track: noise (track 3) on the drum channel 9."""
    order = [0, 1, 2, 9, 3, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15]
    return order[t]


def _psg_program(t: int, st: dict) -> tuple[int, int]:
    if t == 2:
        return 3, 16 + (st['inst'] & 0x7F)
    return 3, (st['duty'] >> 6) & 3


def _vel(amplitude: float) -> int:
    """MIDI velocity for a linear amplitude 0..1 (SoundFont synths
    attenuate by about (velocity / 127)^2)."""
    return max(0, min(127, round(127 * max(0.0, amplitude) ** 0.5)))


def song_midi(n: int, archive_count: int) -> tuple[bytes, dict]:
    """Standard MIDI file of song n (one pass; loop markers if it loops)."""
    base, offsets = song(n)
    data = _rom()
    tracks = [b'']
    meta = [(0, b'\xff\x51\x03' + MPQN.to_bytes(3, 'big')),
            (0, b'\xff\x03' + bytes([len(f'song {n}')]) + f'song {n}'.encode())]
    info_all = {}
    for t in range(TRACKS):
        evs, info = run_track(n, t, data, base, offsets)
        info_all[t] = info
        ch = channel_of(t)
        out = [(0, bytes([0xB0 | ch, 101, 0])), (0, bytes([0xB0 | ch, 100, 0])),
               (0, bytes([0xB0 | ch, 6, 12])), (0, bytes([0xB0 | ch, 38, 0]))]   # bend range 12
        name = f'track {t}'.encode()
        out.append((0, b'\xff\x03' + bytes([len(name)]) + name))
        playing, prog, note_vel = None, None, 1
        depth, phase, last, key_semis, pitch_idx, detune = 0, 0, 0, 0, 0, 0
        bent = None

        def bend_to(tick, semis):
            nonlocal bent
            b = max(0, min(16383, 8192 + round(semis / 12 * 8192)))
            if b != bent:
                out.append((tick, bytes([0xE0 | ch, b & 0x7F, b >> 7])))
                bent = b

        def frames_to(tick):            # vibrato: the LFO steps 24/256 of a cycle per frame
            nonlocal phase, last
            for f in range(last + 1, tick + 1):
                if not depth:
                    phase = 0
                    continue
                phase = (phase + 24) & 255
                if playing is not None and t != 3:
                    bend_to(f, (pitch_idx + detune + VIB[phase] * depth / 4096) / 32 - key_semis)
            last = max(last, tick)
        for e in evs:
            k = e['kind']
            frames_to(e['t'])
            if k == 'vib':
                depth = e['value']
                continue
            if k == 'detune':
                detune = e['value']
                if playing is not None and t != 3:
                    bend_to(e['t'], (pitch_idx + detune) / 32 - key_semis)
                continue
            if playing is not None and k in ('on', 'off', 'end'):
                out.append((e['t'], bytes([0x80 | ch, playing, 0])))
                playing = None
            if k == 'pan':
                out.append((e['t'], bytes([0xB0 | ch, 10, e['value']])))
            if k != 'on' or e['vel'] == 0:
                if k == 'vol' and playing is not None:   # PCM volume change mid-note
                    out.append((e['t'], bytes([0xB0 | ch, 11, min(127, round(127 * e['vel'] / note_vel))])))
                continue
            if t == 3:                                   # noise kit: key = noise setting
                key, bend, want = e['pitch'] & 0x7F, 0, (128, 0)
                vel = _vel(e['vel'] / 15)
            elif t < PSG_TRACKS:
                semis = (e['pitch'] + e['detune']) / 32
                key = PSG_ROOT + round(semis) - (12 if t == 2 else 0)
                bend = semis - round(semis)
                want = _psg_program(t, e)
                vel = _vel(e['vel'] / 15)
            else:
                if e['inst'] >= archive_count:          # past the sample table: plays garbage in-game
                    continue
                semis = (e['pitch'] + e['detune']) / 32
                key = PCM_ROOT + round(semis)
                bend = semis - round(semis)
                want = (e['inst'] // 128, e['inst'] % 128)
                vel = _vel(e['vel'] * e['master'] / 128 / 127)    # volume table 0x5E70CC is linear
            if not 0 <= key <= 127 or vel == 0:
                continue
            if want != prog and t != 3:
                out.append((e['t'], bytes([0xB0 | ch, 0, want[0]])))
                out.append((e['t'], bytes([0xC0 | ch, want[1]])))
                prog = want
            out.append((e['t'], bytes([0xB0 | ch, 11, 127])))
            pitch_idx, detune = e['pitch'], e['detune']
            key_semis = round((pitch_idx + detune) / 32)
            if t != 3:
                bend_to(e['t'], bend)
            out.append((e['t'], bytes([0x90 | ch, key, vel])))
            playing, note_vel = key, max(1, e['vel'])
        tracks.append(_mtrk(out))
    if any('loop_start' in i for i in info_all.values()):
        ls = min(i['loop_start'] for i in info_all.values() if 'loop_start' in i)
        meta.append((ls, b'\xff\x06\x09loopStart'))
        end = max(i.get('length', 0) for i in info_all.values())
        meta.append((end, b'\xff\x06\x07loopEnd'))
    tracks[0] = _mtrk(meta)
    head = b'MThd' + struct.pack('>IHHH', 6, 1, len(tracks), TPQ)
    return head + b''.join(tracks), info_all


# ------------------------------------------------------------------ PSG voices

def square(duty: int) -> bytes:
    """One cycle of a GB square wave (duty 0-3 = 12.5/25/50/75 %), 16-bit."""
    high = CYCLE * (1, 2, 4, 6)[duty] // 8
    return b''.join(struct.pack('<h', 8000 if i < high else -8000) for i in range(CYCLE))


def wave(w: int) -> bytes:
    """One cycle of wave-channel waveform w (full-volume copy), 16-bit."""
    at = (WAVES_ALT + ((w & 0x7F) * 16 + 15) * 16) if w & 0x80 else WAVES + (w * 16 + 15) * 16
    nib = [x for b in rom.read(at, 16) for x in (b >> 4, b & 15)]
    return b''.join(struct.pack('<h', (v - 8) * 2000) for v in nib)


def noise(setting: int, rate: int = 32768, seconds: float = 1.0) -> bytes:
    """GB noise channel output for an NR43-style setting, 16-bit."""
    s, short, r = setting >> 4 & 15, setting >> 3 & 1, setting & 7
    hz = 524288 / (r or 0.5) / 2 ** (s + 1)
    lfsr, out, acc = 0x7FFF, bytearray(), 0.0
    for _ in range(int(rate * seconds)):
        acc += hz / rate
        while acc >= 1:
            acc -= 1
            bit = (lfsr ^ lfsr >> 1) & 1
            lfsr = lfsr >> 1 | bit << 14
            if short:
                lfsr = lfsr & ~0x40 | bit << 6
        out += struct.pack('<h', -6000 if lfsr & 1 else 6000)
    return bytes(out)


def noise_setting(key: int) -> int:
    return struct.unpack('<H', rom.read(NOISE + 2 * key, 2))[0] & 0xFF


# ------------------------------------------------------------------ SoundFont

def soundfont(noise_keys: list[int], wave_ids: list[int]) -> bytes:
    """SF2 with every PCM sample of both banks plus the PSG voices."""
    smp = []   # (name, pcm16, rate, root, loop_start, loop_end or None, pitched)
    for bank, (table, tag) in enumerate(((ARCHIVE, 'arc'), (DIRECT, 'dir'))):
        for i, s in enumerate(samples(table)):
            pcm = b''.join(struct.pack('<h', (b - 256 if b > 127 else b) << 8) for b in s['data'])
            smp.append(dict(name=f'{tag}{i:03d}', pcm=pcm, rate=s['rate'], root=PCM_ROOT,
                            loop=(s['loop'], len(s['data'])) if s['loop'] is not None else None,
                            preset=(bank * 2 + i // 128 if bank == 0 else 2, i % 128 if bank == 0 else i)))
    for d in range(4):
        smp.append(dict(name=f'square{d}', pcm=square(d) * 64, rate=CYCLE_RATE, root=PCM_ROOT,
                        loop=(0, CYCLE * 64), preset=(3, d)))
    for w in wave_ids:
        smp.append(dict(name=f'wave{w}', pcm=wave(w) * 64, rate=CYCLE_RATE, root=PCM_ROOT,
                        loop=(0, CYCLE * 64), preset=(3, 16 + (w & 0x7F))))
    kit = []
    for k in noise_keys:
        kit.append(dict(name=f'noise{k}', pcm=noise(noise_setting(k)), rate=32768, root=k,
                        loop=(0, 32768), key=k))

    sdata, starts = bytearray(), []
    for s in smp + kit:
        starts.append(len(sdata) // 2)
        sdata += s['pcm'] + b'\0' * 92

    def ck(cid, data):
        data = data + b'\0' * (len(data) & 1)
        return struct.pack('<4sI', cid, len(data)) + data

    def lst(cid, parts):
        body = b''.join(parts)
        return struct.pack('<4sI', b'LIST', len(body) + 4) + cid + body

    def name20(s):
        return s.encode('ascii')[:19].ljust(20, b'\0')

    phdr, pbag, pgen, inst, ibag, igen, shdr = (bytearray() for _ in range(7))
    presets = [(s['preset'], f'{s["name"]}', [i]) for i, s in enumerate(smp)]
    presets.append(((128, 0), 'noise kit', list(range(len(smp), len(smp) + len(kit)))))
    presets.sort(key=lambda p: (p[0][0], p[0][1]))
    for pi, ((bank, prog), name, zones) in enumerate(presets):
        phdr += name20(name) + struct.pack('<HHHIII', prog, bank, len(pbag) // 4, 0, 0, 0)
        pbag += struct.pack('<HH', len(pgen) // 4, 0)
        pgen += struct.pack('<HH', 41, pi)            # instrument = same index
        inst += name20(name) + struct.pack('<H', len(ibag) // 4)
        for si in zones:
            s = (smp + kit)[si]
            ibag += struct.pack('<HH', len(igen) // 4, 0)
            lo, hi = (s['key'], s['key']) if 'key' in s else (0, 127)
            igen += struct.pack('<HBB', 43, lo, hi)
            if 'key' in s:
                igen += struct.pack('<HH', 56, 0)        # scaleTuning 0: fixed pitch per key
            igen += struct.pack('<HH', 54, 1 if s['loop'] else 0)
            igen += struct.pack('<HH', 53, si)
    phdr += name20('EOP') + struct.pack('<HHHIII', 0, 0, len(pbag) // 4, 0, 0, 0)
    pbag += struct.pack('<HH', len(pgen) // 4, 0)
    pgen += struct.pack('<HH', 0, 0)
    inst += name20('EOI') + struct.pack('<H', len(ibag) // 4)
    ibag += struct.pack('<HH', len(igen) // 4, 0)
    igen += struct.pack('<HH', 0, 0)
    for si, s in enumerate(smp + kit):
        st = starts[si]
        end = st + len(s['pcm']) // 2
        ls, le = (st + s['loop'][0], st + s['loop'][1]) if s['loop'] else (end - 1, end)
        shdr += name20(s['name']) + struct.pack('<IIIIIBbHH', st, end, ls, le, s['rate'], s['root'], 0, 0, 1)
    shdr += name20('EOS') + struct.pack('<IIIIIBbHH', 0, 0, 0, 0, 0, 0, 0, 0, 0)
    mod = struct.pack('<HHhHH', 0, 0, 0, 0, 0)
    info = lst(b'INFO', [ck(b'ifil', struct.pack('<HH', 2, 1)), ck(b'isng', b'EMU8000\0'),
                         ck(b'INAM', b'Yu-Gi-Oh! GX Duel Academy\0')])
    sdta = lst(b'sdta', [ck(b'smpl', bytes(sdata))])
    pdta = lst(b'pdta', [ck(b'phdr', bytes(phdr)), ck(b'pbag', bytes(pbag)), ck(b'pmod', mod),
                         ck(b'pgen', bytes(pgen)), ck(b'inst', bytes(inst)), ck(b'ibag', bytes(ibag)),
                         ck(b'imod', mod), ck(b'igen', bytes(igen)), ck(b'shdr', bytes(shdr))])
    body = b'sfbk' + info + sdta + pdta
    return b'RIFF' + struct.pack('<I', len(body)) + body


def used_psg(archive_count: int) -> tuple[list[int], list[int]]:
    """(noise keys, wave ids) the songs use."""
    keys, waves = set(), set()
    for n in range(song_count()):
        base, offsets = song(n)
        for t in (2, 3):
            for e in run_track(n, t, _rom(), base, offsets)[0]:
                if e['kind'] == 'on' and e['vel']:
                    (keys.add(e['pitch'] & 0x7F) if t == 3 else waves.add(e['inst']))
    return sorted(keys), sorted(waves)
