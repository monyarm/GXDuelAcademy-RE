#include "global.h"
#include "structs/PromptState.h"

void F_0801AB04(u32 a0, u32 a1) {
    s32 v0;
    if ((1 & *(u8 *)&PromptState) == 0) {
        v0 = 89;
        if (a0 != 0) v0 = 32857;
        DrawDialogueNumber(v0, (u16)a1, 1);
    }
}
