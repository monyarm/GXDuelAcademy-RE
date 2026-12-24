#include "global.h"
#include "game/action.h"
#include "structs/BattleState.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

/* action 101 */
void F_0801B9A0(void) {
    if (!SysState.duel_linked || !DUEL_FIELD->select.turn_player) BattleState.unk_1_3 = 1;
    ActionQueue.running = 0;
}
