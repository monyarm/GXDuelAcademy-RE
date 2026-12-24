#include "global.h"
#include "structs/ChainBanner.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"

/* 1 once it is gone */
s32 FadeOutChainBanner(void) {
    s32 done;

    if (ChainBanner.level != 0) {
        ChainBanner.level = ChainBanner.level - (1 << SAVE_ANIMATION_SPEED);
        DuelState.chain_line_height = ChainBanner.level;
        done = 0;
    } else {
        DuelFieldState.flags &= ~FIELD_COVERED;
        done = 1;
    }
    return done;
}
