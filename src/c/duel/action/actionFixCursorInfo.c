#include "global.h"
#include "game/action.h"

void FixCursorInfo(u32, u32);

void ActionFixCursorInfo(void) {
    FixCursorInfo(ActionQueue.current.params[0], ActionQueue.current.params[1]);
    ActionQueue.running = 0;
}
