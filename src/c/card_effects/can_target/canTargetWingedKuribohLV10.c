#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetWingedKuribohLV10(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_PLAYER(LOCATION_CARD(target).zone) == OPPONENT(args->player) &&
        LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER && !LOCATION_CARD(target).defense_position)
        return LOCATION_CARD(target).face_up;
    return 0;
}
