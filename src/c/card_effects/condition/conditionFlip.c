#include "global.h"

// name: low confidence, shared by Des Lacooda; Golem Sentry; Guardian Sphinx; Guardian Statue; Medusa Worm; Stealth Bird

s32 ConditionFlip(s32 *a0, u32 a1) {
    s32 v0;
    if ((*a0 & 252 << 11) != 224 << 8) {
        v0 = (u16)ConditionTurnFaceDown(a0, a1, a0, a1);
    } else {
        v0 = 1;
    }
    return v0;
}
