#include "global.h"

s32 ConditionMonsterReborn(u32 a0, u32 a1) {
    s32 v0;
    if (ShowConfirmationPrompt(4859, 255, 3, 132 << 3, 131 << 1, 1) == 0) {
        v0 = (u16)ConditionGraveyardHasMonster(a0, a1);
    } else {
        v0 = 0;
    }
    return v0;
}
