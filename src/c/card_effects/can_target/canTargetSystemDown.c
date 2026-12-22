#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetSystemDown(struct CardEffectArgs *args, u16 target) {
    if (target != LOCATION_NONE && LOCATION_PLAYER(LOCATION_CARD(target).zone) != args->player) {
        switch (LOCATION_SLOT(LOCATION_CARD(target).zone)) {
            case ZONE_MONSTER:
                if (!LOCATION_CARD(target).face_up) break;
            case ZONE_GRAVEYARD:
                if (LOCATION_CARD(target).race == TYPE_MACHINE) return 1;
        }
    }
    return 0;
}
