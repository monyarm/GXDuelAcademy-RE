#include "global.h"
#include "game/action.h"

/* toss a coin after a call; parameters: the side it falls on and the side that was called (CallCoinToss) */
void ActionTossCoin(void) {
    u32 coin, shown;
    switch (ActionQueue.step) {
        case 0:
            coin = COIN_PARAM_HEADS(ActionQueue.current.params[0] & 7) | COIN_PARAM_COINS(1);
            if (ActionQueue.current.params[0] == ActionQueue.current.params[1]) {
                shown = coin | COIN_PARAM_CALLED(1);
                shown |= COIN_PARAM_RIGHT;
            } else {
                shown = coin;
            }
            SetDuelScreenState(DUEL_SCREEN_COIN_CALL, shown);
            ActionQueue.step++;
            break;
        default:
            ActionQueue.running = 0;
            break;
    }
}
