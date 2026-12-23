#include "global.h"
#include "structs/CardStats.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetTheLawOfTheNormal(struct CardEffectArgs *args, u16 target) {
    if (target == LOCATION_NONE) return 0;
    switch (LOCATION_SLOT(LOCATION_CARD(target).zone)) {
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            return 1;
        case ZONE_MONSTER:
            if (!LOCATION_CARD(target).face_up) return 1;
            if (!IS_TOKEN_SLOT(LOCATION_SLOT(target))) {
                u32 card = LOCATION_CARD(target).card;
                if (!CARD_STATS_IS_MONSTER(card_stats[card])) return 1;
                if (CARD_STATS_CATEGORY(card_stats[card]) != CATEGORY_NORMAL) return 1;
            }
            if (LOCATION_CARD(target).level <= 2u) return 0;
            return 1;
    }
    return 0;
}
