#include "global.h"

s32 ConditionJowgenTheSpiritualist(u32 args, u32 target) {
    if (ConditionSendToGraveyard(args, target) != 0) {
        if (ConditionHandNotEmpty(args, target) != 0) return 1;
    }
    return 0;
}
