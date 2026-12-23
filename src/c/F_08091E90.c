#include "global.h"
#include "structs/DuelFieldState.h"

struct DFS
{
    u8 pad0[3];
    u8 m3;
    u8 pad1[0x27];
    u8 m2B[1];
};
extern struct DFS DuelFieldState_ asm("DuelFieldState");

s32 GetPlacePoint(u16);
s32 GetFieldCursorPosition(u16);
s32 F_08080BE8(u16);

s32 F_08091E90(u16 arg0, s32 arg1, s32 arg2) {
    s32 var_r0;
    s32 var_r2;
    u16 temp_r1;
    s32 temp_r0;
    var_r2 = arg2;
    temp_r1 = arg0;
    temp_r0 = (u32)(DuelFieldState_.m3 << 29) >> 30;
    switch (temp_r0) {
        case 0:
            var_r0 = GetPlacePoint(temp_r1);
            break;
        case 1:
            var_r0 = GetFieldCursorPosition(temp_r1);
            break;
        case 2:
            var_r0 = F_08080BE8(temp_r1);
            break;
        default:
            goto done;
    }
    var_r2 = var_r0;
done:
    return var_r2;
}
