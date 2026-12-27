#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectMeteorain(struct CardEffectArgs *args) {
    if (!args->negated) Duelist[args->player].piercing_damage = 1;
    return 0;
}
