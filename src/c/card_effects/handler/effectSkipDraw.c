#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectSkipDraw(struct CardEffectArgs *args) {
    s32 v0;
    if (BIT(args->unk_2, 3) == 0) {
        if (args->player == 0) {
            v0 = 32813;
        } else {
            v0 = 45;
        }
        DrawDialogueNumber(v0, 1, 1);
    }
    return 0;
}
