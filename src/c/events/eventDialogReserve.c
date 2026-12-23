#include "global.h"

extern u32 RoomDialog;

s32 EventDialogReserve(void) {
    u16 *p0;
    u8 *p1;
    p0 = (u16 *)&RoomDialog;
    p1 = (u8 *)&RoomDialog;
    *p0 = 0;
    p0[1] = 0;
    p1[210 << 1] = 1 | p1[210 << 1];
    DialogFormatSetup(0, 176 << 4, 2334);
    DialogSetTextAlignment(0);
    return 1;
}
