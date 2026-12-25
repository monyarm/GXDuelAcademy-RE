#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetUltraEvolutionPill(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_PLAYER(LOCATION_CARD(target).zone) != args->player) return 0;
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_MONSTER) return 0;
    if (LOCATION_CARD(target).race != TYPE_REPTILE) return 0;
    return (u16)CanTributeCard(target, TRIBUTE_FOR_EFFECT, args->location);
}
