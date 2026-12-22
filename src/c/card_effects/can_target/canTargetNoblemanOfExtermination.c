#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetNoblemanOfExtermination(struct CardEffectArgs *args, u16 target) {
    if (args->location == target) return 0;
    switch (LOCATION_SLOT(LOCATION_CARD(target).zone)) {
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            if (!LOCATION_CARD(target).face_up) return 1;
    }
    return 0;
}
