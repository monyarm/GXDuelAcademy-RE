#include "global.h"
#include "structs/CardStats.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetChaosEnd(struct CardEffectArgs *args, u16 target) {
    if (target == LOCATION_NONE) return 0;
    if (IS_TOKEN_SLOT(LOCATION_SLOT(target))) return 1;
    switch (LOCATION_SLOT(LOCATION_CARD(target).zone)) {
        case ZONE_MONSTER:
            return 1;
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            if (CARD_STATS_IS_MONSTER(card_stats[LOCATION_CARD(target).card])) return 1;
    }
    return 0;
}
