#include "global.h"

s32 ShowConfirmationPrompt(u16 a0, u32 a1, u16 a2, u16 a3, u16 a4, u16 a5) {
    u8 sp12[4];
    return F_08010A30(a0, a1, a2, a3, a4, a5, sp12);
}
