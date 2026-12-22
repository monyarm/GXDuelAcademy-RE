#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetDesFeralImp(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_CARD(target).zone == PLAYER_ZONE(args->player, ZONE_GRAVEYARD)) return 1;
    return 0;
}
