#include "global.h"
#include "card_ids.h"

s32 EffectHinoKaguTsuchi(u8 *a0) {
    s32 v0;
    if ((1 & *a0) == 0) {
        v0 = 32822;
    } else {
        v0 = 54;
    }
    DrawDialogueNumber(v0, CARD_HINO_KAGU_TSUCHI, 1);
    return 0;
}
