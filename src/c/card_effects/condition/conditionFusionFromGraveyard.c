#include "global.h"
#include "card_ids.h"
#include "card_predicates/elemental_hero_cases.inc"
#include "card_types.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

/* Miracle Fusion and Dragon's Mirror: whether the player has a Fusion Deck monster they could summon.
   Walks a copy of the Fusion Deck sorted by card number, so each card is tried once: Miracle Fusion
   takes an Elemental Hero, Dragon's Mirror a Dragon. */
s32 ConditionFusionFromGraveyard(struct CardEffectArgs *args, s32 target) {
    u8 candidates[32];
    u8 materials[128];
    u32 last = 0;
    s32 i;
    s32 swapped;
    if (ConditionCanActivate(args, target) == 0) return 0;
    for (i = 0; i < Duelist[args->player].fusion_deck_count; i++)
        candidates[i] = Duelist[args->player].fusion_deck[i];
    do {
        swapped = 0;
        for (i = 0; i < Duelist[args->player].fusion_deck_count - 1; i++) {
            if (LOCATION_CARD(candidates[i]).card > LOCATION_CARD(candidates[i + 1]).card) {
                u8 t = candidates[i];
                candidates[i] = candidates[i + 1];
                candidates[i + 1] = t;
                swapped = 1;
            }
        }
    } while (swapped);
    for (i = 0; i < Duelist[args->player].fusion_deck_count; i++) {
        s32 location = candidates[i];
        if (LOCATION_CARD(location).card != last) {
            last = LOCATION_CARD(location).card;
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_MIRACLE_FUSION:
                    switch (card_number_to_id[LOCATION_CARD(location).card]) {
                        ELEMENTAL_HERO_CASES
                        if (ListGraveyardFusionMaterials(args->player, location, materials)) return 1;
                    }
                    break;
                case CARD_DRAGONS_MIRROR:
                    if (CARD_STATS_RACE(card_stats[LOCATION_CARD(location).card]) == TYPE_DRAGON) {
                        if (ListGraveyardFusionMaterials(args->player, location, materials)) return 1;
                    }
                    break;
            }
        }
    }
    return 0;
}
