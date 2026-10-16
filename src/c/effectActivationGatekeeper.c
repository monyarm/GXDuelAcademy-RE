#include "global.h"

s32 EffectActivationGatekeeper(u8 *a0) {
    return (u16)CheckPlayerCanActivateEffects((u32)(*a0 << 31) >> 31);
}
