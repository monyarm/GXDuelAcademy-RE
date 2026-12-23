#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetGranmargTheRockMonarch(struct CardEffectArgs *args, u16 target) {
    if (target == LOCATION_NONE) return 0;
    switch (LOCATION_SLOT(LOCATION_CARD(target).zone)) {
        case ZONE_MONSTER:
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            if (!LOCATION_CARD(target).face_up) return 1;
    }
    return 0;
}
