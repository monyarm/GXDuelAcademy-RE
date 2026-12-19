#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"

#include "global.h"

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

M2C_UNK F_08006210(); /* extern */
M2C_UNK F_08093678(); /* extern */
extern u16 SysState__u16[] asm("SysState");
extern u16 DuelFieldState__u16[] asm("DuelFieldState");

u32 F_0809A0C8(void) {
    s32 temp_r1;
    u32 var_r4;

    var_r4 = 0;
    if (!(0x1FE & DuelFieldState__u16[0])) {
        F_08093678();
        temp_r1 = 3 & SysState__u16[164];
        var_r4 = (u32)((0 - temp_r1) | temp_r1) >> 0x1F;
    }
    F_08006210();
    return var_r4;
}
