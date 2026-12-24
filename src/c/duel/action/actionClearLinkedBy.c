#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void ActionClearLinkedBy(void) {
    s32 location = ActionQueue.current.params[0];
    LOCATION_CARD(location).linked_by_count = 0;
    ActionQueue.running = 0;
}
