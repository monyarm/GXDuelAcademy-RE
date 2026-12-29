#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectDarkFactoryOfMassProduction(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated) {
        CleanupCardActions();
        for (i = 0; i <= 1; i++) {
            if (CanTargetDarkFactoryOfMassProduction(args, args->targets[i]))
                SendCardToGraveyard(args->targets[i], CARD_DESTINATION_HAND, args->location);
        }
        ProcessCardActions();
    }
    return EFFECT_HANDLER_STEP_DONE;
}
