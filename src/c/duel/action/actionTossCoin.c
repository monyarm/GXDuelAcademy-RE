#include "global.h"
#include "game/action.h"

/* toss a coin after a call; parameters: the side it falls on and the side that was called (_F_0806A9D4) */
void ActionTossCoin(void) {
    u32 coin, shown;
    switch (ActionQueue.step) {
        case 0:
            coin = (ActionQueue.current.params[0] & 7) << 11 | 0x4000;
            if (ActionQueue.current.params[0] == ActionQueue.current.params[1]) {
                shown = coin | 0x100;
                shown |= 1; /* the call was right */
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
