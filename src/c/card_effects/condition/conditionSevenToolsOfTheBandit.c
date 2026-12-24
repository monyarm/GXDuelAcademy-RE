#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionSevenToolsOfTheBandit(struct CardEffectArgs *args, struct CardEffectArgs *chained) {
    if (!chained) return 0;
    if (chained->origin == ORIGIN_FACE_UP) return 0;
    if (CARD_STATS_RACE(card_stats[LOCATION_CARD(chained->location).card]) != TYPE_TRAP) return 0;
    return (u16)CanPayLifePoints(args->player, args->location, 1000);
}
