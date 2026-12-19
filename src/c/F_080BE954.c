#include "global.h"
#include "structs/ScreenWork.h"

struct SW
{
    u8 pad[0x2C];
    u16 f2C;
};

extern struct SW ScreenWork_ asm("ScreenWork");

s32 FastModulo(u16, s32);

void F_080BE980(void);

void F_080BE954(void) {
    s32 i;
    vu16 *p;
    int new_var;
    *((vu16 *)&PLTT[0xC]) = 0x294A;
    p = (vu16 *)&VRAM[0x8040];
    i = 0xF;
    new_var = 1;
    do {
        *p = 0x6666;
        p++;
        i--;
    } while (((i - new_var) + 1) >= ((0 - 1) + 1));
}

void F_080BEBA0(void);
