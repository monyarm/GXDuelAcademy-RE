#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void F_0801DD70(void) {
    Duelist[ACTION_PLAYER_INDEX()].unk_2AA6_0 = 1;
    ActionQueue.running = 0;
}
