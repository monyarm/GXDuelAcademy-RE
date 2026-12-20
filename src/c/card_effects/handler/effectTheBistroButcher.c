#include "global.h"
#include "structs/CardEffectArgs.h"

s32 EffectTheBistroButcher(struct CardEffectArgs *args) {
    DrawCards(1 - (args->player), 2);
    return 0;
}
