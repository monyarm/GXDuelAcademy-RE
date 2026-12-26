#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void ActionSetEffectValueBytes(void) {
    LOCATION_CARD(ActionQueue.current.params[0]).effect_value =
        LOW_BYTE(ActionQueue.current.params[2]) << 8 | LOW_BYTE(ActionQueue.current.params[1]);
    ActionQueue.running = 0;
}
