#include "global.h"
#include "game/action.h"

void F_0800EC14(u32);

void F_0801C5B0(void) {
    F_0800EC14(ActionQueue.current.params[0]);
    ActionQueue.running = 0;
}
