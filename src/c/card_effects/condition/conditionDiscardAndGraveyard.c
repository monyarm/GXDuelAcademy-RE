#include "global.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by A Feather of the Phoenix; Monster Reincarnation

s32 ConditionDiscardAndGraveyard(struct CardEffectArgs *args, u32 a1) {
    s32 v0;
    if (ConditionHandNotEmpty(args, a1) == 0) {
        v0 = 0;
    } else {
        v0 = (u16)ConditionDeckHasMatch(args, a1);
    }
    return v0;
}
