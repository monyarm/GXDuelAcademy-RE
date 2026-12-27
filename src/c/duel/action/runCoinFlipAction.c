#include "global.h"
#include "game/action.h"

void RunCoinFlipAction(void) {
    u32 count, high;
    switch (ActionQueue.step) {
        case 0:
            count = ActionQueue.current.params[0] & 7;
            high = COIN_PARAM_HEADS(count);
            count = COIN_PARAM_CALLED(count) | COIN_PARAM_COINS(3);
            SetDuelScreenState(DUEL_SCREEN_COINS, high | count);
            ActionQueue.step++;
            break;
        default:
            ActionQueue.running = 0;
            break;
    }
}
