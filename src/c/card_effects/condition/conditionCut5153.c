#include "global.h"
#include "structs/MapMenu.h"
#include "structs/CardStats.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/duel.h"

extern const u32 card_stats[];

/* cut card 5153 (Type Zero Magic Crusher): a Spell in the hand can be discarded */
s32 ConditionCut5153(struct CardEffectArgs *args) {
    s32 i;

    for (i = 0; i < Duelist[args->player].hand_count; i++) {
        if (CARD_STATS_RACE(card_stats[LOCATION_CARD(Duelist[args->player].hand[i]).card]) == TYPE_SPELL)
            return 1;
    }
    return 0;
}
