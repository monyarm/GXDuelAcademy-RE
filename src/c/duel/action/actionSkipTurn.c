#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void ActionSkipTurn(void) {
    Duelist[ACTION_PLAYER_INDEX()].skip_turn = 1;
    ActionQueue.running = 0;
}
