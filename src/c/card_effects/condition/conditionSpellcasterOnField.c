#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionSpellcasterOnField(struct CardEffectArgs *args) {
    if (Duelist[args->player].hand_count == 0) return 1;
    return 0;
}
