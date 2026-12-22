#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 EffectCut4902(struct CardEffectArgs *args) {
    if (!args->negated && CARD_EFFECT_ARGS_TARGET_COUNT(args) == 1) {
        if (LOCATION_CARD(args->target).face_up) F_0801A2BC(args->player, args->target, 0);
    }
    return 0;
}
