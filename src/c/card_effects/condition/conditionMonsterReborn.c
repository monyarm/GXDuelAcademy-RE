#include "global.h"
#include "card_ids.h"

s32 ConditionMonsterReborn(u32 a0, u32 a1) {
    s32 v0;
    if (ShowConfirmationPrompt(CARD_CALL_OF_THE_DARK, 255, 3, 132 << 3, 131 << 1, 1) == 0) {
        v0 = (u16)ConditionGraveyardHasMonster(a0, a1);
    } else {
        v0 = 0;
    }
    return v0;
}
