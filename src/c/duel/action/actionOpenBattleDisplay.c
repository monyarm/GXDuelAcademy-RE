#include "global.h"
#include "game/action.h"

u32 FadeForBattleDisplay(void);
void OpenBattleDisplay(u32, u32);

void ActionOpenBattleDisplay(void) {
    switch (ActionQueue.step) {
        case 0:
            if (FadeForBattleDisplay()) ActionQueue.step++;
            break;
        default:
            OpenBattleDisplay(ActionQueue.current.params[0], ActionQueue.current.params[1]);
            ActionQueue.running = 0;
            break;
    }
}
