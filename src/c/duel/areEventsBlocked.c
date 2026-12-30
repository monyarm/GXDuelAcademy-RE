#include "global.h"
#include "structs/EffectContext.h"

s32 AreEventsBlocked(u16 condition) {
    if ((EffectContext.unused_7CC_0 && EffectContext.chain.initial_length > 1) ||
        (condition && EffectContext.unused_2D4[1].unused_14))
        return 1;
    return 0;
}
