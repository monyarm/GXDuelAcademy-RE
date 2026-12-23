#include "global.h"
#include "game/action.h"

u32 F_08091D8C(u32, u32, u32);

void F_0801B8B4(void) {
    if (F_08091D8C(ActionQueue.current.params[0], ActionQueue.current.params[1],
                   ActionQueue.current.params[2]))
        ActionQueue.running = 0;
}
