#include "global.h"
#include "structs/CardEffectArgs.h"
s32 CostRedEyesBChick(struct CardEffectArgs *args) {
    MoveCardToGraveyard(args->player, args->location, args->location);
    return 1;
}
