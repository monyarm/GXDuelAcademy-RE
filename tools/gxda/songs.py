"""Songs as lossless MIDI files (the source the build rebuilds the song data
from).  Command format: docs/RE/research/sound_engine.md; playback: gxda/music.py.

ROM (file offsets): the song table at 0x191970 (one 36-byte record per
song: u32 data base, 16 u16 track offsets from it), then each song's data
in song order, its tracks stored back to back in the order the MIDI
conductor track records (unused tracks share another track's data).  A
track is `delay (command delay)* end`: every delay and every command
uses its shortest form, so the bytes follow from the commands alone.

MIDI form (one file per song, 1 tick = 1 delay unit = 1 frame at the
song's tempo 256, one MIDI track per game track after the conductor):
  PSG tracks 0-2   D0 v n -> note on (key 36 + n, velocity v * 16 + 15);
                   C0 v -> note on of the current key (retrigger);
                   a D0 that repeats the current key carries a hint meta
  noise track 3    as PSG, key = noise setting n
  PCM tracks 4-15  A0/B0 v id [s] -> bank select + program change (sample
                   id) + note on (key 60 + s, velocity v); C0 v -> CC 7
  all              E0|x -> note off (velocity x); F0 p -> CC 10 (pan);
                   F1 p -> CC 1 (vibrato); F2 p -> pitch bend (1/32
                   semitones, range 12); anything else (PSG length/duty
                   bytes, F3 loop point, F7-F9 effects, the end
                   commands) -> sequencer-specific meta 7F 7D 01 + bytes,
                   with a "loopStart" marker at F3
Program changes on PSG tracks (from the duty bytes), markers, track names
and other controllers are for listening only and ignored on import.  An
edited file re-encodes canonically; events it cannot map are dropped.

A song is called what its file src/audio/music/<name>.mid is.  The layout
meta holds its number ("song") and the name it was exported under: a
renamed file keeps its number, and a copy under another name, next to the
file it was made from, is a new song.  New songs follow the others in the
order of their names."""

import functools
import json
import os
import re
import struct

from gxda import jsonc, music, paths, rom

TABLE, RECORD, TRACKS = music.SONGS, music.SONG_SIZE, 16
PSG, NOISE = music.PSG_TRACKS, 3
PCM_ROOT, PSG_ROOT = 60, 36
TPQ, MPQN = music.TPQ, music.MPQN
META = b'\x7d'                           # MIDI non-commercial manufacturer id
RAW, HINT, LAYOUT = 1, 2, 3


# ------------------------------------------------------------------ bytes

def _delay(data: bytes, p: int) -> tuple[int, int]:
    d = data[p]
    if d >= 0xF0:
        return data[p + 1] | data[p + 2] << 8, p + 3
    if d >= 0xE0:
        return (d & 15) << 8 | data[p + 1], p + 2
    return d, p + 1


def _cmd_len(data: bytes, p: int, t: int) -> int:
    c, q = data[p], p + 1
    if c >= 0xFD:
        return q + (c == 0xFF) - p
    if c >= 0xF0:
        if c == 0xF2:
            q += 2 if data[q] > 127 else 1
        elif c == 0xF3:
            q += 2 if t >= PSG else 0
        elif c != 0xFC:
            q += 1
    elif 0xA0 <= c < 0xE0:
        q += bool(c & 8)
        if c < 0xC0:
            q += 2 if data[q] >= 0xF0 else 1
            q += c >= 0xB0
        elif c >= 0xD0:
            q += 1
    elif 0x90 <= c < 0xA0:
        q += 3
    return q - p


def parse_track(data: bytes, p: int, t: int) -> tuple[list, int]:
    """[(delay, command bytes)] (delay = units before the command), end."""
    out = []
    d, p = _delay(data, p)
    while True:
        n = _cmd_len(data, p, t)
        cmd = data[p:p + n]
        out.append((d, cmd))
        p += n
        if cmd[0] >= 0xFD:
            return out, p
        d, p = _delay(data, p)


def encode_delay(d: int) -> bytes:
    if d < 0xE0:
        return bytes([d])
    if d < 0x1000:
        return bytes([0xE0 | d >> 8, d & 0xFF])
    return bytes([0xF0, d & 0xFF, d >> 8])


def encode_track(items: list) -> bytes:
    return b''.join(encode_delay(d) + cmd for d, cmd in items)


def note_cmd(base: int, v: int, *rest: int) -> bytes:
    """Canonical A0-DF command: volume in the low bits when < 8."""
    return bytes([base | v] + list(rest)) if v < 8 else bytes([base | 8, v] + list(rest))


def song_count() -> int:
    return music.song_count()


def rom_song(n: int) -> dict:
    """{'tracks': [items or None], 'same': {t: k}, 'order': [t...]}."""
    data = rom.read(0, TABLE + 0x60000)
    base, offs = music.song(n)
    first, tracks, same = {}, [None] * TRACKS, {}
    for t, o in enumerate(offs):
        if o in first:
            same[t] = first[o]
        else:
            first[o] = t
            tracks[t] = parse_track(data, base + o, t)[0]
    order = [first[o] for o in sorted(first)]
    return {'tracks': tracks, 'same': same, 'order': order}


def song_bytes(song: dict) -> tuple[bytes, list[int]]:
    """(song data, 16 track offsets)."""
    data, offs = bytearray(), [0] * TRACKS
    for t in song['order']:
        offs[t] = len(data)
        data += encode_track(song['tracks'][t])
    for t, k in song['same'].items():
        offs[int(t)] = offs[k]
    return bytes(data), offs


# ------------------------------------------------------------------ MIDI

def _vlq(v: int) -> bytes:
    return music._vlq(v)


def _meta(kind: int, payload: bytes) -> bytes:
    body = META + bytes([kind]) + payload
    return b'\xff\x7f' + _vlq(len(body)) + body


def _text(kind: int, s: str) -> bytes:
    b = s.encode('ascii')
    return bytes([0xFF, kind]) + _vlq(len(b)) + b


def _bend(detune: int) -> int:
    return 8192 + round(detune * 8192 / 384)


def _unbend(value: int) -> int:
    return round((value - 8192) * 384 / 8192)


def _track_events(t: int, items: list) -> list[tuple[int, bytes]]:
    ch = music.channel_of(t)
    ev = [(0, _text(3, f'track {t}'))] + [(0, bytes([0xB0 | ch, cc, v])) for cc, v in ((101, 0), (100, 0), (6, 12))]
    now, key, duty = 0, None, 0

    def raw(cmd):
        ev.append((now, _meta(RAW, cmd)))

    for d, cmd in items:
        now += d
        c = cmd[0]
        fam = c & 0xF0
        v = (cmd[1] if c & 8 else c & 7) if 0xA0 <= c < 0xE0 else 0
        body = cmd[2:] if 0xA0 <= c < 0xE0 and c & 8 else cmd[1:]
        if t < PSG and fam == 0xD0 and len(body) == 1 and note_cmd(0xD0, v, body[0]) == cmd:
            k = body[0] if t == NOISE else PSG_ROOT + body[0]
            if k < 128:
                if k == key:
                    ev.append((now, _meta(HINT, b'')))
                ev.append((now, bytes([0x90 | ch, k, v * 16 + 15 if t != NOISE else v * 16 + 15])))
                key = k
                continue
        if t < PSG and fam == 0xC0 and not body and key is not None and note_cmd(0xC0, v) == cmd:
            ev.append((now, bytes([0x90 | ch, key, v * 16 + 15])))
            continue
        if t >= PSG and fam in (0xA0, 0xB0) and 0 < v < 128:   # velocity 0 would read as note off
            sid = body[0]
            if sid < 0xF0 and note_cmd(fam, v, *body) == cmd:
                k = PCM_ROOT + (struct.unpack('b', body[1:2])[0] if fam == 0xB0 else 0)
                if 0 <= k < 128 and (fam == 0xA0) == (k == PCM_ROOT):
                    ev += [(now, bytes([0xB0 | ch, 0, sid >> 7])), (now, bytes([0xC0 | ch, sid & 0x7F])),
                           (now, bytes([0x90 | ch, k, v]))]
                    key = k
                    continue
        if t >= PSG and fam == 0xC0 and not body and v < 128 and note_cmd(0xC0, v) == cmd:
            ev.append((now, bytes([0xB0 | ch, 7, v])))
            continue
        if fam == 0xE0 and key is not None:
            ev.append((now, bytes([0x80 | ch, key, c & 15])))
            continue
        if c in (0xF0, 0xF1) and cmd[1] < 128:
            ev.append((now, bytes([0xB0 | ch, 10 if c == 0xF0 else 1, cmd[1]])))
            continue
        if c == 0xF2 and len(cmd) == 2 and cmd[1] < 128:
            b = _bend(cmd[1] - 64)
            ev.append((now, bytes([0xE0 | ch, b & 0x7F, b >> 7])))
            continue
        if c == 0xF3:
            ev.append((now, _text(6, 'loopStart')))
        if t < PSG and c < 0x90:            # PSG length/duty byte: also a program for listening
            duty = (c - 4) & 0xFF if c < 0x80 else ((c & 63) << 6) & 0xFF
            bank, prog = music._psg_program(t, {'duty': duty, 'inst': 0})
            ev += [(now, bytes([0xB0 | ch, 0, bank])), (now, bytes([0xC0 | ch, prog]))]
        raw(cmd)
    return ev


def _mtrk(events: list) -> bytes:
    body, last = bytearray(), 0
    for tick, msg in events:                 # already in order
        body += _vlq(tick - last) + msg
        last = tick
    body += b'\x00\xff\x2f\x00'
    return b'MTrk' + struct.pack('>I', len(body)) + bytes(body)


def _layout_meta(layout: dict) -> bytes:
    return _meta(LAYOUT, json.dumps(layout, separators=(',', ':')).encode())


def to_midi(song: dict) -> bytes:
    layout = _layout_meta({'order': song['order'], 'same': {str(k): v for k, v in song['same'].items()},
                           **{k: song[k] for k in ('song', 'name') if k in song}})
    conductor = [(0, b'\xff\x51\x03' + MPQN.to_bytes(3, 'big')), (0, layout)]
    tracks = [_mtrk(conductor)]
    for t in range(TRACKS):
        tracks.append(_mtrk(_track_events(t, song['tracks'][t] or [])))
    return b'MThd' + struct.pack('>IHHH', 6, 1, len(tracks), TPQ) + b''.join(tracks)


def _read_events(chunk: bytes) -> list[tuple[int, bytes]]:
    """(tick, message) with running status expanded."""
    out, p, now, status = [], 0, 0, 0
    while p < len(chunk):
        d = 0
        while True:
            b = chunk[p]
            p += 1
            d = d << 7 | b & 0x7F
            if not b & 0x80:
                break
        now += d
        b = chunk[p]
        if b == 0xFF or b in (0xF0, 0xF7):
            start = p
            p += 2 if b == 0xFF else 1
            n = 0
            while True:
                x = chunk[p]
                p += 1
                n = n << 7 | x & 0x7F
                if not x & 0x80:
                    break
            p += n
            out.append((now, chunk[start:p]))
            continue
        if b & 0x80:
            status, p = b, p + 1
        n = 1 if status & 0xF0 in (0xC0, 0xD0) else 2
        out.append((now, bytes([status]) + chunk[p:p + n]))
        p += n
    return out


def _meta_payload(msg: bytes) -> tuple[int, bytes] | None:
    if msg[:2] != b'\xff\x7f':
        return None
    p, n = 2, 0
    while True:
        x = msg[p]
        p += 1
        n = n << 7 | x & 0x7F
        if not x & 0x80:
            break
    body = msg[p:p + n]
    return (body[1], body[2:]) if body[:1] == META else None


def _track_items(t: int, events: list) -> list:
    items, last, key, hint, bank, prog = [], 0, None, False, 0, None

    def add(now, cmd):
        nonlocal last
        items.append((now - last, cmd))
        last = now

    for now, msg in events:
        m = _meta_payload(msg)
        if m:
            kind, payload = m
            if kind == RAW:
                add(now, payload)
            elif kind == HINT:
                hint = True
            continue
        s = msg[0] & 0xF0
        if msg[0] >= 0xF0:
            continue
        if s == 0x90 and msg[2] == 0:
            s = 0x80
        if s == 0x90:
            k, vel = msg[1], msg[2]
            if t < PSG:
                v = min(7, vel >> 4) if vel >= 15 else 0
                if k != key or hint:
                    add(now, note_cmd(0xD0, v, k if t == NOISE else k - PSG_ROOT))
                else:
                    add(now, note_cmd(0xC0, v))
                hint = False
            else:
                sid = bank << 7 | (prog or 0)
                off = k - PCM_ROOT
                add(now, note_cmd(0xA0, vel, sid) if off == 0 else note_cmd(0xB0, vel, sid, off & 0xFF))
                prog = None
            key = k
        elif s == 0x80:
            add(now, bytes([0xE0 | msg[2] & 15]))
        elif s == 0xB0:
            cc, val = msg[1], msg[2]
            if cc == 0:
                bank = val
            elif cc == 7 and t >= PSG:
                add(now, note_cmd(0xC0, val))
            elif cc == 10:
                add(now, bytes([0xF0, val]))
            elif cc == 1:
                add(now, bytes([0xF1, val]))
        elif s == 0xC0:
            prog = msg[1]
        elif s == 0xE0:
            add(now, bytes([0xF2, _unbend(msg[1] | msg[2] << 7) + 64]))
    return items


def _chunks(data: bytes) -> list:
    assert data[:4] == b'MThd', 'not a MIDI file'
    ntrk = struct.unpack('>H', data[10:12])[0]
    p, chunks = 14, []
    while p < len(data) and len(chunks) < ntrk:
        n = struct.unpack('>I', data[p + 4:p + 8])[0]
        chunks.append(data[p + 8:p + 8 + n])
        p += 8 + n
    return chunks


def _layout(conductor: bytes) -> dict:
    layout = None
    for _, msg in _read_events(conductor):
        m = _meta_payload(msg)
        if m and m[0] == LAYOUT:
            layout = json.loads(m[1])
    assert layout, 'missing the song layout meta (conductor track)'
    return layout


def from_midi(data: bytes) -> dict:
    chunks = _chunks(data)
    layout = _layout(chunks[0])
    same = {int(k): v for k, v in layout['same'].items()}
    tracks = [None if t in same else _track_items(t, _read_events(chunks[1 + t])) for t in range(TRACKS)]
    return {'tracks': tracks, 'same': same, 'order': layout['order']}


# ---- the files

DIR = os.path.join(paths.ROOT, 'src', 'audio', 'music')
NAMES = os.path.join(paths.DATA_DIR, 'song_names.jsonc')     # only for exporting


def _write(path: str, data: bytes):
    with open(f'{path}.{os.getpid()}', 'wb') as f:           # several tools may export at once
        f.write(data)
    os.replace(f.name, path)


def _numbered(data: bytes, n: int, name: str) -> bytes:
    """The MIDI file with the number and name in its layout meta."""
    chunks = _chunks(data)
    layout = _layout(chunks[0]) | {'song': n, 'name': name}
    events = [(t, _layout_meta(layout) if (m := _meta_payload(msg)) and m[0] == LAYOUT else msg)
              for t, msg in _read_events(chunks[0]) if msg[:2] != b'\xff\x2f']       # _mtrk adds the end
    return data[:14] + _mtrk(events) + data[14 + 8 + len(chunks[0]):]


def order(layouts: dict) -> list:
    """The names of the songs by number.  layouts: file name -> layout."""
    by_number, new = {}, []
    for name, layout in sorted(layouts.items()):
        by_number.setdefault(layout.get('song'), []).append(name)
    new += by_number.pop(None, [])
    for n, names in by_number.items():
        own = next((name for name in names if name == layouts[name].get('name')), names[0])
        new += [name for name in names if name != own]
        by_number[n] = own
    assert sorted(by_number) == list(range(len(by_number))), 'src/audio/music: a song is missing'
    return [by_number[n] for n in sorted(by_number)] + sorted(new)


def _layouts(directory: str) -> dict:
    out = {}
    for f in sorted(os.listdir(directory)) if os.path.isdir(directory) else []:
        if f.endswith('.mid'):
            assert re.fullmatch('[a-z][a-z0-9_]*', f[:-4]), f'{directory}/{f}: only a-z, 0-9 and _ in the name of a song'
            with open(os.path.join(directory, f), 'rb') as file:
                out[f[:-4]] = _layout(_chunks(file.read())[0])
    return out


def export(directory: str = DIR, force: bool = False):
    """Write the songs that have no file; a song_NN.mid from before the files had names is renamed."""
    os.makedirs(directory, exist_ok=True)
    have = {} if force else {layout.get('song') for layout in _layouts(directory).values()}
    for n, name in enumerate(jsonc.load_jsonc(NAMES)):
        old = os.path.join(directory, f'song_{n:02d}.mid')
        if n in have:
            continue
        if os.path.exists(old) and not force:
            with open(old, 'rb') as f:
                data = _numbered(f.read(), n, name)
        else:
            data = to_midi(rom_song(n) | {'song': n, 'name': name})
        _write(os.path.join(directory, f'{name}.mid'), data)
        if os.path.exists(old) and name != f'song_{n:02d}':
            os.remove(old)


@functools.cache
def names() -> list:
    """The names of the songs by number, extracting the missing ones."""
    layouts = _layouts(DIR)
    if not set(range(song_count())) <= {layout.get('song') for layout in layouts.values()}:
        export()
        layouts = _layouts(DIR)
    return order(layouts)
