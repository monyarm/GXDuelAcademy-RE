#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "tokens.h"

s32 EffectStatueOfTheWicked(struct CardEffectArgs *args, u32 target) {
    if (!args->negated) {
        if (ConditionCanActivate(args, target) != 0) {
            if (CountEmptyFieldSlots(args->player) != 0 &&
                (args->origin == ORIGIN_GRAVEYARD && args->event == CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD))
                SummonTokenAskPosition(args->player, args->player, TOKEN_WICKED);
        }
    }
    return 0;
}
