#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectDiceJar(struct CardEffectArgs *args)
{
    s32 own, opposing;
    if (!args->negated) {
        do {
            own = Random() % 6 + 1;
            opposing = Random() % 6 + 1;
            QueueActionParams(PLAYER_ACTION(args->player, ACTION_ROLL_DIE), (u16)own, 0);
            QueueActionParams(PLAYER_ACTION(!args->player, ACTION_ROLL_DIE), (u16)opposing, 0);
            if (own < opposing) {
                if (opposing == 6) InflictDamage(args->player, 6000);
                else InflictDamage(args->player, opposing * 500);
            }
            if (own > opposing) {
                if (own == 6) InflictDamage(OPPONENT(args->player), 6000);
                else InflictDamage(OPPONENT(args->player), own * 500);
            }
        } while (own == opposing);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
