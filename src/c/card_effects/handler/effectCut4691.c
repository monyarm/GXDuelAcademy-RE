#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectCut4691(struct CardEffectArgs *args)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (!CanTargetCut4691(args, args->targets[0])) break;
                FlipFieldCard(args->player, args->targets[0], 1);
            case EFFECT_HANDLER_STEP_127:
                if ((u32)LOCATION_CARD(args->targets[0]).def > 2000) {
                    FlipFieldCard(args->player, args->targets[0], 0);
                } else {
                    QueueShowCardToGraveyard(args->player, args->targets[0]);
                    DestroyCard(args->player, args->targets[0], args->location);
                }
                break;
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
