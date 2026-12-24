#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetMaskOfDispel(struct CardEffectArgs *args, u16 target) {
    if (args->origin == ORIGIN_FACE_UP && args->event == STANDBY_PHASE) return 1;
    if (target == args->location) return 0;
    if (!LOCATION_CARD(target).face_up) return 0;
    switch (LOCATION_SLOT(LOCATION_CARD(target).zone)) {
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            if (CARD_STATS_RACE(card_stats[LOCATION_CARD(target).card]) == TYPE_SPELL) return 1;
    }
    return 0;
}
