#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectGearGolemTheMovingFortress(struct CardEffectArgs *args) {
    s32 v0;
    if (args->player != 0) {
        v0 = 32827;
    } else {
        v0 = 59;
    }
    DrawDialogueNumber(v0, args->location, 14);
    return 0;
}
