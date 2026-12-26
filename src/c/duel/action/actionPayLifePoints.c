#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

/* at most those the player has */
void ActionPayLifePoints(void) {
    u32 player = ACTION_PLAYER();
    u32 amount = ACTION_PARAM_WORD(0);
    if (amount > Duelist[player].life_points) amount = Duelist[player].life_points;
    switch (ActionQueue.step) {
        case 0:
            SetDuelScreenState(DUEL_SCREEN_LIFE_POINTS, amount);
            ActionQueue.step++;
            break;
        case 1:
            Duelist[player].life_points -= amount;
            RecordLifePointChange(player, amount);
        default:
            DrawBothLifePoints();
            ActionQueue.running = 0;
            break;
    }
}
