#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void F_0801DE4C(void) {
    Duelist[ACTION_PLAYER_INDEX()].unk_2AA4_3 = ActionQueue.current.params[0];
    ActionQueue.running = 0;
}
