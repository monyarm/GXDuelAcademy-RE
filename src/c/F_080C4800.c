// compiler: agbcc
#include "global.h"

void F_080C4800(void) {
    (*(s16 *)((s8 *)((void *)0x04000042) + (0))) = 0;
    (*(s16 *)((s8 *)((void *)0x04000042) + (4))) = 0;
    *(s16 *)0x0400004A = 0x3F;
    *(u16 *)0x04000048 &= 0xF;
    *(u16 *)0x04000000 &= 0xBFFF;
}
