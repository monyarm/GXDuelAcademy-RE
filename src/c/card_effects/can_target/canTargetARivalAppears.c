#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetARivalAppears(struct CardEffectArgs *args, u16 target) {
    s32 i;
    if (target == LOCATION_NONE) return 0;
    if (!LOCATION_CARD(target).face_up) return 0;
    if (LOCATION_PLAYER(LOCATION_CARD(target).zone) == args->player) return 0;
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_MONSTER) return 0;
    for (i = 0; i < (s32)Duelist[args->player].hand_count; i++) {
        s32 location = Duelist[args->player].hand[i];
        if (CanBeSpecialSummonedByEffect(args->player, location) &&
            LOCATION_CARD(target).level == LOCATION_CARD(location).level)
            return 1;
    }
    return 0;
}
