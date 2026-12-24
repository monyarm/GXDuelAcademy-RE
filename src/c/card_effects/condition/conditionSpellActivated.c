#include "global.h"
#include "card_ids.h"
#include "structs/CardStats.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"

u16 ConditionHandNotEmpty(struct CardEffectArgs *args, struct CardEffectArgs *target);

/* name: low confidence, shared by Dark Paladin; Magic Jammer.
   A Spell Card was activated that can be negated by discarding a card */
s32 ConditionSpellActivated(struct CardEffectArgs *args, struct CardEffectArgs *target) {
    if (target == NULL) return 0;
    if (target->origin == ORIGIN_FACE_UP) return 0;
    if (target->origin == ORIGIN_GRAVEYARD) return 0;
    if (CARD_STATS_RACE(card_stats[LOCATION_CARD(target->location).card]) != TYPE_SPELL) return 0;
    if (!ConditionHandNotEmpty(args, target)) return 0;
    if (card_number_to_id[LOCATION_CARD(target->location).card] == CARD_ORD_5246) return 0;
    return 1;
}
