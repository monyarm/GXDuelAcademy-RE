#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

void MarkMonsterCannotAttack(void) {
    u32 player = LOCATION_PLAYER(ActionQueue.current.params[0]);
    u32 zone = LOCATION_SLOT(ActionQueue.current.params[0]);
    SetCardFlag(player, zone, CARD_FLAG_CANNOT_ATTACK);
    ClearCardFlag(player, zone, CARD_FLAG_CAN_ATTACK);
    ActionQueue.running = 0;
}
