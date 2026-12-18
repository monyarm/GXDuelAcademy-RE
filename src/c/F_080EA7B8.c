#include "global.h"
#include "structs/TimedDuelScreen.h"

/* identical to F_080C956C (matched), with its names changed by decompdecomp */
void F_080EA7B8(u16 *arg0, u32 arg1) {
    u32 c;
    s32 i;
    c = ((arg1 << 0x16) + 0x5A0000) >> 0x10;
    i = 0x3F;
    do {
        u32 t;
        t = c;
        c = (u16)(t + 1);
        *arg0 = (u16)t;
        arg0++;
        i--;
    } while (i >= 0);
}

extern u8 TimedDuelScreen_[] asm("TimedDuelScreen");
extern u32 D_097F3540[];
s32 CallFunctionBxR0(void *);

s32 F_080C943C(void);
