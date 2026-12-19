#include "global.h"

extern u8 UnkRam_0202B024;

s32 ObjAnimeSetAnim(s32, s32, s32);   /* extern */
s32 ObjAnimeDraw(s32, s32, s32, s32); /* extern */

void F_080EA814(u16 arg0, u16 arg1, u16 arg2) {
    s32 var_r1;
    u16 temp_r2;

    temp_r2 = arg2;
    var_r1 = 0;
    if ((u32)temp_r2 > 8U) {
        var_r1 = 4;
    } else if ((u32)temp_r2 > 6U) {
        var_r1 = 1;
    }
    ObjAnimeSetAnim(((u32)&UnkRam_0202B024), var_r1, 0);
    ObjAnimeDraw(((u32)&UnkRam_0202B024), (arg1 << 0x10) | arg0, 0, 2);
}
