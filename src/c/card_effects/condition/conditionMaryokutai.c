#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"

u16 CanTributeCard(u32 location, enum TributeFor tribute_for, u32 source);

s32 ConditionMaryokutai(struct CardEffectArgs *args, struct CardEffectArgs *chained) {
    if (DUEL_FIELD->select.turn_player == args->player) return 0;
    if (chained == NULL) return 0;
    if ((enum Type)CARD_STATS_RACE(card_stats[LOCATION_CARD(chained->location).card]) != TYPE_SPELL) return 0;
    if (card_number_to_id[LOCATION_CARD(chained->location).card] == CARD_ORD_5246) return 0;
    if (!CanTributeCard(args->location, TRIBUTE_FOR_EFFECT, args->location)) return 0;
    return 1;
}
