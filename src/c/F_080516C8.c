#include "global.h"

#ifndef M2C_DEFINES
#define M2C_DEFINES
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((s8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr)           ((type)(expr))
#define M2C_ERROR(desc)                   (0)
#define M2C_CARRY                         0
#define M2C_OVERFLOW(a)                   (0)
#endif
typedef s32 M2C_UNK;
typedef s8 M2C_UNK8;
typedef s16 M2C_UNK16;
typedef s32 M2C_UNK32;
M2C_UNK F_08051650(s32, u32);
void F_080516C8(s32 arg0, s32 arg1) {
    u32 temp_r4;
    temp_r4 = arg1;
    temp_r4 = temp_r4 << 0x10;
    do {
        F_08051650(arg0, ((u32)(temp_r4 << 8)) >> 0x18);
    } while (0);
    F_08051650(arg0, temp_r4 >> 0x18);
}
