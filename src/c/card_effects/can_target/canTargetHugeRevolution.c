#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetHugeRevolution(struct CardEffectArgs *args, u16 target) {
    u16 zone = LOCATION_CARD(target).zone;
    if (LOCATION_PLAYER(zone) != OPPONENT(args->player)) return 0;
    switch (LOCATION_SLOT(zone)) {
        case ZONE_MONSTER:
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
        case ZONE_HAND:
            return 1;
    }
    return 0;
}
