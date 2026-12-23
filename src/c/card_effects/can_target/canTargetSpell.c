#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetSpell(struct CardEffectArgs *args, u16 target) {
    if (target == args->location) return 0;
    switch (LOCATION_SLOT(LOCATION_CARD(target).zone)) {
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            if (!LOCATION_CARD(target).face_up ||
                CARD_STATS_RACE(card_stats[LOCATION_CARD(target).card]) != TYPE_TRAP) {
            accept:
                return 1;
            }
            switch (card_number_to_id[LOCATION_CARD(target).card]) {
                case CARD_METAL_REFLECT_SLIME:
                case CARD_EMBODIMENT_OF_APOPHIS:
                case CARD_ORD_5935:
                case CARD_RED_GADGET_STRONGHOLD:
                    goto accept;
            }
    }
    return 0;
}
