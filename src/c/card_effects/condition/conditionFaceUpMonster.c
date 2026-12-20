#include "global.h"
#include "game/duel.h"
#include "card_ids.h"

s32 ConditionFaceUpMonster(void) {
    if (CountCardInZones(CARD_LIGHT_OF_INTERVENTION, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP,
                         STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE | STATE_UNK_8, 1) != 0) {
        return 0;
    } else {
        return 1;
    }
}
