#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void ActionSetAttackLockTurns(void) {
    LOCATION_CARD(LOW_BYTE(ActionQueue.current.params[0])).attack_lock_turns = ActionQueue.current.params[1];
    ActionQueue.running = 0;
}
