#include "global.h"

s32 ShowConfirmationPrompt(s32, s32, u32, s32, s32, s32);
unsigned long F_08010BEC(s32 arg0) {
    ShowConfirmationPrompt(0, 0xFF, ((u32)(0x10000 << arg0)) >> 0x10, 1, 0xF, 0);
}
