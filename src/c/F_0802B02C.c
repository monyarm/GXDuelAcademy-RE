#include "global.h"
#include "card_ids.h"
#include "card_predicates/is_spirit_monster_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"

u32 CannotBeSpecialSummoned(u16 card);

/* the card is a monster of level 4 or less in the player's hand that can be Special Summoned, and no Spirit */
s32 F_0802B02C(struct CardEffectArgs *args, u16 location) {
    u16 number = LOCATION_CARD(location).card;

    if (LOCATION_PLAYER(LOCATION_CARD(location).zone) != args->player) return 0;
    if (LOCATION_SLOT(LOCATION_CARD(location).zone) != ZONE_HAND) return 0;
    if (!CARD_STATS_IS_MONSTER(card_stats[number])) return 0;
    if (CannotBeSpecialSummoned(number)) return 0;
    if ((u32)LOCATION_CARD(location).level > 4) return 0;
    switch (card_number_to_id[number]) {
        IS_SPIRIT_MONSTER_CASES
        return 0;
    }
    return 1;
}
