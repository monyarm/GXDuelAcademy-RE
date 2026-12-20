#include "global.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by Amazon Archer; Hysteric Fairy

s32 ConditionTwoTributes(struct CardEffectArgs *args) {
    if ((s32)F_08010FA4(args->player, 255, 3, args->location) > 1) {
        return 1;
    } else {
        return 0;
    }
}
