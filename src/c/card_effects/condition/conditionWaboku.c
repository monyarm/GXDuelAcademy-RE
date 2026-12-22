#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionWaboku(struct CardEffectArgs *args) {
    if (DUEL_FIELD->select.unk_1E_1 == args->player) return 0;
    return 1;
}
