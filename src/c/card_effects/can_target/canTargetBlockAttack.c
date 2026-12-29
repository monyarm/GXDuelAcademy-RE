#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetBlockAttack(struct CardEffectArgs *args, u16 target) {
    u32 owner = LOCATION_PLAYER(LOCATION_CARD(target).zone);
    enum Zone slot = LOCATION_SLOT(LOCATION_CARD(target).zone);
    if (slot == ZONE_MONSTER && owner != args->player && !LOCATION_CARD(target).defense_position)
        return LOCATION_CARD(target).face_up;
    return 0;
}
