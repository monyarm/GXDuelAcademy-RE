"""Sound archive (MATRIX1) parser and exporters.

Ported from the yugiohgx-da research toolchain
(RE/PreviousGames/repos/yugiohgx-da/src/ygogxda/sound.py), adapted to
gxda conventions and with a minimal built-in MIDI writer replacing the
midiutil dependency.

Archive layout (bus addresses; file = bus - 0x08000000):
  0x081EE230  pointer table, 172 words -> blocks
  blocks: 12-byte header {u32 type_id, u32 size_field, u32 marker}
          followed by type-specific data
  archive ends at 0x085E66C0 (start of the post-archive lookup tables)

Block types (type_id -> (name, description)) and the tracker command
tables are unchanged from the reference implementation, which derived
them from Ghidra decompilation of the game's sound engine.
"""

import io
import json
import struct
import wave
from pathlib import Path

from gxda import paths, rom

ARCHIVE_VADDR = 0x081EE230
ARCHIVE_END = 0x5E66C0  # file offset

BLOCK_TYPES = {
    0x1000: ('sample_bank', 'PCM sample data bank'),
    0x0C2D: ('song', 'Song sequence (tracker format)'),
    0x0B6A: ('sfx', 'Sound effect sequence'),
    0x0AA7: ('sfx_instr', 'SFX/instrument definition'),
    0x0F38: ('sequence', 'Sequence data'),
    0x085F: ('sequence_alt', 'Alternate sequence data'),
    0x079C: ('special', 'Special sequence'),
    0x09E4: ('small_seq', 'Small sequence data'),
}

# Estimated parameter counts per command high-nibble for the tracker
# format (from Ghidra decompilation of FUN_080ef2fc).
CMD_PARAMS = {
    0x1: (1, 'note-on with pitch'),
    0x2: (1, 'set frequency'),
    0x3: (1, 'volume fine adjust'),
    0x4: (1, 'volume set'),
    0x5: (1, 'instrument/param'),
    0x6: (0, 'sub-track trigger'),
    0x7: (2, 'frequency/bend'),
    0x8: (1, 'note param'),
    0x9: (1, 'instrument / note param'),
    0xA: (1, 'note/pan'),
    0xB: (2, 'pitch bend'),
    0xC: (1, 'note-on specific'),
    0xD: (1, 'note + param'),
    0xE: (1, 'extended command'),
}

SPECIAL_CMD_PARAMS = {
    0xF0: (0, 'portamento/effect'),
    0xF1: (0, 'reserved'),
    0xF2: (2, 'effect control (value, depth)'),
    0xF3: (2, 'pitch slide (semitones, speed)'),
    0xF4: (2, 'envelope target (target, speed)'),
    0xF5: (0, 'noise mode'),
    0xF6: (1, 'set param'),
    0xF7: (2, 'channel config'),
    0xF8: (1, 'volume/pan set'),
    0xF9: (0, 'stop'),
    0xFA: (0, 'jump short'),
    0xFB: (4, 'jump absolute'),
    0xFC: (1, 'repeat/conditional'),
    0xFD: (0, 'stop track'),
    0xFE: (0, 'end of track'),
    0xFF: (0, 'loop/return'),
}


def _cmd_param_count(cmd):
    if 0x10 <= cmd <= 0xEF:
        return CMD_PARAMS.get((cmd >> 4) & 0xF, (0, ''))[0]
    if 0xF0 <= cmd <= 0xFF:
        return SPECIAL_CMD_PARAMS.get(cmd, (0, ''))[0]
    return 0


def _note_from_param(param):
    """Map a tracker parameter byte to a MIDI note number.

    Top 3 bits = octave (0-7), bottom 5 bits = semitone; octaves map to
    MIDI octaves 2-9.
    """
    return ((param >> 5) & 7) * 12 + (param & 0x1F) + 12


def _param_from_note(note):
    """Reverse of _note_from_param: MIDI note → tracker parameter byte."""
    n = max(0, min(127, note)) - 12
    return ((n // 12) << 5) | (n % 12)


def _encode_cmd_sysex(cmd, params):
    """Encode a tracker command as SysEx data: cmd byte + params."""
    return bytes([cmd]) + bytes(params)


def _decode_cmd_sysex(data):
    """Decode SysEx data back to (cmd, params)."""
    return data[0], list(data[1:])


def events_to_json(header, events):
    """Export song events as a JSON sidecar for lossless round-trip."""
    return {
        'header': {'type_id': header['type_id'],
                   'size_field': header['size_field'],
                   'marker': header['marker']},
        'events': [{'delay': d, 'commands': [[c, p] for c, p in cmds]}
                   for d, cmds in events],
    }


def json_to_events(sidecar):
    """Import events from a JSON sidecar dict."""
    return [(e['delay'], [tuple(c) for c in e['commands']])
            for e in sidecar['events']]


def midi_to_song(midi_path):
    """Reconstruct tracker binary from MIDI + embedded SysEx.

    Returns (header_dict, raw_bytes) ready to write as a block.
    Raises ValueError if no SysEx tracker data is found.
    """
    with open(midi_path, 'rb') as f:
        data = f.read()

    # Find MTrk chunks (skip MThd: 8 + 6 = 14 bytes)
    pos = 0
    while pos + 8 <= len(data) and data[pos:pos + 4] != b'MTrk':
        pos += 1
    tracks = []
    while pos + 8 <= len(data):
        if data[pos:pos + 4] != b'MTrk':
            break
        length = struct.unpack_from('>I', data, pos + 4)[0]
        tracks.append(data[pos + 8:pos + 8 + length])
        pos += 8 + length

    events = []  # (abs_tick, seq_in_tick, bytes)
    seq = 0

    # The final track is the dedicated lossless tracker stream.  Ignore the
    # rendered MIDI track so ordinary MIDI bytes cannot be mistaken for data.
    for track_data in tracks[-1:]:
        tpos = 0
        tick = 0
        running_status = 0
        local_seq = 0
        while tpos < len(track_data):
            # Read variable-length delta
            delta = 0
            while tpos < len(track_data):
                b = track_data[tpos]
                tpos += 1
                delta = (delta << 7) | (b & 0x7F)
                if not (b & 0x80):
                    break
            tick += delta

            if tpos >= len(track_data):
                break
            status = track_data[tpos]
            if status & 0x80:
                tpos += 1
                running_status = status
            else:
                status = running_status

            msg_type = status & 0xF0

            if status == 0xFF:
                # Meta event
                if tpos >= len(track_data):
                    break
                meta_type = track_data[tpos]
                tpos += 1
                mlen = 0
                while tpos < len(track_data):
                    b = track_data[tpos]
                    tpos += 1
                    mlen = (mlen << 7) | (b & 0x7F)
                    if not (b & 0x80):
                        break
                tpos += mlen
                continue

            if status == 0xF0:
                # Standard MIDI SysEx: read data bytes until0xF7 terminator
                sysex_data = bytearray()
                while tpos < len(track_data):
                    b = track_data[tpos]
                    tpos += 1
                    if b == 0xF7:
                        break
                    sysex_data.append(b)
                sysex_data = bytes(sysex_data)
                if (len(sysex_data) >= 2 and sysex_data[0] == 0x7D):
                    # 7-bit decode all bytes after mfr_id
                    raw = sysex_data[1:]
                    decoded = bytearray()
                    for k in range(0, len(raw) - 1, 2):
                        decoded.append((raw[k] << 7) | raw[k + 1])

                    if len(decoded) >= 6 and decoded[0] == 0x01:
                        # New format: full event per SysEx
                        # [sub_id=0x01, tick bytes (32-bit), ncmds, ...]
                        abs_delay = int.from_bytes(decoded[1:5], 'big')
                        ncmds = decoded[5]
                        cmd_pos = 6
                        cmds_list = []
                        for _ in range(ncmds):
                            if cmd_pos >= len(decoded):
                                break
                            c = decoded[cmd_pos]; cmd_pos += 1
                            if cmd_pos >= len(decoded):
                                break
                            np = decoded[cmd_pos]; cmd_pos += 1
                            params = list(decoded[cmd_pos:cmd_pos + np])
                            cmd_pos += np
                            cmds_list.append((c, params))
                        events.append((abs_delay, local_seq,
                                       {'cmds': cmds_list}))
                    elif len(decoded) >= 4 and decoded[0] == 0x00:
                        # Legacy format: single command per SysEx
                        cmd = decoded[2]
                        nparams = decoded[3]
                        params = list(decoded[4:4 + nparams])
                        events.append((tick, local_seq,
                                       {'cmds': [(cmd, params)]}))
                    local_seq += 1
                continue

            if msg_type in (0x80, 0x90, 0xA0, 0xB0, 0xE0):
                tpos += 2
            elif msg_type == 0xC0 or msg_type == 0xD0:
                tpos += 1
            elif status == 0xF2:
                tpos += 2
            elif status == 0xF3:
                tpos += 1
            elif status >= 0xF8:
                pass

    if not events:
        raise ValueError(f'No SysEx tracker data found in {midi_path}')

    events.sort(key=lambda e: (e[0], e[1]))

    # Each event has absolute delay and its commands list
    parsed_events = [(tick, ev['cmds']) for tick, _seq, ev in events]

    # Rebuild raw bytes (convert absolute ticks back to relative delays)
    out = bytearray()
    prev_tick = 0
    for delay, cmds in parsed_events:
        relative_delay = delay - prev_tick
        if relative_delay >= 0xF0:
            out.append(0xF0 | ((relative_delay >> 8) & 0x0F))
            out.append(relative_delay & 0xFF)
        else:
            out.append(relative_delay)
        for cmd, params in cmds:
            out.append(cmd)
            out.extend(params)
        prev_tick = delay

    hdr = {'type_id': 0x0C2D, 'size_field': len(out), 'marker': 0}
    return hdr, bytes(out)


def json_to_song(sidecar):
    """Reconstruct tracker binary from a JSON sidecar dict.

    Returns (header_dict, raw_bytes).
    """
    hdr = sidecar.get('header', {'type_id': 0x0C2D, 'size_field': 0,
                                  'marker': 0})
    events = json_to_events(sidecar)
    out = bytearray()
    for delay, cmds in events:
        if delay >= 0xF0:
            out.append(0xF0 | ((delay >> 8) & 0x0F))
            out.append(delay & 0xFF)
        else:
            out.append(delay)
        for cmd, params in cmds:
            out.append(cmd)
            out.extend(params)
    hdr = dict(hdr)
    hdr['size_field'] = len(out)
    return hdr, bytes(out)


def parse_song_events(data, max_events=0):
    """Parse a song block's data stream into (delay, [(cmd, params)...])."""
    i = 0
    events = []
    n = len(data)
    while i < n:
        if max_events and len(events) >= max_events:
            break
        b = data[i]
        i += 1
        if b >= 0xF0:
            if i >= n:
                break
            delay = ((b & 0x0F) << 8) | data[i]
            i += 1
        else:
            delay = b
        cmds = []
        while i < n:
            b = data[i]
            if b <= 0x0F:
                break  # next event's delay
            i += 1
            params = []
            for _ in range(_cmd_param_count(b)):
                if i >= n:
                    break
                params.append(data[i])
                i += 1
            cmds.append((b, params))
        events.append((delay, cmds))
    return events


def song_events_to_text(events, max_cmds=6):
    lines = []
    for idx, (delay, cmds) in enumerate(events):
        parts = []
        for cmd, params in cmds[:max_cmds]:
            label = f'0x{cmd:02X}'
            if params:
                label += '(' + ','.join(f'0x{p:02X}' for p in params) + ')'
            parts.append(label)
        if len(cmds) > max_cmds:
            parts.append('...')
        lines.append(f'[{idx:3d}] delay={delay:3d}  {" ".join(parts)}')
    return '\n'.join(lines)


class _MidiWriter:
    """Minimal format-1 MIDI writer with the midiutil surface we use."""

    def __init__(self, num_tracks, ticks_per_quarternote=480):
        self.tpq = ticks_per_quarternote
        self.tracks = [[] for _ in range(num_tracks)]

    def _ev(self, track, tick, msg, *args):
        self.tracks[track].append((tick, bytes([msg, *args])))

    def addTrackName(self, track, time, name):
        data = name.encode('ascii', 'replace')
        self._ev(track, time, 0xFF, 0x03, len(data), *data)

    def addTempo(self, track, time, bpm):
        mpqn = int(60_000_000 / bpm)
        self._ev(track, time, 0xFF, 0x51, 3,
                 (mpqn >> 16) & 0xFF, (mpqn >> 8) & 0xFF, mpqn & 0xFF)

    def addNote(self, track, channel, pitch, start, duration, volume):
        self._ev(track, start, 0x90 | channel, pitch, volume)
        self._ev(track, start + duration, 0x80 | channel, pitch, 0)

    def addControllerEvent(self, track, channel, time, controller, value):
        self._ev(track, time, 0xB0 | channel, controller, value)

    def addProgramChange(self, track, channel, time, program):
        self._ev(track, time, 0xC0 | channel, program)

    def addPitchWheelEvent(self, track, channel, time, value):
        v = max(0, min(16383, value + 8192))
        self._ev(track, time, 0xE0 | channel, v & 0x7F, (v >> 7) & 0x7F)

    def addSysEx(self, track, time, mfr_id, data):
        # MIDI SysEx data bytes must be 7-bit (bit7=0).  Encode each
        # 8-bit byte as two 7-bit values (high 7 bits, low 7 bits) so
        # arbitrary binary data survives losslessly.
        encoded = bytearray()
        for b in data:
            encoded.append((b >> 7) & 0x7F)
            encoded.append(b & 0x7F)
        self.tracks[track].append((time, bytes([0xF0, mfr_id])
                                   + bytes(encoded) + b'\xf7'))

    @staticmethod
    def _vlq(value):
        out = [value & 0x7F]
        value >>= 7
        while value:
            out.append((value & 0x7F) | 0x80)
            value >>= 7
        return bytes(reversed(out))

    def writeFile(self, out):
        header = struct.pack('>HHI', 1, len(self.tracks), self.tpq)
        chunks = [b'MThd' + struct.pack('>I', 6) + header]
        for events in self.tracks:
            body = bytearray()
            events.sort(key=lambda e: e[0])
            last = 0
            for tick, msg in events:
                body += self._vlq(tick - last) + msg
                last = tick
            body += b'\x00\xff\x2f\x00'  # end of track
            chunks.append(b'MTrk' + struct.pack('>I', len(body)) + bytes(body))
        out.write(b''.join(chunks))


def song_to_midi(song_data, ticks_per_quart=480, bpm=120, track_name='Song'):
    """Convert a song block (tracker format) to raw MIDI bytes.

    Track 0 carries standard MIDI events (notes, volume, pitch bend,
    instruments).  Track 1 embeds every tracker command as a SysEx
    message (manufacturer 0x7D, sub 0x00) for lossless round-trip.
    """
    mf = _MidiWriter(2, ticks_per_quart)
    track = 0
    sysex_track = 1
    time = 0
    mf.addTrackName(track, time, track_name)
    mf.addTempo(track, time, bpm)
    mf.addTrackName(sysex_track, time, 'tracker_raw')

    voices = {}
    global_vol = 100
    seq = 0

    def _close(v, at_time):
        info = voices.pop(v, None)
        if info is None or info['pitch'] is None:
            return
        dur = at_time - info['start']
        if dur > 0:
            mf.addNote(track, info['chan'], info['pitch'], info['start'],
                       dur, info['vol'])

    for delay, cmds in parse_song_events(song_data[12:]):
        time += delay
        # Encode entire event (delay + commands) as one SysEx
        # Format: [sub_id=0x01, absolute tick (32-bit), ncmds, ...]
        event_data = bytearray()
        event_data.append(0x01)  # sub_id for new format
        event_data.extend(time.to_bytes(4, 'big'))
        event_data.append(len(cmds))  # number of commands
        for cmd, params in cmds:
            event_data.append(cmd)
            event_data.append(len(params))
            event_data.extend(params)

            # Musical subset → standard MIDI on track 0
            if 0x10 <= cmd <= 0x1F and params:
                voice = cmd & 0x0F
                _close(voice, time)
                voices[voice] = {
                    'pitch': _note_from_param(params[0]),
                    'start': time,
                    'vol': global_vol,
                    'chan': voice % 16,
                    'bank': 0,
                }
            elif 0x30 <= cmd <= 0x4F and params:
                global_vol = min(127, max(0, params[0] & 0x7F))
            elif 0x90 <= cmd <= 0x9F and params:
                instr = (cmd & 0x0F) | ((params[0] & 0x0F) << 4)
                bank, prog = instr // 128, instr % 128
                for info in voices.values():
                    if bank != info.get('bank', 0):
                        mf.addControllerEvent(track, info['chan'], time, 0,
                                              bank)
                        info['bank'] = bank
                    mf.addProgramChange(track, info['chan'], time, prog)
            elif 0xB0 <= cmd <= 0xBF and len(params) >= 2:
                pb = ((params[0] & 0x7F) | ((params[1] & 0x7F) << 7)) - 8192
                for info in voices.values():
                    mf.addPitchWheelEvent(track, info['chan'], time, pb)
            elif cmd == 0xF8 and params:
                global_vol = min(127, params[0] & 0x7F)
            elif cmd in (0xF9, 0xFD, 0xFE, 0xFF):
                for v in list(voices):
                    _close(v, time)
        mf.addSysEx(sysex_track, time, 0x7D, bytes(event_data))
        seq += 1
    for v in list(voices):
        _close(v, time)

    out = io.BytesIO()
    mf.writeFile(out)
    return out.getvalue()


class SoundArchive:
    """Parser for the sound/music data archive at bus 0x081EE230."""

    def __init__(self):
        self.raw = rom.read(ARCHIVE_VADDR - paths.ROM_BASE,
                            ARCHIVE_END - (ARCHIVE_VADDR - paths.ROM_BASE))
        self._parse_ptrs()

    def _parse_ptrs(self):
        self.ptrs = []
        n = len(self.raw)
        for off in range(0, n, 4):
            val = struct.unpack_from('<I', self.raw, off)[0]
            if 0x08000000 <= val <= 0x0A000000:
                self.ptrs.append(val)
            elif len(self.ptrs) > 10:
                break
            else:
                self.ptrs.clear()

    @property
    def num_entries(self):
        return len(self.ptrs)

    def _entry_offset(self, idx):
        return self.ptrs[idx] - ARCHIVE_VADDR

    def _entry_end_offset(self, idx):
        if idx + 1 < len(self.ptrs):
            return self.ptrs[idx + 1] - ARCHIVE_VADDR
        return len(self.raw)

    def get_entry_data(self, idx):
        return self.raw[self._entry_offset(idx):self._entry_end_offset(idx)]

    def entry_size(self, idx):
        return self._entry_end_offset(idx) - self._entry_offset(idx)

    def entry_header(self, idx):
        data = self.get_entry_data(idx)
        if len(data) < 12:
            return None
        return {
            'type_id': struct.unpack_from('<I', data, 0)[0],
            'size_field': struct.unpack_from('<I', data, 4)[0],
            'marker': struct.unpack_from('<I', data, 8)[0],
        }

    def entry_type_name(self, idx):
        hdr = self.entry_header(idx)
        if hdr is None:
            return 'unknown'
        tinfo = BLOCK_TYPES.get(hdr['type_id'])
        return tinfo[0] if tinfo else 'unknown'

    def info(self):
        lines = [f'Sound archive: {self.num_entries} entries',
                 f'{"Idx":<5} {"Type":<15} {"Size":>8} {"Header":<12} '
                 f'{"VAddr":<12}', '-' * 55]
        total = 0
        for i in range(self.num_entries):
            hdr = self.entry_header(i)
            tid = hdr['type_id'] if hdr else 0
            size = self.entry_size(i)
            total += size
            lines.append(f'{i:<5} {self.entry_type_name(i):<15} {size:>8}B '
                         f'0x{tid:08X} 0x{self.ptrs[i]:08X}')
        lines += ['-' * 55, f'{"TOTAL":<5} {"":15} {total:>8}B']
        return '\n'.join(lines)

    def extract_blocks(self, output_dir):
        out = Path(output_dir)
        out.mkdir(parents=True, exist_ok=True)
        for i in range(self.num_entries):
            name = out / f'block_{i:03d}_{self.entry_type_name(i)}.bin'
            name.write_bytes(self.get_entry_data(i))
        return str(out)

    @staticmethod
    def _write_wav(path, pcm, sample_rate):
        with wave.open(str(path), 'w') as w:
            w.setnchannels(1)
            w.setsampwidth(1)
            w.setframerate(sample_rate)
            w.writeframes(bytes((b + 128) & 0xFF for b in pcm))

    def export_sample_bank(self, idx, output_path, sample_rate=16000):
        hdr = self.entry_header(idx)
        if hdr is None or hdr['type_id'] != 0x1000:
            raise ValueError(f'Block {idx} is not a sample bank')
        self._write_wav(output_path, self.get_entry_data(idx)[12:],
                        sample_rate)
        return str(output_path)

    def export_all_samples(self, output_dir, sample_rate=16000):
        out = Path(output_dir)
        out.mkdir(parents=True, exist_ok=True)
        exported = []
        for i in range(self.num_entries):
            hdr = self.entry_header(i)
            if hdr and hdr['type_id'] == 0x1000:
                p = out / f'sample_bank_{i:03d}.wav'
                self.export_sample_bank(i, str(p), sample_rate)
                exported.append(str(p))
        return exported

    def export_instrument(self, idx, output_path, sample_rate=16000):
        """Export an sfx_instr block (raw 8-bit PCM at +12) as WAV."""
        hdr = self.entry_header(idx)
        if hdr is None or hdr['type_id'] != 0x0AA7:
            raise ValueError(f'Block {idx} is not an sfx_instr')
        samples = self.get_entry_data(idx)[12:12 + hdr['size_field']]
        self._write_wav(output_path, samples, sample_rate)
        return str(output_path)

    def export_all_instruments(self, output_dir, sample_rate=16000):
        out = Path(output_dir)
        out.mkdir(parents=True, exist_ok=True)
        exported = []
        for i in range(self.num_entries):
            hdr = self.entry_header(i)
            if hdr and hdr['type_id'] == 0x0AA7:
                p = out / f'instrument_{i:03d}.wav'
                self.export_instrument(i, str(p), sample_rate)
                exported.append(str(p))
        return exported

    def export_song_midi(self, idx, output_path, sample_rate=16000):
        hdr = self.entry_header(idx)
        if hdr is None or hdr['type_id'] != 0x0C2D:
            raise ValueError(f'Block {idx} is not a song')
        Path(output_path).write_bytes(
            song_to_midi(self.get_entry_data(idx),
                         track_name=f'song_{idx:03d}'))
        return str(output_path)

    def export_all_midis(self, output_dir):
        out = Path(output_dir)
        out.mkdir(parents=True, exist_ok=True)
        exported = []
        for i in range(self.num_entries):
            hdr = self.entry_header(i)
            if hdr and hdr['type_id'] == 0x0C2D:
                p = out / f'song_{i:03d}.mid'
                self.export_song_midi(i, str(p))
                exported.append(str(p))
        return exported

    def _collect_block_samples(self):
        """All blocks in MATRIX1 order as playable instruments.

        The engine treats every block as a sample: PCM at +0x0C (8-bit
        unsigned), type_id as pitch_factor, marker as loop position.
        """
        samples = []
        for i in range(self.num_entries):
            hdr = self.entry_header(i)
            tid = hdr['type_id'] if hdr else 0
            samples.append({
                'name': f'block{i:03d}_t{tid:04x}',
                'data': self.get_entry_data(i)[12:],
                'marker': hdr['marker'] if hdr else 0,
            })
        return samples

    def build_sfz(self, output_dir, sample_rate=16000, root_key=60):
        """Export all blocks as WAVs plus an SFZ instrument map."""
        output_dir = Path(output_dir)
        samples_dir = output_dir / 'samples'
        samples_dir.mkdir(parents=True, exist_ok=True)

        all_samples = self._collect_block_samples()
        wav_names = []
        for s in all_samples:
            wav_name = s['name'] + '.wav'
            self._write_wav(samples_dir / wav_name, s['data'], sample_rate)
            wav_names.append(wav_name)

        lines = [
            '// Yu-Gi-Oh! GX Duel Academy - SoundFont (SFZ)',
            f'// {len(all_samples)} samples, {sample_rate} Hz, '
            f'root key C4 ({root_key})',
            '// Block N = bank=N/128, program=N%128',
            '',
            '<global>',
            '  ampeg_attack=0.002 ampeg_decay=0.01 ampeg_sustain=100 '
            'ampeg_release=0.05',
            '',
        ]
        for idx, s in enumerate(all_samples):
            lines += ['<region>', f'  bank={idx // 128}',
                      f'  program={idx % 128}',
                      f'  pitch_keycenter={root_key}',
                      f'  sample=samples/{wav_names[idx]}']
            marker = s['marker']
            if marker != 0xFFFFFFFF and marker != 0:
                lines += ['  loop_mode=loop_continuous',
                          f'  loop_start={marker}']
            lines.append('')
        (output_dir / 'ygogxda.sfz').write_text('\n'.join(lines))
        (output_dir / 'README.txt').write_text(
            'SFZ SoundFont for Yu-Gi-Oh! GX Duel Academy\n'
            f'{len(all_samples)} samples at {sample_rate} Hz\n'
            'Block N = instrument N in the game engine.\n'
            'In MIDI: bank=N/128, program=N%128.\n')
        return str(output_dir)

    def build_sf2(self, output_path, sample_rate=16000):
        """Build a SoundFont (.sf2) file compatible with FluidSynth."""
        all_samples = self._collect_block_samples()
        total = len(all_samples)
        root_key = 60

        pcm16 = bytearray()
        sample_starts = []
        for s in all_samples:
            sample_starts.append(len(pcm16) // 2)
            for b in s['data']:
                pcm16.extend(struct.pack('<h', (b - 128) << 8))
            pcm16.extend(b'\x00' * 92)  # 46 zero guard samples

        def _pad4(data):
            return data + b'\x00' if len(data) % 2 else data

        def _chunk(ckid, data):
            data = _pad4(data)
            return struct.pack('<4sI', ckid, len(data)) + data

        def _list(id_, subchunks):
            body = _pad4(b''.join(subchunks))
            return struct.pack('<4sI', b'LIST', len(body) + 4) + id_ + body

        info = _list(b'INFO', [
            _chunk(b'ifil', struct.pack('<HH', 2, 1)),
            _chunk(b'INAM', b'Yu-Gi-Oh! GX Duel Academy SoundFont\x00'),
            _chunk(b'ISFT', b'gxda sound.py\x00'),
        ])
        sdta = _list(b'sdta', [_chunk(b'smpl', bytes(pcm16))])

        phdr = bytearray()
        for idx in range(total):
            name = f'Block {idx}\x00'.encode('ascii')[:20].ljust(20, b'\x00')
            phdr.extend(name)
            phdr.extend(struct.pack('<HHHIII', idx % 128, idx // 128,
                                    idx, 0, 0, 0))
        phdr.extend(b'\x00' * 20 + struct.pack('<HHHIII', 127, 0, total,
                                               0, 0, 0))

        pbag = bytearray()
        pgen = bytearray()
        gen_idx = 0
        for idx in range(total):
            pbag.extend(struct.pack('<HH', gen_idx, 0))
            pgen.extend(struct.pack('<HH', 41, idx))
            gen_idx += 1
        pbag.extend(struct.pack('<HH', gen_idx, 0))

        inst = bytearray()
        for idx in range(total):
            name = f'Block {idx}\x00'.encode('ascii')[:20].ljust(20, b'\x00')
            inst.extend(name)
            inst.extend(struct.pack('<H', idx))
        inst.extend(b'\x00' * 20 + struct.pack('<H', total))

        ibag = bytearray()
        igen = bytearray()
        gen_idx = 0
        for idx, s in enumerate(all_samples):
            ibag.extend(struct.pack('<HH', gen_idx, 0))
            igen.extend(struct.pack('<HH', 43, 0x7F00))  # key range 0-127
            igen.extend(struct.pack('<HH', 58, root_key))
            marker = s['marker']
            sample_modes = 1 if marker != 0xFFFFFFFF and marker != 0 else 0
            igen.extend(struct.pack('<HH', 54, sample_modes))
            igen.extend(struct.pack('<HH', 53, idx))  # sampleID last
            gen_idx += 4
        ibag.extend(struct.pack('<HH', gen_idx, 0))

        shdr = bytearray()
        for idx, s in enumerate(all_samples):
            name = s['name'].encode('ascii')[:20].ljust(20, b'\x00')
            start = sample_starts[idx]
            end = start + len(s['data'])
            marker = s['marker']
            if marker != 0xFFFFFFFF and marker != 0:
                loop_start, loop_end = start + marker, end
            else:
                loop_start = loop_end = end
            shdr.extend(name)
            shdr.extend(struct.pack('<5IBbHH', start, end, loop_start,
                                    loop_end, sample_rate, root_key, 0,
                                    0, 1))
        shdr.extend(b'\x00' * 46)

        empty_mod = struct.pack('<HHHHH', 0, 0, 0, 0, 0)
        pdta = _list(b'pdta', [
            _chunk(b'phdr', bytes(phdr)),
            _chunk(b'pbag', bytes(pbag)),
            _chunk(b'pmod', empty_mod),
            _chunk(b'pgen', bytes(pgen)),
            _chunk(b'inst', bytes(inst)),
            _chunk(b'ibag', bytes(ibag)),
            _chunk(b'imod', empty_mod),
            _chunk(b'igen', bytes(igen)),
            _chunk(b'shdr', bytes(shdr)),
        ])
        sf2 = _chunk(b'RIFF', b'sfbk' + info + sdta + pdta)
        Path(output_path).write_bytes(sf2)
        return str(output_path)

    def import_sample_bank(self, idx, wav_path, sample_rate=16000):
        """Import a WAV as a sample_bank block (type 0x1000)."""
        hdr = self.entry_header(idx)
        if hdr is None or hdr['type_id'] != 0x1000:
            raise ValueError(f'Block {idx} is not a sample bank')
        with wave.open(str(wav_path), 'r') as w:
            frames = w.readframes(w.getnframes())
        pcm = bytes((b - 128) & 0xFF for b in frames)
        new_block = struct.pack('<III', hdr['type_id'], hdr['size_field'],
                                hdr['marker']) + pcm
        off = self._entry_offset(idx)
        end = self._entry_end_offset(idx)
        self.raw = self.raw[:off] + new_block + self.raw[end:]

    def import_instrument(self, idx, wav_path, sample_rate=16000):
        """Import a WAV as an sfx_instr block (type 0x0AA7)."""
        hdr = self.entry_header(idx)
        if hdr is None or hdr['type_id'] != 0x0AA7:
            raise ValueError(f'Block {idx} is not an sfx_instr')
        with wave.open(str(wav_path), 'r') as w:
            frames = w.readframes(w.getnframes())
        pcm = bytes((b - 128) & 0xFF for b in frames)
        new_block = struct.pack('<III', hdr['type_id'], len(pcm),
                                hdr['marker']) + pcm
        off = self._entry_offset(idx)
        end = self._entry_end_offset(idx)
        self.raw = self.raw[:off] + new_block + self.raw[end:]

    def import_song_midi(self, idx, midi_path):
        """Import a MIDI (+ SysEx or sidecar JSON) as a song block.

        Checks for SysEx tracker data first.  Falls back to
        ``<midi_path>.json`` sidecar if SysEx is absent.
        """
        hdr = self.entry_header(idx)
        if hdr is None or hdr['type_id'] != 0x0C2D:
            raise ValueError(f'Block {idx} is not a song')

        midi_path = Path(midi_path)
        json_path = midi_path.with_suffix('.json')

        try:
            new_hdr, data = midi_to_song(str(midi_path))
        except ValueError:
            if json_path.is_file():
                sidecar = json.loads(json_path.read_text())
                new_hdr, data = json_to_song(sidecar)
            else:
                raise

        new_block = struct.pack('<III', new_hdr['type_id'],
                                new_hdr['size_field'],
                                new_hdr['marker']) + data
        off = self._entry_offset(idx)
        end = self._entry_end_offset(idx)
        self.raw = self.raw[:off] + new_block + self.raw[end:]

    def import_all_songs_from_midi(self, midi_dir):
        """Batch-import all songs from a directory of .mid files."""
        midi_dir = Path(midi_dir)
        imported = []
        for i in range(self.num_entries):
            hdr = self.entry_header(i)
            if hdr and hdr['type_id'] == 0x0C2D:
                p = midi_dir / f'song_{i:03d}.mid'
                if p.is_file():
                    self.import_song_midi(i, str(p))
                    imported.append(str(p))
        return imported

    def import_all_samples_from_wav(self, wav_dir, sample_rate=16000):
        """Batch-import sample banks and instruments from WAV files."""
        wav_dir = Path(wav_dir)
        imported = []
        for i in range(self.num_entries):
            hdr = self.entry_header(i)
            if hdr and hdr['type_id'] == 0x1000:
                p = wav_dir / f'sample_bank_{i:03d}.wav'
                if p.is_file():
                    self.import_sample_bank(i, str(p), sample_rate)
                    imported.append(str(p))
            elif hdr and hdr['type_id'] == 0x0AA7:
                p = wav_dir / f'instrument_{i:03d}.wav'
                if p.is_file():
                    self.import_instrument(i, str(p), sample_rate)
                    imported.append(str(p))
        return imported

    def write_raw(self, output_path):
        """Write the (possibly modified) archive bytes."""
        Path(output_path).write_bytes(self.raw)


# ---------------------------------------------------------------- direct samples
# A second, standalone PCM bank precedes the MATRIX1 archive: a table of
# 37 pointers (file 0xF2D50) to samples laid out back to back up to
# 0x191970.  Each sample is {u32 0x800, u32 length, u32 0xFFFFFFFF}
# followed by `length` signed 8-bit PCM bytes, zero-padded to 4 bytes.
# The 0x800 and loop words are constant across all 37 entries.
DIRECT_TABLE = 0xF2D50
DIRECT_COUNT = 37
DIRECT_END = 0x191970
DIRECT_HEAD = (0x800, 0xFFFFFFFF)


def direct_samples() -> list[bytes]:
    """Signed PCM payload of each direct sample, in table order."""
    ptrs = struct.unpack(f'<{DIRECT_COUNT}I', rom.read(DIRECT_TABLE, 4 * DIRECT_COUNT))
    out = []
    for p in ptrs:
        rate, n, loop = struct.unpack('<3I', rom.read(p - paths.ROM_BASE, 12))
        assert (rate, loop) == DIRECT_HEAD, hex(p)
        out.append(rom.read(p - paths.ROM_BASE + 12, n))
    return out
