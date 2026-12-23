#include "global.h"
#include "game/action.h"
#include "structs/BattleState.h"
#include "structs/DuelField.h"

/* action 102 */
void F_0801B944(void) {
    BattleState.step = 6;
    BattleState.substep = 0;
    DUEL_FIELD->select.phase_step = 6;
    DUEL_FIELD->select.phase_substep = 0;
    ActionQueue.running = 0;
}
