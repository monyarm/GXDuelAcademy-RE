#include "global.h"
#include "game/action.h"

void F_0800F050(u32, u32);

void F_0801C988(void) {
    F_0800F050(ActionQueue.current.params[0], ActionQueue.current.params[1]);
    ActionQueue.running = 0;
}
