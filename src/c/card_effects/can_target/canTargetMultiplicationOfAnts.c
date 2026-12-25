#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetMultiplicationOfAnts(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_PLAYER(LOCATION_CARD(target).zone) != args->player) return 0;
    if (REGION_JP && !LOCATION_CARD(target).face_up) return 0;
    if (LOCATION_CARD(target).race == TYPE_INSECT)
        return (u16)CanTributeCard(target, TRIBUTE_FOR_EFFECT, args->location);
    return 0;
}
