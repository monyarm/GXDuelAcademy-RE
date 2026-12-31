#include "global.h"
#include "game/action.h"
#include "structs/BattleState.h"
#include "structs/DuelField.h"

void ActionNegateAttack(void) {
    BattleState.step = BATTLE_STEP_OVER;
    BattleState.substep = 0;
    DUEL_FIELD->select.phase_step = BATTLE_PHASE_ATTACK_AGAIN;
    DUEL_FIELD->select.phase_substep = 0;
    ActionQueue.running = 0;
}
