#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectNonAggressionArea(struct CardEffectArgs *args) {
    s32 v0;
    if (BIT(args->unk_2, 3) == 0) {
        if (args->player == 0) {
            v0 = 32820;
        } else {
            v0 = 52;
        }
        DrawDialogueNumber(v0, 5, 0);
    }
    return 0;
}
