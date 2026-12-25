#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by Amazon Archer; Hysteric Fairy

s32 ConditionTwoTributes(struct CardEffectArgs *args) {
    if ((s32)CountOtherTributableMonsters(args->player, LOCATION_NONE, TRIBUTE_FOR_EFFECT, args->location) >
        1)
        return 1;
    else return 0;
}
