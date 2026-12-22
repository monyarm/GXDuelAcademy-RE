#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionApprenticeMagician(struct CardEffectArgs *args) {
    switch (args->event) {
        case CARD_EFFECT_EVENT_DESTROYED_IN_BATTLE:
            if ((s32)CountEmptyFieldSlots(args->player) <= 0) return 0;
    }
    return 1;
}
