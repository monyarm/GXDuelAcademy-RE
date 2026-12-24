#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

// name: low confidence, shared by #5222; Snatch Steal
s32 CanTargetSnatchSteal(struct CardEffectArgs *args, u16 target) {
    if (args->origin == ORIGIN_FACE_UP && args->event == STANDBY_PHASE) return 1;
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_MONSTER) return 0;
    if (LOCATION_PLAYER(LOCATION_CARD(target).zone) == args->player) return 0;
    return LOCATION_CARD(target).face_up;
}
