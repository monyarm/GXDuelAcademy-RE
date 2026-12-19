#include "global.h"
#include "card_ids.h"

s32 F_08010A30(s32, s32, u32, s32, s32, s32, u8 *); /* extern */
s32 F_0801AAA4(s32, u8);                            /* extern */
s32 F_0801AD6C(s32, s32);                           /* extern */

void F_080615CC(s32 arg0) {
    u8 spC;
    s32 temp_r0;

    temp_r0 = F_08010A30(CARD_SOLEMN_WISHES, 0xFF, (u32)(0x10000 << arg0) >> 0x10, 0x20, 0x106, 0, &spC);
    if ((temp_r0 > 0) && (spC != 0xFF)) {
        F_0801AAA4(arg0, spC);
        F_0801AD6C(arg0, temp_r0 * 0x1F4);
    }
}
