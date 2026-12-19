#include "global.h"
#include "card_ids.h"

s32 FindCardInZones(s32, s32, s32, s32, s32, s32, u8 *); /* extern */
s32 F_0801AAA4(s32, u8);                                 /* extern */
s32 F_0801ABD0(s32, s32);                                /* extern */

void F_08061574(s32 arg0) {
    u8 spC;
    s32 temp_r0;

    spC = 0xFF;
    temp_r0 = FindCardInZones(CARD_CHAIN_ENERGY, 0xFF, 3, 0x20, 0x106, 0, &spC);
    if ((temp_r0 > 0) && (spC != 0xFF)) {
        F_0801AAA4(arg0, spC);
        F_0801ABD0(arg0, temp_r0 * 0x1F4);
    }
}
