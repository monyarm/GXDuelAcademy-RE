#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 GetOriginalAtk(u32 location);

enum EffectHandlerStep EffectShinatoKingOfAHigherPlane(struct CardEffectArgs *args)
{
    if (!args->negated)
        if (args->origin == ORIGIN_MONSTER)
            if (args->event_value_2 != 255) {
                s32 damage = GetOriginalAtk(args->event_value_2);

                InflictDamage(OPPONENT(args->player), damage);
            }
    return EFFECT_HANDLER_STEP_DONE;
}
