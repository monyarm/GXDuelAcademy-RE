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
M2C_UNK ShowConfirmationPrompt(u16, s32, u32, s32, s32, s32);
volatile int F_08010CAC(s32 arg0, u16 arg1, s32 arg2) {
    ShowConfirmationPrompt(arg1, arg2, ((u32)(0x10000 << arg0)) >> 0x10, 0x421, 0xE, 0);
}
