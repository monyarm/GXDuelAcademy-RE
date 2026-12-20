#include "global.h"
#include "game/duel.h"

void F_0801AA64(u32 a0, u32 a1) {
    s32 action;
    action = ACTION_UNK_84;
    if (a0 != 0) action = ACTION_PLAYER_1 | ACTION_UNK_84;
    QueueActionParams(action, (u16)a1, 1);
    return;
}
