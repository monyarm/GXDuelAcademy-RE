#include "global.h"
#include "game/action.h"

void F_0800BB70(u32, u32);

void F_0801F2DC(void) {
    F_0800BB70(ActionQueue.current.params[0], ActionQueue.current.params[1]);
    ActionQueue.running = 0;
}
