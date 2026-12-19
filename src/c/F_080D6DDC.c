#include "global.h"

s32 AddOamEntry(s32, s32, s32);     /* extern */
s32 F_080E347C(s32, s32, s32, s32); /* extern */

void F_080D6DDC(s32 arg0) {
    s32 temp_r4;

    temp_r4 = arg0 << 0x10;
    AddOamEntry(temp_r4, 0x4040, 0x8040);
    AddOamEntry(0x20 | temp_r4, 0x4040, 0x8041);
    AddOamEntry(0x40 | temp_r4, 0x4040, 0x8041);
    F_080E347C(temp_r4 | 0x60, 0x4000, 0x8040, 0x1000);
}
