#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void ActionSetLifetime(void) {
    LOCATION_CARD(LOW_BYTE(ActionQueue.current.params[0])).lifetime = (u32)ActionQueue.current.params[1];
    ActionQueue.running = 0;
}
