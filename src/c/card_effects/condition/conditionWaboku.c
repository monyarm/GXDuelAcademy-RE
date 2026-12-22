#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionWaboku(struct CardEffectArgs *args) {
    if (DUEL_FIELD->select.turn_player == args->player) return 0;
    return 1;
}
