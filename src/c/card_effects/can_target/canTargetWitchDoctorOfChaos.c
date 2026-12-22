#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetWitchDoctorOfChaos(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_GRAVEYARD &&
        CARD_STATS_IS_MONSTER(card_stats[LOCATION_CARD(target).card]))
        return 1;
    return 0;
}
