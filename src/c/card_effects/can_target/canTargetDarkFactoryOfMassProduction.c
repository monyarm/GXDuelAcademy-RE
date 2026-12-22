#include "global.h"

#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 CanTargetDarkFactoryOfMassProduction(struct CardEffectArgs *args, u16 target) {
    if (!IS_TOKEN_SLOT(LOCATION_SLOT(target))) {
        if (LOCATION_CARD(target).zone == PLAYER_ZONE(args->player, ZONE_GRAVEYARD) &&
            CARD_STATS_IS_MONSTER(card_stats[LOCATION_CARD(target).card]) &&
            CARD_STATS_CATEGORY(card_stats[LOCATION_CARD(target).card]) == CATEGORY_NORMAL)
            return 1;
    }
    return 0;
}
