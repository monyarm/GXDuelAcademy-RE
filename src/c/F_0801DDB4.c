#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void F_0801DDB4(void) {
    Duelist[ACTION_PLAYER_INDEX()].unk_2AEE_1 = 1;
    ActionQueue.running = 0;
}
