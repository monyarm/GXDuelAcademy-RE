#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 EffectCut4902(struct CardEffectArgs *args) {
    if (!args->negated && args->target_count == 1) {
        if (LOCATION_CARD(args->targets[0]).face_up) FlipFieldCard(args->player, args->targets[0], 0);
    }
    return 0;
}
