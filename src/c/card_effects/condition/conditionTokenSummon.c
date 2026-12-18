#include "global.h"

// name: low confidence, shared by Multiply; Ninjitsu Art of Transformation

s32 ConditionTokenSummon(u8 *a0) {
    return (u16)CheckPlayerCanActivateEffects((u32)(*a0 << 31) >> 31);
}
