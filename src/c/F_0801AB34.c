#include "global.h"
#include "structs/PromptState.h"

void F_0801AB34(u32 a0, u32 a1) {
    s32 v0;
    if ((1 & *(u8 *)&PromptState) == 0) {
        v0 = 90;
        if (a0 != 0) v0 = 32858;
        DrawDialogueNumber(v0, (u16)a1, 1);
    }
}
