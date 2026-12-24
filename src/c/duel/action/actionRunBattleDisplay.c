#include "global.h"
#include "game/action.h"

u32 RunBattleDisplay(u32, u32, u32);

void ActionRunBattleDisplay(void) {
    if (RunBattleDisplay(ActionQueue.current.params[0], ActionQueue.current.params[1],
                         ActionQueue.current.params[2]))
        ActionQueue.running = 0;
}
