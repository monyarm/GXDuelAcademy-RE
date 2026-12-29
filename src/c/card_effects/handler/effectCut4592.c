#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectCut4592(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated && args->target_count == 2) {
        for (i = 0; i < args->target_count; i++) {
            u8 location = args->targets[i];
            if (!LOCATION_U8_CARD(location).face_up) DestroyCard(args->player, location, args->location);
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
