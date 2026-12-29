#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectJustDesserts(struct CardEffectArgs *args)
{
    s32 count;
    count = CountMonsters(OPPONENT(args->player));
    if (!args->negated && count > 0) {
        InflictDamage(OPPONENT(args->player), count * 500);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
