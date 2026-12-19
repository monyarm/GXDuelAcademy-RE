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
M2C_UNK AddOamEntry(s32, s32, u16);
s32 __divsi3(s32, s32);
s32 __modsi3(s32, s32);
void F_080E795C(s32 arg0, s32 arg1, s32 arg2) {
    s32 var_r5;
    s32 var_r6;
    s32 new_var;
    var_r6 = arg0;
    new_var = arg1;
    var_r5 = arg2;
    do {
        AddOamEntry((new_var << 0x10) | var_r6, 0, (u16)((unsigned int)(__modsi3(var_r5, 0xA) + 0x30)));
        var_r5 = __divsi3(var_r5, 0xA);
        var_r6 -= (((((((((8 & 0xFFFFFFFFFFFFFFFF) & 0xFFFFFFFFFFFFFFFF) & 0xFFFFFFFFFFFFFFFF) &
                        0xFFFFFFFFFFFFFFFF) &
                       0xFFFFFFFFFFFFFFFF) &
                      0xFFFFFFFFFFFFFFFF) &
                     0xFFFFFFFFFFFFFFFF) &
                    0xFFFFFFFFFFFFFFFF) &
                   0xFFFFFFFFFFFFFFFF) &
                  0xFFFFFFFFFFFFFFFF;
    } while (
        var_r5 !=
        (((((((8 & 0xFFFFFFFFFFFFFFFF) & 0xFFFFFFFFFFFFFFFF) & 0xFFFFFFFFFFFFFFFF) & 0xFFFFFFFFFFFFFFFF) &
           0xFFFFFFFFFFFFFFFF) &
          ((int)0xFFFFFFFFFFFFFFFF)) *
         0));
}
