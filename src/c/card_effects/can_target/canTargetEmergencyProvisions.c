#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetEmergencyProvisions(struct CardEffectArgs *args, u16 target) {
    if (target == LOCATION_NONE) return 0;
    if (target == args->location) return 0;
    if (LOCATION_PLAYER(LOCATION_CARD(target).zone) != args->player) return 0;
    switch (LOCATION_SLOT(LOCATION_CARD(target).zone)) {
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            if (card_number_to_id[LOCATION_CARD(target).card] != CARD_DARK_MAGICIAN_OF_CHAOS) return 1;
    }
    return 0;
}
