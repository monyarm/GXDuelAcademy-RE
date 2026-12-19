#include "global.h"

s32 ShowConfirmationPrompt(u16, s32, u32, s32, s32, s32);
char F_08010C4C(s32 arg0, u16 arg1, s32 arg2) {
    ShowConfirmationPrompt(arg1, arg2, ((u32)(0x10000 << arg0)) >> 0x10, 1, 0xE, 0);
}
