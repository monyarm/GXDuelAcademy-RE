#include "global.h"
#include "game/action.h"

void ActionLinkCardOrZone(void) {
    LinkCardOrZone(ACTION_PLAYER(), ActionQueue.current.params[2], ActionQueue.current.params[0],
                   ActionQueue.current.params[1]);
    ActionQueue.running = 0;
}
