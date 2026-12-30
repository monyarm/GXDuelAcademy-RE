#include "global.h"
#include "structs/EffectContext.h"

u16 RunResponseStep(u16 chain_building);

s32 RunResponse(u16 chain_building) {
    if (EffectContext.respond_step) {
        if (!RunResponseStep(chain_building)) return 1;
        EffectContext.respond_step = RESPONSE_NONE;
    }
    return 0;
}
