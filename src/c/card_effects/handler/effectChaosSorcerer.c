#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectChaosSorcerer(struct CardEffectArgs *args) {
    if (CARD_EFFECT_ARGS_TARGET_COUNT(args) == 1 && CanTargetFaceUpMonster(args, args->target))
        F_08018544(args->player, args->target, LOCATION_CARD(args->location).card);
    F_08018850(args->location);
    return 0;
}
