#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 ConditionGroundCollapse(void) {
    s32 empty = 0;
    s32 player, i;
    for (player = 0; player < 2; player++) {
        for (i = 0; i < 5; i++) {
            if (DUEL_FIELD->select.field[player][i] == LOCATION_NONE &&
                !((Duelist[player].blocked_monster_zones >> i) & 1)) {
                empty++;
                if (empty > 1) return 1;
            }
        }
    }
    return 0;
}
