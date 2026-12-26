#include "global.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/DuelState.h"

s32 AnimateLifePointsChange(u32 player, u32 amount, u32 gain);

/* counts the player's life points up or down by the parameter */
void RunLifePointsScreen(void) {
    u32 player = ACTION_PLAYER();
    u32 amount = DuelState.screen_param;
    u32 gain = ACTION_ID() == ACTION_GAIN_LP;

    if (AnimateLifePointsChange(player, amount, gain)) DuelState.screen_running = 0;
}
