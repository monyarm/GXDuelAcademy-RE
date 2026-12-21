#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionApprenticeMagician(struct CardEffectArgs *args) {
    if ((u32)(*(u32 *)args << 13) >> 26 == CARD_EFFECT_EVENT_DESTROYED_IN_BATTLE) {
        if ((s32)CountEmptyFieldSlots((u32)(((u8 *)args)[0] << 31) >> 31) <= 0) return 0;
    }
    return 1;
}
