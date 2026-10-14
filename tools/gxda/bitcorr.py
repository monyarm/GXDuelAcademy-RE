"""`.bitcorr` palette high bits (format of tools/gencorrection.py): the MSB
of every palette byte, packed MSB-first; written only when some color has
bit 15 set, and a missing file means no correction."""

import os
import struct


def write(path: str, colors: list[int]) -> None:
    if not any(c & 0x8000 for c in colors):
        if os.path.exists(path):
            os.unlink(path)
        return
    bits = ''.join(str(b >> 7) for b in struct.pack(f'<{len(colors)}H', *colors))
    bits += '0' * (-len(bits) % 8)
    with open(path, 'wb') as f:
        f.write(bytes(int(bits[i:i + 8], 2) for i in range(0, len(bits), 8)))


def apply(path: str, colors: list[int]) -> list[int]:
    """Set bit 15 where the file says (the other byte MSBs survive a PNG)."""
    if not os.path.exists(path):
        return colors
    data = open(path, 'rb').read()
    return [c | 0x8000 if data[(2 * i + 1) // 8] >> (7 - (2 * i + 1) % 8) & 1 else c
            for i, c in enumerate(colors)]
