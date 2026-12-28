#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void ActionSetDropOffActive(void) {
    Duelist[ACTION_PLAYER_INDEX()].drop_off_active = 1;
    ActionQueue.running = 0;
}
