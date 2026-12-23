#include "global.h"

s32 DuelPromptPostDiscardCost(s32, s32, u16, u16, s32); /* extern */

void PromptDiscard(s32 arg0, s32 arg1, u16 arg2, u16 arg3) {
    DuelPromptPostDiscardCost(arg0, arg1, arg2, arg3, 0xFF);
}
