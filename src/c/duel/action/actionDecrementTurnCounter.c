#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void ActionDecrementTurnCounter(void) {
    s32 location = ActionQueue.current.params[0];
    LOCATION_CARD(location).turn_counter--;
    ActionQueue.running = 0;
}
