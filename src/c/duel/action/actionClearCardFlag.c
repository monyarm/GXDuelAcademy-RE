#include "global.h"
#include "game/action.h"

void ActionClearCardFlag(void) {
    ClearCardFlag(LOCATION_PLAYER(ActionQueue.current.params[0]),
                  LOCATION_SLOT(ActionQueue.current.params[0]), ActionQueue.current.params[1]);
    ActionQueue.running = 0;
}
