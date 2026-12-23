#include "global.h"
#include "game/action.h"

void F_0800F7D8(u32, u32);

void F_0801C7E0(void) {
    F_0800F7D8(ActionQueue.current.params[0], ACTION_PARAM_WORD(1));
    ActionQueue.running = 0;
}
