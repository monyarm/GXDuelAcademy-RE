#!/usr/bin/env python3
"""Regenerate src/include/gba/gba_bits.h from libtonc's include/tonc_memdef.h
(MIT, gbadev-org/libtonc): the same macros renamed from tonc's prefixes to the GBATEK
register names, values and comments unchanged.

  python3 tools/gen_gba_bits.py path/to/tonc_memdef.h > src/include/gba/gba_bits.h
"""

import re
import sys

# tonc prefix -> GBATEK register name (longest tonc prefixes first where they overlap)
PREFIXES = [
    ('DCNT_', 'DISPCNT_'), ('DSTAT_', 'DISPSTAT_'), ('BG_', 'BGCNT_'), ('WIN_', 'WINCNT_'),
    ('MOS_', 'MOSAIC_'), ('BLDA_', 'BLDALPHA_'), ('BLD_', 'BLDCNT_'),
    ('SDMG_', 'SOUNDCNT_L_'), ('SDS_', 'SOUNDCNT_H_'), ('SSTAT_', 'SOUNDCNT_X_'),
    ('SSW_', 'SOUND1CNT_L_'), ('SSQR_', 'SOUNDSQR_'), ('SFREQ_', 'SOUNDFREQ_'),
    ('DMA_', 'DMACNT_'), ('TM_', 'TMCNT_'),
    ('SIOM_', 'SIOCNT_MULTI_'), ('SIOU_', 'SIOCNT_UART_'), ('SION_', 'SIOCNT_NORMAL_'), ('SIO_', 'SIOCNT_'),
    ('R_', 'RCNT_'), ('KCNT_', 'KEYCNT_'), ('IRQ_', 'IE_'), ('WS_', 'WAITCNT_'), ('SE_', 'SCREEN_'),
    ('ATTR0_', 'OBJ_ATTR0_'), ('ATTR1_', 'OBJ_ATTR1_'), ('ATTR2_', 'OBJ_ATTR2_'),
]
FIELDS = [('_CBB', '_CHARBASE'), ('_SBB', '_SCREENBASE')]
NOTICE = """// SPDX-License-Identifier: MIT
// Copyright 2005-2009 J Vijn
// From gbadev-org/libtonc@a1db8cc580c7cab15b5b264c0ac67f733cc5edd7, include/tonc_memdef.h (license: license.txt, MIT).
// Modified: the macros are renamed from tonc's prefixes to the GBATEK register names
// (DCNT_ -> DISPCNT_, BG_ -> BGCNT_ with CBB/SBB -> CHARBASE/SCREENBASE, ATTR0_ -> OBJ_ATTR0_, ...;
// the full map is tools/gen_gba_bits.py); values and comments are unchanged.
// The full MIT text is COPYING/libtonc.txt.
"""


def renames(src: str) -> dict:
    out = {}
    for name in set(re.findall(r'^#define\s+(\w+)', src, re.M)):
        for a, b in PREFIXES:
            if name.startswith(a):
                new = b + name[len(a):]
                for x, y in FIELDS:
                    new = new.replace(x, y)
                out[name] = new
                break
    assert len(set(out.values())) == len(out), 'two tonc names map to one GBATEK name'
    return out


def convert(src: str) -> str:
    ren = renames(src)
    pat = re.compile(r'\b(' + '|'.join(sorted(map(re.escape, ren), key=len, reverse=True)) + r')\b')
    body = pat.sub(lambda m: ren[m[1]], src)
    body = re.sub(r'\bTONC_MEMDEF\b', 'GBA_BITS_H', body)
    return NOTICE + '\n' + body


if __name__ == '__main__':
    sys.stdout.write(convert(open(sys.argv[1], newline='').read()))
