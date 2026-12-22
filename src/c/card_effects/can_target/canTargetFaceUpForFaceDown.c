#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* name: low confidence, shared by #4902; Book of Moon; Tsukuyomi */
s32 CanTargetFaceUpForFaceDown(struct CardEffectArgs *args, u16 target) {
    if (target != LOCATION_NONE && !(LOCATION_SLOT(target) >= 100 && LOCATION_SLOT(target) <= 126) &&
        LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER && LOCATION_CARD(target).face_up)
        return 1;
    return 0;
}
