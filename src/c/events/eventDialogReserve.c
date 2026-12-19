#include "global.h"

extern u32 UnkRam_030030D0;

s32 EventDialogReserve(void) {
    u16 *p0;
    u8 *p1;
    p0 = (u16 *)&UnkRam_030030D0;
    p1 = (u8 *)&UnkRam_030030D0;
    *p0 = 0;
    p0[1] = 0;
    p1[210 << 1] = 1 | p1[210 << 1];
    DialogFormatSetup(0, 176 << 4, 2334);
    DialogSetTextAlignment(0);
    return 1;
}
