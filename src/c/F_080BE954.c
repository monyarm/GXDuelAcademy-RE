#include "global.h"
#include "structs/ScreenWork.h"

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
