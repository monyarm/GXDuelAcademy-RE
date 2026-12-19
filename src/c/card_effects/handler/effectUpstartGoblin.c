#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectUpstartGoblin(struct CardEffectArgs *args) {
    if (BIT(args->unk_2, 3) == 0) {
        F_0801B28C(args->player, 1);
        F_0801AD6C(1 - (args->player), 250 << 2);
    }
    return 0;
}
