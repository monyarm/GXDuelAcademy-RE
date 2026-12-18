#include "global.h"

// name: low confidence, shared by Golem Sentry; Guardian Statue; Medusa Worm; Swarm of Scarabs

s32 CanTargetOpponentFlip(s32 *a0, u16 a1) {
    s32 v0;
    if ((*a0 & 252 << 11) != 224 << 8) {
        v0 = 1;
    } else {
        v0 = (u16)CanTargetOpponentMonster(a0, a1);
    }
    return v0;
}
