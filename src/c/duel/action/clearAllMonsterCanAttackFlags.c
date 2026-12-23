#include "global.h"
#include "game/action.h"
#include "structs/DuelField.h"

void ClearAllMonsterCanAttackFlags(void) {
    s32 player, zone;
    for (player = 0; player <= 1; player++) {
        for (zone = 0; zone <= 4; zone++) {
            u8 location = DUEL_FIELD->select.field[player][zone];
            if (location != LOCATION_NONE) ClearCardFlagAt(location, CARD_FLAG_CAN_ATTACK);
        }
    }
    ActionQueue.running = 0;
}
