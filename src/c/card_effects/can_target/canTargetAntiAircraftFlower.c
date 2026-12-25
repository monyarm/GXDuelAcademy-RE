#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetAntiAircraftFlower(struct CardEffectArgs *args, u16 target) {
    if (!(LOCATION_CARD(target).zone == PLAYER_ZONE(args->player, ZONE_MONSTER))) return 0;
    if (LOCATION_CARD(target).race != TYPE_INSECT) return 0;
    return (u16)CanTributeCard(target, TRIBUTE_FOR_EFFECT, args->location);
}
