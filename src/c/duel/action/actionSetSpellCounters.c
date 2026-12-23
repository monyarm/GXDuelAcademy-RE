#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void ActionSetSpellCounters(void) {
    s32 location = ActionQueue.current.params[0];
    LOCATION_CARD(location).spell_counters = ActionQueue.current.params[1];
    ActionQueue.running = 0;
}
