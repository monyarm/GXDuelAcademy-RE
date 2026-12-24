#include "global.h"
#include "card_types.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"

u16 ConditionDeckHasMatch(struct CardEffectArgs *args, u32 target);

/* 2 other Spells are in the hand, and there is a Spell to take back */
s32 ConditionSpellReproduction(struct CardEffectArgs *args, u32 target) {
    s32 count = 0;
    s32 i;

    if (!ConditionSendToGraveyard(args, target)) return 0;
    for (i = 0; i < Duelist[args->player].hand_count; i++) {
        u32 location = Duelist[args->player].hand[i];
        u32 card = LOCATION_U8_CARD(location).card;

        if (CARD_STATS_RACE(card_stats[card]) == TYPE_SPELL && location != args->location) {
            count++;
            if (count == 2) return ConditionDeckHasMatch(args, target);
        }
    }
    return 0;
}
