#include "global.h"
#include "game/duel.h"
#include "card_ids.h"

s32 ConditionSendToGraveyard(void) {
    if (HasCardsInZones(CARD_BANISHER_OF_THE_LIGHT, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_MONSTER,
                        STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 1)) {
        return 0;
    } else {
        return 1;
    }
}
