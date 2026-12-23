#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void F_0801DDF8(void) {
    Duelist[ACTION_PLAYER_INDEX()].unk_2AA5_5 = ActionQueue.current.params[0];
    ActionQueue.running = 0;
}
