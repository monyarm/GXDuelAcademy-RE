#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void ActionSetEffectValue(void) {
    s32 location = ActionQueue.current.params[0];
    s32 value = ActionQueue.current.params[1];
    LOCATION_CARD(location).effect_value = value;
    ActionQueue.running = 0;
}
