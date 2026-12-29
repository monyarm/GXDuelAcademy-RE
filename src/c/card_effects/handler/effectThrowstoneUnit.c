#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectThrowstoneUnit(struct CardEffectArgs *args)
{
    u32 atk;
    if (args->target_count == 4) {
        s32 target = args->targets[3];
        atk = LOCATION_CARD(args->location).atk;
        if (args->targets[2] == args->location) atk = TARGETS_AS_NUMBER(args, 0);
        if ((u32)LOCATION_CARD(target).def <= atk) DestroyCard(args->player, target, args->location);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
