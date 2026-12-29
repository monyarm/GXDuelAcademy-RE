#include "global.h"
#include "game/duel.h"

void QueueShowSummonFromHand(u32 player, u32 location) {
    enum Action action = ACTION_SHOW_SUMMON_FROM_HAND;
    if (player != 0) action = ACTION_PLAYER_1 | ACTION_SHOW_SUMMON_FROM_HAND;
    QueueActionParams(action, (u16)location, 1);
}
