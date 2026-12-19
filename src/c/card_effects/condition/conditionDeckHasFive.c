#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

// name: low confidence, shared by Big Eye; Fruits of Kozaky's Studies

s32 ConditionDeckHasFive(struct CardEffectArgs *args) {
    if (Duelist[args->player].deck_count == 0) {
        return 0;
    } else {
        return 1;
    }
}
