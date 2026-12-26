#include "global.h"
#include "game/action.h"

/* roll a die for a player; the parameter is the number it shows */
void ActionRollDie(void) {
    u16 player_bit;
    u32 player;
    switch (ActionQueue.step) {
        case 0:
            player_bit = ActionQueue.current.id & ACTION_PLAYER_1;
            player = player_bit != 0;
            SetDuelScreenState(DUEL_SCREEN_DIE, SCREEN_PARAMS(ActionQueue.current.params[0], player));
            ActionQueue.step++;
            break;
        default:
            ActionQueue.running = 0;
            break;
    }
}
