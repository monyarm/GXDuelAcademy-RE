#include "global.h"
#include "structs/ShopState.h"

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

M2C_UNK F_080D9874(s32, u32); /* extern */
extern u16 ShopState__u16[] asm("ShopState");

void F_080D98C8(void) {
    F_080D9874(0x53, 0xBU);
    F_080D9874(0x97, 7U);
    F_080D9874(0x108, (u32)(ShopState__u16[57] << 0x17) >> 0x1A);
    F_080D9874(0x148, 0x12U);
    F_080D9874(0x188, 8U);
}
