#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionMakiu(void) {
    if (DUEL_FIELD->select.unk_1E_2 == 2) return 1;
    return 0;
}
