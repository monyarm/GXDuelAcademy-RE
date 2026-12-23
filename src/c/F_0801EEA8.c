#include "global.h"
#include "game/action.h"

void F_0801EEA8(void) {
    u32 count, high;
    switch (ActionQueue.step) {
        case 0:
            count = ActionQueue.current.params[0] & 7;
            high = count << 11;
            count = count << 8 | 0xC000;
            SetDuelScreenState(DUEL_SCREEN_COINS, high | count);
            ActionQueue.step++;
            break;
        default:
            ActionQueue.running = 0;
            break;
    }
}
