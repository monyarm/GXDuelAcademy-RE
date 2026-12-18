#include "global.h"

extern u8 BaseMemoryAddr[];
extern s32 GetFlag(u32);

void F_080CC2D8(void);

void F_080CC2AC(void);

void F_080CC2F8(void);

u32 F_080CB8E8(void) {
    u32 r = 0;
    u16 t;
    if ((u16)GetFlag(0x0E) == 1) {
        t = (u16)GetFlag(0x10);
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
