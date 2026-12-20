#include "global.h"
#include "game/duel.h"

s32 ConditionCut4592(void) {
    s32 v0;
    if ((s32)CountCardInZones(0, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP | ZONE_MASK_FIELD,
                              STATE_FACE_DOWN | STATE_ATTACK | STATE_DEFENSE, 0) > 1) {
        v0 = 1;
    } else {
        v0 = 0;
    }
    return v0;
}
