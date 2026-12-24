#include "global.h"

s32 DrawClosedZone(u32, s32, s32);

extern u8 DuelState__u8[] asm("DuelState");

void RunBlockZoneScreen(void) {
    u32 temp_r2;
    int new_var;
    int new_var2;
    new_var2 = 0x11;
    new_var = 8;
    temp_r2 = *((u32 *)(((s8 *)((void *)DuelState__u8)) + new_var));
    DrawClosedZone(((u32)(BIT(temp_r2, 7) << 0x10)) >> 0x17, 0x7F & temp_r2, (temp_r2 >> 0x10) & 1);
    DuelState__u8[1] = (u8)((-new_var2) & DuelState__u8[1]);
}
