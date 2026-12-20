#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectThreateningRoar(struct CardEffectArgs *args) {
    s32 v0;
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0) {
        if (args->player == 0) {
            v0 = 32822;
        } else {
            v0 = 54;
        }
        DrawDialogueNumber(v0, 6278, 1);
    }
    return 0;
}
