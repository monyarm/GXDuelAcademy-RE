#include "global.h"

extern u8 UnkRam_0202B024;
/* machine draft (m2c) for agbcc-own-8ce35cdf -mthumb-interwork -O2, tried by autopilot */
#ifndef M2C_DEFINES
#define M2C_DEFINES
typedef s32 M2C_UNK;
typedef s8 M2C_UNK8;
typedef s16 M2C_UNK16;
typedef s32 M2C_UNK32;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((s8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr)           ((type)(expr))
#define M2C_ERROR(desc)                   (0)
#define M2C_CARRY                         0
#define M2C_OVERFLOW(a)                   (0)
#endif

M2C_UNK ObjAnimeSetAnim(s32, s32, s32);   /* extern */
M2C_UNK ObjAnimeDraw(s32, s32, s32, s32); /* extern */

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
