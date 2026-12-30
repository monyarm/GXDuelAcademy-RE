#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

/* name: low confidence, nothing uses it: it lies behind Limiter Removal (5129) and before cut card 5133's effect */
s32 EffectCut5132(struct CardEffectArgs *args) {
    if (!args->negated && args->target_count == 1) GetMonsterCardNumber(args->targets[0], 0);
    return 0;
}
