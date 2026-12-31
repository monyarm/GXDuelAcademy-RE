#include "global.h"
#include "game/action.h"
#include "structs/BattleState.h"
#include "structs/DuelField.h"

void ActionEndBattle(void) {
    BattleState.ended = 1;
    BattleState.step = BATTLE_STEP_OVER;
    BattleState.substep = 0;
    DUEL_FIELD->select.phase_step = BATTLE_PHASE_END_EVENT;
    DUEL_FIELD->select.phase_substep = 0;
    ActionQueue.running = 0;
}
