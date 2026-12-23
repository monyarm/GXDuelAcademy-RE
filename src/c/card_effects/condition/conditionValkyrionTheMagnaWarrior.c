#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionValkyrionTheMagnaWarrior(struct CardEffectArgs *args, u32 a1) {
    if ((s32)CountEmptyFieldSlots(CARD_EFFECT_ARGS_PLAYER_SHIFT(args)) > 1) {
        if (CanTributeCard(args->location, 3, args->location) << 16 != 0)
            return (u16)GraveyardHasMagnetWarriors(args, a1);
    }
    return 0;
}
