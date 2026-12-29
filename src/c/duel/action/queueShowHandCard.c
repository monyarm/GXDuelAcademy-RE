#include "global.h"
#include "game/duel.h"

void QueueShowHandCard(u32 player, u32 location) {
    enum Action action = ACTION_SHOW_HAND_CARD;
    if (player != 0) action = ACTION_PLAYER_1 | ACTION_SHOW_HAND_CARD;
    QueueActionParams(action, (u16)location, 1);
}
