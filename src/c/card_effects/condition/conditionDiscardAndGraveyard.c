#include "global.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by A Feather of the Phoenix; Monster Reincarnation

s32 ConditionDiscardAndGraveyard(struct CardEffectArgs *args, u32 a1) {
    s32 result;
    if (ConditionHandNotEmpty(args, a1) == 0) {
        result = 0;
    } else {
        result = (u16)ConditionDeckHasMatch(args, a1);
    }
    return result;
}
