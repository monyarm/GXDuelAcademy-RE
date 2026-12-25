#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionATeamTrapDisposalUnit(struct CardEffectArgs *args, struct CardEffectArgs *chained) {
    if (!chained) return 0;
    if (chained->player == args->player) return 0;
    if (CARD_STATS_RACE(card_stats[LOCATION_CARD(chained->location).card]) != TYPE_TRAP) return 0;
    if (!(u16)CanTributeCard(args->location, TRIBUTE_FOR_EFFECT, args->location)) return 0;
    return 1;
}
