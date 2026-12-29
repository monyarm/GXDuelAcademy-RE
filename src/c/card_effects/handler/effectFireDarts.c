#include "global.h"
#include "game/duel.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectFireDarts(struct CardEffectArgs *args)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                args->target_count = 0;
                EffectContext.handler_step--;
            case EFFECT_HANDLER_STEP_127:
                args->targets[args->target_count] = Random() % 6 + 1;
                QueueActionParam(PLAYER_ACTION(args->player, ACTION_ROLL_DIE),
                                 args->targets[args->target_count]);
                args->target_count++;
                if (args->target_count <= 2u) return EFFECT_HANDLER_STEP_127;
                return EFFECT_HANDLER_STEP_126;
            case EFFECT_HANDLER_STEP_126:
                InflictDamage(OPPONENT(args->player),
                              (args->targets[0] + args->targets[1] + args->targets[2]) * 100);
                break;
        }
    }
    return 0;
}
