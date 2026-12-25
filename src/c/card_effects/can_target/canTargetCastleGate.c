#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetCastleGate(struct CardEffectArgs *args, u16 target) {
    if (target == LOCATION_NONE) return 0;
    if (LOCATION_PLAYER(LOCATION_CARD(target).zone) != args->player) return 0;
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_MONSTER) return 0;
    if (LOCATION_CARD(target).level > 5u) return 0;
    return (u16)CanTributeCard(target, TRIBUTE_FOR_EFFECT, args->location);
}
