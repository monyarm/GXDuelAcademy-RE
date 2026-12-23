#include "global.h"
#include "game/action.h"

void ActionUnlinkCard(void) {
    UnlinkCard(ActionQueue.current.params[0]);
    ActionQueue.running = 0;
}
