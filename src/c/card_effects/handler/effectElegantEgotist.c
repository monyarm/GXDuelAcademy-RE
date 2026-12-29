#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectElegantEgotist(struct CardEffectArgs *args)
{
    if (!args->negated && EffectContext.handler_step == EFFECT_HANDLER_STEP_START &&
        ConditionElegantEgotist(args, 0)) {
        if (args->target_count == 1 && CountEmptyFieldSlots(args->player) > 0) {
            u16 target = args->targets[0];
            s32 flags = 4;
            if (LOCATION_PLAYER(LOCATION_CARD(target).zone) != args->player) return 0;
            switch (LOCATION_SLOT(LOCATION_CARD(target).zone)) {
                case ZONE_DECK:
                case ZONE_HAND:
                    break;
                default:
                    return 0;
            }
            if (card_number_to_id[LOCATION_CARD(target).card] == CARD_HARPIE_LADY_SISTERS) flags |= 1;
            RecordSpecialSummonAskPosition(args->player, target, 1, flags);
        }
        return EFFECT_HANDLER_STEP_127;
    }
    return 0;
}
