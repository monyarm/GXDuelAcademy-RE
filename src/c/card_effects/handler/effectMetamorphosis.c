#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectMetamorphosis(struct CardEffectArgs *args, u32 target)
{
    s32 location = args->targets[0];
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (ConditionCanActivate(args, target) && CountEmptyFieldSlots(args->player) &&
                    PLACE_ZONE(LOCATION_CARD(location).zone) == ZONE_FUSION_DECK)
                    return EFFECT_HANDLER_STEP_127;
                break;
            case EFFECT_HANDLER_STEP_127:
                RecordSpecialSummonAskPosition(args->player, location, 1, 0);
                return EFFECT_HANDLER_STEP_120;
        }
    }
    return 0;
}
