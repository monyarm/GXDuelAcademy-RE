#include "global.h"
#include "structs/PromptState.h"

void F_0801AAA4(u32 a0, u32 a1) {
    s32 v0;
    if ((1 & *(u8 *)&PromptState) == 0) {
        v0 = 87;
        if (a0 != 0) v0 = 32855;
        DrawDialogueNumber(v0, (u16)a1, 1);
    }
}
