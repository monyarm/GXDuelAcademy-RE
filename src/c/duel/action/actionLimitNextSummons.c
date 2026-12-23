#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

/* parameters: the bits to set and the bits to clear */
void ActionLimitNextSummons(void) {
    Duelist[ACTION_PLAYER_INDEX()].next_summon_limits |= ActionQueue.current.params[0];
    Duelist[ACTION_PLAYER_INDEX()].next_summon_limits &= ~ActionQueue.current.params[1];
    ActionQueue.running = 0;
}
