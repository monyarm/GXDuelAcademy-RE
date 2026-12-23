#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void ActionRemoveSpellCounters(void) {
    s32 location = ActionQueue.current.params[0];
    s32 count = ActionQueue.current.params[1];
    if (LOCATION_CARD(location).spell_counters > count) LOCATION_CARD(location).spell_counters -= count;
    else LOCATION_CARD(location).spell_counters = 0;
    ActionQueue.running = 0;
}
