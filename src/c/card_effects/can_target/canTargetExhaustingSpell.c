#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetExhaustingSpell(struct CardEffectArgs *args, u16 target) {
    if (target == LOCATION_NONE || (LOCATION_SLOT(target) >= 100 && LOCATION_SLOT(target) <= 126) ||
        !LOCATION_CARD(target).face_up || LOCATION_CARD(target).spell_counters == 0)
        return 0;
    return 1;
}
