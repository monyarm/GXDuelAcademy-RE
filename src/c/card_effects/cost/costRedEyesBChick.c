#include "global.h"
#include "structs/CardEffectArgs.h"
s32 CostRedEyesBChick(struct CardEffectArgs *args) {
    MoveCardToGraveyard(CARD_EFFECT_ARGS_PLAYER_SHIFT(args), args->location, args->location);
    return 1;
}
