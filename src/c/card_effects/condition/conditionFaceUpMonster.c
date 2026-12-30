#include "global.h"
#include "game/duel.h"
#include "card_ids.h"

s32 ConditionFaceUpMonster(void) {
    if (HasCardsInZones(CARD_LIGHT_OF_INTERVENTION, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP,
                        STATE_ACTIVE, 1)) {
        return 0;
    } else {
        return 1;
    }
}
