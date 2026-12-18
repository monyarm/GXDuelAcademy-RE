#include "global.h"

extern u8 UnkRam_03000E0C[];

void F_080F12F8(s32 a0, u32 a1) {
    u8 *p;
    if (a1 & 0x80) {
        a1 = (a1 & 0xF) - 4;
    }
    p = UnkRam_03000E0C + a1 * 40;
    if (p[0x1F] & 0x80) {
        if (*(s16 *)(p + 0xE) == a0) {
            p[0x1F] = p[0x1F] | 8;
        }
    }
}
