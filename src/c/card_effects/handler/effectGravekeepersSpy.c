#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectGravekeepersSpy(struct CardEffectArgs *args, u32 target)
{
    if (!args->negated && EffectContext.handler_step == EFFECT_HANDLER_STEP_START &&
        ConditionGraveyardHasMonster(args, target) && args->target_count == 1) {
        u8 location = args->targets[0];
        if (PLACE_ZONE(LOCATION_CARD(location).zone) == ZONE_DECK) {
            RecordSpecialSummonAskPosition(args->player, location, 1, 0);
            return EFFECT_HANDLER_STEP_120;
        }
    }
    return 0;
}
