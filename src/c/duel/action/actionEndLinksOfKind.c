#include "global.h"
#include "game/action.h"

void EndLinksOfKind(u32, u32);

void ActionEndLinksOfKind(void) {
    EndLinksOfKind(ActionQueue.current.params[0], ActionQueue.current.params[1]);
    ActionQueue.running = 0;
}
