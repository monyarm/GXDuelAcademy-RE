#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectSasukeSamurai3(struct CardEffectArgs *args)
{
    s32 count = 7 - Duelist[OPPONENT(args->player)].hand_count;
    if (count > 0) DrawCards(OPPONENT(args->player), count);
    return EFFECT_HANDLER_STEP_DONE;
}
