// compiler: agbcc
#include "global.h"

#include "global.h"

extern u8 UnkRam_03000E0C[];
extern u8 UnkRam_03000D6C[];

void F_080F12F8(s32 a0, u32 a1);

s32 F_080F1338(void) {
    u8 *p = UnkRam_03000D6C;
    s32 i = 8;
    do {
        if (p[0x1F] & 0x80) {
            return *(s16 *)(p + 0xE);
        }
        p += 0x28;
    } while (--i != 0);
    return -1;
}
