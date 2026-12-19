#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectEndBattlePhase(struct CardEffectArgs *args) {
    s32 v0;
    if (BIT(args->unk_2, 3) == 0) {
        if (args->player != 0) {
            v0 = 32868;
        } else {
            v0 = 100;
        }
        DrawDialogueNumber(v0, 0, 0);
    }
    return 0;
}
