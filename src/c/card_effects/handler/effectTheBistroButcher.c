#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectTheBistroButcher(struct CardEffectArgs *args) {
    DrawCards(OPPONENT(args->player), 2);
    return 0;
}
