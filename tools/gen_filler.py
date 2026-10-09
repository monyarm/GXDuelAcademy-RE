#!/usr/bin/env python3
"""Regenerate the ROM tail padding (file 0x17FD8D0..0x2000000).

Konami's mastering tool fills unused ROM with MSVC rand() output seeded
with 1, starting right after the last data byte; the same stream appears
in other Yu-Gi-Oh! GBA titles. Usage: gen_filler.py OUT.bin
"""
import sys

START, END = 0x17FD8D0, 0x2000000

s, out = 1, bytearray(END - START)
for i in range(len(out)):
    s = (s * 214013 + 2531011) & 0xFFFFFFFF
    out[i] = (s >> 16) & 0xFF
open(sys.argv[1], 'wb').write(out)
