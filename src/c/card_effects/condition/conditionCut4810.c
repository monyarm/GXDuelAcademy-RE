#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"

u16 ConditionOnSummon(struct CardEffectArgs *args);
s32 CountCardInZones(enum CardId card, s32 exclude, u32 players, enum ZoneMask zones,
                     enum CardStateMask states, s32 flags);

/* a cut card (4810), probably The Flute of Summoning Dragon: card 4747 (then Lord of D.) is face-up on the field and
   the hand holds a Dragon other than a Toon */
s32 ConditionCut4810(struct CardEffectArgs *args) {
    s32 i;

    if (!ConditionOnSummon(args)) return 0;
    if (CountCardInZones(CARD_ORD_4747, LOCATION_NONE, PLAYER_MASK_BOTH, 1, 14, 0) > 0)
        for (i = 0; i < Duelist[args->player].hand_count; i++) {
            u32 card = LOCATION_CARD(Duelist[args->player].hand[i]).card;

            if (CARD_STATS_RACE(card_stats[card]) == TYPE_DRAGON && GetToonClass(card) == 0) return 1;
        }
    return 0;
}
