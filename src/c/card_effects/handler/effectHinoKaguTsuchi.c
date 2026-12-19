#include "global.h"
#include "structs/CardEffectArgs.h"
#include "card_ids.h"

s32 EffectHinoKaguTsuchi(struct CardEffectArgs *args) {
    s32 v0;
    if (args->player == 0) {
        v0 = 32822;
    } else {
        v0 = 54;
    }
    DrawDialogueNumber(v0, CARD_HINO_KAGU_TSUCHI, 1);
    return 0;
}
