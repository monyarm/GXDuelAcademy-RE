"""Sound sample banks: slicing and WAV helpers for the build.

Both banks hold PCM samples {u32 rate, u32 length, s32 loop} + signed
8-bit data (rate 4096 = 21024 Hz; loop < 0 = none); songs are separate
(see tools/gxda/music.py and docs/RE/research/sound_engine.md).  The archive
(bus 0x081EE230: pointer table, then 172 samples up to 0x085E66C0) was
first ported from yugiohgx-da, whose song/SFX/instrument block types were
really sample rates.
"""

import functools
import json
import os
import struct
import wave
from pathlib import Path

from gxda import paths, region_offsets, rom

ARCHIVE_VADDR = 0x081EE230
ARCHIVE_END = 0x5E66C0  # file offset
MIXER_HZ = 21024


class SoundArchive:
    """The sample archive at bus 0x081EE230."""

    def __init__(self):
        region = rom.current_region()
        offs = region_offsets.offsets_for(region)
        self.start = offs.map_offset(ARCHIVE_VADDR - paths.ROM_BASE)
        self.vaddr = paths.ROM_BASE + self.start
        self.length = offs.map_offset(ARCHIVE_END) - self.start
        self.raw = rom.read_region(region, self.start, self.length)
        self.ptrs = []
        while paths.ROM_BASE <= (p := struct.unpack_from('<I', self.raw, 4 * len(self.ptrs))[0]) < 0x0A000000:
            self.ptrs.append(p)

    @property
    def num_entries(self):
        return len(self.ptrs)

    def _entry_offset(self, idx):
        return self.ptrs[idx] - self.vaddr

    def _entry_end_offset(self, idx):
        if idx + 1 < len(self.ptrs):
            return self.ptrs[idx + 1] - self.vaddr
        return len(self.raw)

    def get_entry_data(self, idx):
        """Sample header + data + padding up to the next sample."""
        return self.raw[self._entry_offset(idx):self._entry_end_offset(idx)]

    def entry_header(self, idx):
        rate, length, loop = struct.unpack_from('<IIi', self.get_entry_data(idx), 0)
        return {'rate': rate, 'length': length, 'loop': loop}

    def info(self):
        lines = [f'Sound archive: {self.num_entries} samples',
                 f'{"Idx":<5} {"Hz":>6} {"Length":>8} {"Loop":>8} {"VAddr":<12}', '-' * 44]
        for i in range(self.num_entries):
            h = self.entry_header(i)
            lines.append(f'{i:<5} {round(h["rate"] * MIXER_HZ / 4096):>6} {h["length"]:>8} '
                         f'{h["loop"] if h["loop"] >= 0 else "-":>8} 0x{self.ptrs[i]:08X}')
        return '\n'.join(lines)

    def extract_blocks(self, output_dir):
        out = Path(output_dir)
        out.mkdir(parents=True, exist_ok=True)
        for i in range(self.num_entries):
            (out / f'sample_{i:03d}.bin').write_bytes(self.get_entry_data(i))
        return str(out)

    @staticmethod
    def _write_wav(path, pcm, sample_rate):
        with wave.open(str(path), 'w') as w:
            w.setnchannels(1)
            w.setsampwidth(1)
            w.setframerate(sample_rate)
            w.writeframes(bytes((b + 128) & 0xFF for b in pcm))


# ---------------------------------------------------------------- direct samples
# A second, standalone PCM bank precedes the MATRIX1 archive: a table of
# 37 pointers (file 0xF2D50) to samples laid out back to back up to
# 0x191970.  Each sample is {u32 0x800, u32 length, u32 0xFFFFFFFF}
# followed by `length` signed 8-bit PCM bytes, zero-padded to 4 bytes.
# The 0x800 and loop words are constant across all 37 entries.
DIRECT_TABLE = 0xF2D50
DIRECT_COUNT = 37     # in the ROM
DIRECT_END = 0x191970
DIRECT_HEAD = (0x800, 0xFFFFFFFF)


EFFECTS = os.path.join(paths.DATA_DIR, 'sfx_direct.json')
DIRECT_DIR = os.path.join(paths.ROOT, 'src', 'audio', 'direct')


@functools.cache
def effect_names() -> list:
    """Names of the built-in sound effects by number; effect n plays sample n of the bank,
    src/audio/direct/<name>.wav."""
    with open(EFFECTS, encoding='utf-8') as f:
        names = [e['name'] for e in json.load(f)]
    assert len(set(names)) == len(names), 'sfx_direct.json: two sound effects have the same name'
    return names


def direct_samples() -> list[bytes]:
    """Signed PCM payload of each direct sample, in table order."""
    region = rom.current_region()
    ptrs = struct.unpack(f'<{DIRECT_COUNT}I', rom.read(DIRECT_TABLE, 4 * DIRECT_COUNT))
    out = []
    for p in ptrs:
        off = p - paths.ROM_BASE
        rate, n, loop = struct.unpack('<3I', rom.read_region(region, off, 12))
        assert (rate, loop) == DIRECT_HEAD, hex(p)
        out.append(rom.read_region(region, off + 12, n))
    return out
