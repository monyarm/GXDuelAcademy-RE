#include "global.h"
#include "structs/CardEffectArgs.h"
#include "card_ids.h"

s32 EffectHinoKaguTsuchi(struct CardEffectArgs *args) {
    s32 action;
    if (args->player == 0) {
        action = 32822;
    } else {
        action = 54;
    }
    QueueActionParams(action, CARD_HINO_KAGU_TSUCHI, 1);
    return 0;
}
