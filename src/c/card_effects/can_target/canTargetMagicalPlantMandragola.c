#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetMagicalPlantMandragola(struct CardEffectArgs *args, u16 target) {
    if (target == LOCATION_NONE) return 0;
    if (IS_TOKEN_SLOT(LOCATION_SLOT(target))) return 0;
    if (!LOCATION_CARD(target).face_up) return 0;
    switch (LOCATION_SLOT(LOCATION_CARD(target).zone)) {
        case ZONE_MONSTER:
        case ZONE_SPELL_TRAP:
            return (u16)CanPlaceSpellCounter(target);
    }
    return 0;
}
