#include "global.h"
#include "structs/EffectContext.h"

u16 RunResponseStep(u16 a0);

s32 RunResponse(u16 a0) {
    if (EffectContext.respond_step) {
        if (!RunResponseStep(a0)) return 1;
        EffectContext.respond_step = 0;
    }
    return 0;
}
