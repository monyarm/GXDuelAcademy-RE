#include "global.h"
#include "game/duel.h"

void PayLifePoints(u32 a0, u32 a1) {
    s32 v0;
    if (a1 != 0) {
        v0 = ACTION_UNK_43;
        if (a0 != 0) v0 = ACTION_PLAYER_1 | ACTION_UNK_43;
        QueueActionParam(v0, (u16)a1, v0);
    }
}
