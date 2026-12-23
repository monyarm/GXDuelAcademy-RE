#include "global.h"
#include "game/action.h"
#include "structs/BattleState.h"
#include "structs/DuelField.h"

void ActionEndBattle(void) {
    BattleState.ended = 1;
    BattleState.step = 6;
    BattleState.substep = 0;
    DUEL_FIELD->select.unk_20_15 = 7;
    DUEL_FIELD->select.unk_20_23 = 0;
    ActionQueue.running = 0;
}
