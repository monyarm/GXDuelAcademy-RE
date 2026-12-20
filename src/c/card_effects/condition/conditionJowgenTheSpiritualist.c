#include "global.h"

s32 ConditionJowgenTheSpiritualist(u32 a0, u32 a1) {
    if (ConditionSendToGraveyard(a0, a1) != 0) {
        if (ConditionHandNotEmpty(a0, a1) != 0) return 1;
    }
    return 0;
}
