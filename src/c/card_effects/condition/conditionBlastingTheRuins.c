#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionBlastingTheRuins(struct CardEffectArgs *args) {
    if (Duelist[args->player].graveyard_count <= 29U) {
        return 0;
    } else {
        return 1;
    }
}
