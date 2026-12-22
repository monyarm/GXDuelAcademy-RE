#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetMaliceDispersion(struct CardEffectArgs *args, u16 target) {
    if ((LOCATION_SLOT(target) >= 100 && LOCATION_SLOT(target) <= 126)) return 0;
    if (CanTargetTrapCard(args, target) != 0 &&
        CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(target).card]) == 4)
        return 1;
    return 0;
}
