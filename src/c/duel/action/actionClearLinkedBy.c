#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

/* forget the cards linked to a card */
void ActionClearLinkedBy(void) {
    s32 location = ActionQueue.current.params[0];
    LOCATION_CARD(location).linked_by_count = 0;
    ActionQueue.running = 0;
}
