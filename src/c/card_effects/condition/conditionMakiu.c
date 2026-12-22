#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionMakiu(void) {
    if (DUEL_FIELD->select.phase == PHASE_MAIN_1) return 1;
    return 0;
}
