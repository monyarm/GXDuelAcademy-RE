#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetSpellPurification(struct CardEffectArgs *args, u16 target) {
    u16 location;

    if (target == 255) {
        return 0;
    }
    location = target;
    if (LOCATION_SLOT(location) >= 100 && LOCATION_SLOT(location) < (100 + 27)) {
        return 0;
    }
    if (LOCATION_CARD(location).zone != ZONE_SPELL_TRAP) {
        return 0;
    }
    if (CARD_STATS_RACE(card_stats[LOCATION_CARD(location).card]) != TYPE_SPELL) {
        return 0;
    }
    if (CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(location).card]) != 4) {
        do {
            return 0;
        } while (0);
    }
    return LOCATION_CARD(location).face_up;
}
