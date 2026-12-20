#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectSkipBattlePhase(struct CardEffectArgs *args) {
    s32 v0;
    if (args->player == 0) {
        v0 = 32815;
    } else {
        v0 = 47;
    }
    QueueActionParam(v0, 1);
    return 0;
}
