#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

u16 CanTributeCard(u32 location, enum TributeFor tribute_for, u32 source);
s32 ConditionValkyrionTheMagnaWarrior(struct CardEffectArgs *args, u32 target) {
    if ((s32)CountEmptyFieldSlots(args->player) > 1) {
        if (CanTributeCard(args->location, TRIBUTE_FOR_EFFECT, args->location))
            return (u16)GraveyardHasMagnetWarriors(args, target);
    }
    return 0;
}
