#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void ActionClearSpellCounters(void) {
    s32 location = ActionQueue.current.params[0];
    LOCATION_CARD(location).spell_counters = 0;
    ActionQueue.running = 0;
}
