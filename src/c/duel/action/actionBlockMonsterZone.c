#include "global.h"
#include "structs/ActionQueue.h"
#include "structs/Duelist.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/DuelField.h"

void ActionBlockMonsterZone(void) {
    u32 player = LOCATION_PLAYER(ActionQueue.current.params[0]);
    s32 zone = LOCATION_SLOT(ActionQueue.current.params[0]);

    if (zone <= 4 && ActionQueue.step == 0) {
        if (ActionQueue.current.params[1]) {
            u32 blocked = Duelist[player].blocked_monster_zones;

            blocked |= MASK_BIT(zone);
            Duelist[player].blocked_monster_zones = blocked;
        } else Duelist[player].blocked_monster_zones &= ~MASK_BIT(zone);
        if (DUEL_FIELD->select.field[player][zone] == LOCATION_NONE) {
            SetDuelScreenState(DUEL_SCREEN_BLOCK_ZONE,
                               SCREEN_PARAMS(ActionQueue.current.params[0], ActionQueue.current.params[1]));
            ActionQueue.step++;
            return;
        }
    }
    ActionQueue.running = 0;
}
