#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectDonZaloog(struct CardEffectArgs *args)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                switch ((u8)args->targets[0]) {
                    case 0:
                        RequestRandomDiscard(OPPONENT(args->player), 1, 1);
                        return EFFECT_HANDLER_STEP_10;
                    case 1:
                        MillCards(OPPONENT(args->player), 2, 1);
                        return EFFECT_HANDLER_STEP_10;
                    case 2:
                        break;
                }
        }
    }
    return 0;
}
