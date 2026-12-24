#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void ActionEndBattlePhase(void) {
    Duelist[ACTION_PLAYER_INDEX()].end_battle_phase = ActionQueue.current.params[0];
    ActionQueue.running = 0;
}
