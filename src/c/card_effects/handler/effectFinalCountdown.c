#include "global.h"
#include "card_ids.h"

s32 EffectFinalCountdown(u8 *a0) {
    s32 v0;
    if (BIT(a0[2], 3) == 0) {
        if ((1 & *a0) != 0) {
            v0 = 32822;
        } else {
            v0 = 54;
        }
        DrawDialogueNumber(v0, CARD_FINAL_COUNTDOWN, 1);
    }
    return 0;
}
