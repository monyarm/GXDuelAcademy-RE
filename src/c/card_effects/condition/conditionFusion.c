#include "global.h"
#include "card_ids.h"
#include "card_types.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"

s32 BuildTargetListExec(u32 player, u32 location, u8 *list);

/* the materials of a Fusion Monster in the Fusion Deck are there; for Power Bond a Machine */
s32 ConditionFusion(struct CardEffectArgs *args, u32 target) {
    u8 sorted[32];
    u8 materials[128];
    s32 last = 0;
    s32 i;
    s32 swapped;

    if (!ConditionCanActivate(args, target)) return 0;
    for (i = 0; i < Duelist[args->player].fusion_deck_count; i++)
        sorted[i] = Duelist[args->player].fusion_deck[i];
    do {
        swapped = 0;
        for (i = 0; i < Duelist[args->player].fusion_deck_count - 1; i++) {
            if (LOCATION_CARD(sorted[i]).card > LOCATION_CARD(sorted[i + 1]).card) {
                u8 other = sorted[i];

                sorted[i] = sorted[i + 1];
                sorted[i + 1] = other;
                swapped = 1;
            }
        }
    } while (swapped);
    for (i = 0; i < Duelist[args->player].fusion_deck_count; i++) {
        s32 location = sorted[i];

        if (LOCATION_CARD(location).card == last) continue;
        last = LOCATION_CARD(location).card;
        if (BuildTargetListExec(args->player, location, materials) &&
            (card_number_to_id[LOCATION_CARD(args->location).card] != CARD_POWER_BOND ||
             LOCATION_CARD(location).race == TYPE_MACHINE))
            return 1;
    }
    return 0;
}
