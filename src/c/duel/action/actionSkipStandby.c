#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void ActionSkipStandby(void) {
    Duelist[ACTION_PLAYER_INDEX()].skip_standby = ActionQueue.current.params[0];
    ActionQueue.running = 0;
}
