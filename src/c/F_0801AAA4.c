#include "global.h"
#include "game/duel.h"
#include "structs/PromptState.h"

void F_0801AAA4(u32 a0, u32 a1) {
    s32 action;
    if ((1 & *(u8 *)&PromptState) == 0) {
        action = ACTION_UNK_87;
        if (a0 != 0) action = ACTION_PLAYER_1 | ACTION_UNK_87;
        QueueActionParams(action, (u16)a1, 1);
    }
}
