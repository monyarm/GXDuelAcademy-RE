#include "global.h"
#include "structs/TimedDuelScreen.h"

void F_080C956C(u16 *arg0, s32 arg1);

void F_080C95B4(s32, s32, u16);

void F_080C95EC(u16 arg0, s32 arg1) {
    s32 i;
    u32 off;
    i = 0;
    off = 0x180000;
    for (; i <= 4; i++) {
        u32 c;
        c = 0;
        if (arg1 != i) {
            s32 t = (5 - i) * 8;
            if ((s32)arg0 > t) {
                c = (u16)((arg0 - t) * 0xC);
            }
        }
        if (c <= 0xEF) {
            F_080C95B4(c, off >> 16, (u16)i);
        }
        off += 0x180000;
    }
}

extern u8 TimedDuelScreen_[] asm("TimedDuelScreen");
extern u32 D_097F3540[];
s32 _080F23D0(void *);

s32 F_080C943C(void);
