#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void ActionSkipBattle(void) {
    Duelist[ACTION_PLAYER_INDEX()].skip_battle = ActionQueue.current.params[0];
    ActionQueue.running = 0;
}
