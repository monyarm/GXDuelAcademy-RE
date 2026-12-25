#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 ConditionValkyrionTheMagnaWarrior(struct CardEffectArgs *args, u32 a1) {
    if ((s32)CountEmptyFieldSlots(args->player) > 1) {
        if (CanTributeCard(args->location, TRIBUTE_FOR_EFFECT, args->location) << 16 != 0)
            return (u16)GraveyardHasMagnetWarriors(args, a1);
    }
    return 0;
}
