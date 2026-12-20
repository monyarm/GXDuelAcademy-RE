#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectUpstartGoblin(struct CardEffectArgs *args) {
    if (BIT(args->unk_2, 3) == 0) {
        DrawCards(args->player, 1);
        GainLifePoints(1 - (args->player), 250 << 2);
    }
    return 0;
}
