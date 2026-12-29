#include "global.h"
#include "structs/CardEffectArgs.h"

s32 SelectTargetEquip(struct CardEffectArgs *args, s32 target);

s32 F_08054610(struct CardEffectArgs *args, s32 target) {
    if (args->origin == ORIGIN_UNK_5 && args->event == STANDBY_PHASE) return 1;
    return (u16)SelectTargetEquip(args, target);
}
