#include "global.h"
#include "structs/ActionQueue.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/DuelField.h"

void RefreshCardStats(u32 location);

/* works out a card's stats again and shows the change if it is on the field or in a hand */
void ActionRefreshSelectedCard(void) {
    u8 location = ActionQueue.current.params[0];
    u8 zone = LOCATION_CARD(location).zone;
    u8 index = LOCATION_CARD(location).zone_index;

    if (ActionQueue.step == 0) {
        RefreshCardStats(location);
        switch
            PLACE_ZONE(LOCATION_CARD(location).zone) {
                case ZONE_MONSTER:
                case ZONE_SPELL_TRAP:
                case ZONE_FIELD:
                case ZONE_HAND:
                    SetDuelScreenState(DUEL_SCREEN_UNK_2,
                                       SCREEN_PARAMS(ActionQueue.current.id & ACTION_PLAYER_1 ? 3 : 2,
                                                     HALFWORD(zone, index)));
                    ActionQueue.step++;
                    return;
            }
    }
    ActionQueue.running = 0;
}
