#include "global.h"
#include "structs/ActionQueue.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/Duelist.h"

void ActionHighlightZone(void) {
    u8 location = ActionQueue.current.params[0];
    u32 zones = MASK_BIT(PLACE_ZONE(LOCATION_CARD(location).zone) + ZONE_INDEX(LOCATION_CARD(location)) +
                         LOCATION_PLAYER(LOCATION_CARD(location).zone) * 11);

    if (ActionQueue.current.params[1]) zones |= MASK_BIT(2 * 11);
    if (ActionQueue.step == 0) {
        SetDuelScreenState(DUEL_SCREEN_HIGHLIGHT, zones);
        ActionQueue.step++;
    } else {
        ActionQueue.running = 0;
    }
}
