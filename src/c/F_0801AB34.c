#include "global.h"
#include "game/duel.h"
#include "structs/PromptState.h"

void F_0801AB34(u32 a0, u32 a1) {
    s32 action;
    if ((1 & *(u8 *)&PromptState) == 0) {
        action = ACTION_UNK_90;
        if (a0 != 0) action = ACTION_PLAYER_1 | ACTION_UNK_90;
        QueueActionParams(action, (u16)a1, 1);
    }
}
