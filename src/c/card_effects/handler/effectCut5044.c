#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

EffectHandlerStep16 EffectSlateWarrior(struct CardEffectArgs *args, u32 target);
EffectHandlerStep16 EffectCut5044(struct CardEffectArgs *args, u32 target) {
    switch (args->origin) {
        case ORIGIN_MONSTER:
            if (!args->negated) {
                switch (EffectContext.handler_step) {
                    case EFFECT_HANDLER_STEP_START:
                        if (Duelist[args->player].hand_count) RequestDiscard(args->player, 1, 0, 0);
                        return EFFECT_HANDLER_STEP_127;
                    case EFFECT_HANDLER_STEP_127:
                        if (Duelist[OPPONENT(args->player)].hand_count)
                            RequestDiscard(OPPONENT(args->player), 1, 0, 1);
                        return EFFECT_HANDLER_STEP_126;
                }
            }
            return EFFECT_HANDLER_STEP_DONE;
        case ORIGIN_GRAVEYARD:
            return EffectSlateWarrior(args, target);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
