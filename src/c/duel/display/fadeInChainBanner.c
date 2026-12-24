#include "global.h"
#include "structs/ChainBanner.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"

/* 1 once it is shown */
s32 FadeInChainBanner(void) {
    if (ChainBanner.level > 15) return 1;
    ChainBanner.level += 1 << SAVE_ANIMATION_SPEED;
    DuelState.chain_line_height = ChainBanner.level;
    return 0;
}
