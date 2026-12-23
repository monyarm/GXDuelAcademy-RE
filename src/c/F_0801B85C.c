#include "global.h"
#include "game/action.h"

u32 F_08091D28(void);
void F_08091D4C(u32, u32);

void F_0801B85C(void) {
    switch (ActionQueue.step) {
        case 0:
            if (F_08091D28()) ActionQueue.step++;
            break;
        default:
            F_08091D4C(ActionQueue.current.params[0], ActionQueue.current.params[1]);
            ActionQueue.running = 0;
            break;
    }
}
