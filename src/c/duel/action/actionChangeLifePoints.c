#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

/* actions 41 (gain) and 42 (damage) */
void ActionChangeLifePoints(u16 gain) {
    u32 player = ACTION_PLAYER();
    u32 amount = ACTION_PARAM_WORD(0);
    switch (ActionQueue.step) {
        case 0:
            SetDuelScreenState(DUEL_SCREEN_LIFE_POINTS, amount);
            ActionQueue.step++;
            break;
        case 1:
            if (gain) {
                Duelist[player].life_points += amount;
                RecordLifePointChange(player, amount);
            } else {
                if (Duelist[player].life_points > amount) Duelist[player].life_points -= amount;
                else Duelist[player].life_points = 0;
                RecordLifePointChange(OPPONENT(player), amount);
            }
            DrawBothLifePoints();
        default:
            ActionQueue.running = 0;
            break;
    }
}
