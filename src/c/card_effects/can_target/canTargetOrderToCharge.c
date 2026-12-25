#include "global.h"
#include "structs/CardStats.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetOrderToCharge(struct CardEffectArgs *args, u16 target) {
    if (target == LOCATION_NONE) return 0;
    if (IS_TOKEN_SLOT(LOCATION_SLOT(target))) return 0;
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_MONSTER) return 0;
    if (LOCATION_PLAYER(LOCATION_CARD(target).zone) != args->player) return 0;
    if (!LOCATION_CARD(target).face_up) return 0;
    if (!CARD_STATS_IS_MONSTER(card_stats[LOCATION_CARD(target).card])) return 0;
    if (CARD_STATS_CATEGORY(card_stats[LOCATION_CARD(target).card]) != CATEGORY_NORMAL) return 0;
    return (u16)CanTributeCard(target, TRIBUTE_FOR_EFFECT, args->location);
}
