#include "global.h"
#include "flags.h"

extern s32 GetFlag(u32);

u32 F_080CB8E8(void) {
    u32 r = 0;
    u16 t;
    if ((u16)GetFlag(FLAG_BECAME_KING_OF_GAMES) == 1) {
        t = (u16)GetFlag(FLAG_BEAT_SHEPPARD);
        r = 0x4BF;
        if (t == 0) {
            r -= 0xD2;
        }
    }
    if (r == 0) {
        r = 0x3AA;
    }
    return r;
}
