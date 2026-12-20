#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectRecklessGreed(struct CardEffectArgs *args) {
    s32 v0;
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0) {
        DrawCards(args->player, 2);
        if (args->player != 0) {
            v0 = 32813;
        } else {
            v0 = 45;
        }
        DrawDialogueNumber(v0, 1, 2);
    }
    return 0;
}
