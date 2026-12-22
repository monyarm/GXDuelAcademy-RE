#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetEnchantedArrow(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_PLAYER(LOCATION_CARD(target).zone) == args->player) return 0;
    switch (LOCATION_SLOT(LOCATION_CARD(target).zone)) {
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            if (LOCATION_CARD(target).race == TYPE_SPELL) return LOCATION_CARD(target).face_up;
    }
    return 0;
}
