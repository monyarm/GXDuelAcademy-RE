#include "global.h"
#include "game/action.h"
#include "structs/BattleState.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

/* action 101: Fairy Box makes the attacker's ATK 0 for this battle */
void ActionZeroAttackerAtk(void) {
    if (!SysState.duel_linked || !DUEL_FIELD->select.turn_player) BattleState.attacker_atk_zeroed = 1;
    ActionQueue.running = 0;
}
