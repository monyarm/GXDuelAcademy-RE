#include "global.h"
#include "structs/ActionQueue.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/Duelist.h"

void RefreshCardStats(u32 location);
void SetDuelScreenState(DuelScreenState16 state, u32 param);

void ActionRefreshCardStats(void) {
    u8 location = ActionQueue.current.params[0];
    u8 zone = LOCATION_CARD(location).zone;
    u8 place = (u16)LOCATION_CARD(location).zone_index;

    switch (ActionQueue.step) {
        case 0:
            RefreshCardStats(location);
            switch
                PLACE_ZONE(LOCATION_CARD(location).zone) {
                    case ZONE_MONSTER:
                    case ZONE_SPELL_TRAP:
                    case ZONE_FIELD:
                    case ZONE_HAND:
                        SetDuelScreenState(DUEL_SCREEN_SELECT,
                                           SCREEN_PARAMS(ACTION_PLAYER(), HALFWORD(zone, place)));
                        ActionQueue.step++;
                        return;
                }
    }
    ActionQueue.running = 0;
}
