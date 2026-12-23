#include "global.h"
#include "game/duel.h"

void PayLifePoints(u32 player, u32 amount) {
    if (amount != 0) QueueActionParam(PLAYER_ACTION(player, ACTION_PAY_LP), amount);
}
