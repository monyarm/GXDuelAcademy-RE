#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* cut card 4985: a Spell Card in the opponent's Graveyard */
s32 ConditionCut4985(struct CardEffectArgs *args) {
    s32 i;

    for (i = 0; i < Duelist[OPPONENT(args->player)].graveyard_count; i++) {
        u16 card = LOCATION_CARD(Duelist[OPPONENT(args->player)].graveyard[i]).card;
        if (CARD_STATS_RACE(card_stats[card]) == TYPE_SPELL) return 1;
    }
    return 0;
}
