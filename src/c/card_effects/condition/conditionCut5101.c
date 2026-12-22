#include "global.h"
#include "structs/CardStats.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

// used only by cut card 5101 (Chosen One); names from the Konami card id (YGOPRODeck)
s32 ConditionCut5101(struct CardEffectArgs *args) {
    s32 others = 0;
    s32 monsters = 0;
    s32 i;
    if (!CountEmptyFieldSlots(args->player)) return 0;
    for (i = 0; i < (s32)Duelist[args->player].hand_count; i++) {
        if (Duelist[args->player].hand[i] != args->location) {
            u32 card = LOCATION_CARD(Duelist[args->player].hand[i]).card;
            if (CARD_STATS_IS_MONSTER(card_stats[card])) {
                if (!CannotBeSpecialSummoned(card)) monsters++;
            } else {
                others++;
            }
        }
    }
    if (monsters && others > 1) return 1;
    return 0;
}
