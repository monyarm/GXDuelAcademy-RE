#include "global.h"
#include "structs/ChainBanner.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"

/* fades the chain banner in; 1 once it is shown */
s32 FadeInChainBanner(void) {
    if (ChainBanner.level > 15) return 1;
    ChainBanner.level += 1 << SAVE_ANIMATION_SPEED;
    DuelState.unk_428_6 = ChainBanner.level;
    return 0;
}
