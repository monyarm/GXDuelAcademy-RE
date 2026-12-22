#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* name: low confidence, shared by Assault on GHQ; D.D. Trap Hole; Desert Sunlight */
s32 CanTargetSummonedMonster(struct CardEffectArgs *args, u16 target) {
    if (target != LOCATION_NONE && LOCATION_PLAYER(LOCATION_CARD(target).zone) == args->player &&
        LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER)
        return 1;
    return 0;
}
