#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void F_0801C92C(void) {
    LOCATION_CARD(LOW_BYTE(ActionQueue.current.params[0])).unk_10_2 = ActionQueue.current.params[1];
    ActionQueue.running = 0;
}
