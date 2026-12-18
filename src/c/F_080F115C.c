// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

extern u8 SoundDriver_[] asm("SoundDriver");
extern u8 UnkRam_03000D6C[];
extern s32 BiosDiv(s32, s32);

void F_080F11B4(s32 a0, u32 a1);

void F_080F11D4(s32 a0, u32 a1, u32 a2);

void F_080F1200(s32 a0);

u32 F_080F115C(s32 a0, s32 a1, s32 a2) {
    u8 *p = UnkRam_03000D6C;
    s32 i;
    if (*(s16 *)(p + 0x144) == a0) {
        F_080F091C();
    }
    i = 8;
    do {
        if ((p[0x1F] & 0x80) && (*(s16 *)(p + 0xE) == a0)) {
            *(u16 *)(p + 0x14) = *(u16 *)(p + 8) + a1;
            *(u16 *)(p + 0x16) = BiosDiv(a1, a2);
            return 1;
        }
        p += 0x28;
    } while (--i != 0);
    return 0;
}
