#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionSendToGraveyard(struct CardEffectArgs *args, u32 target);
s32 ConditionCanActivate(struct CardEffectArgs *args, u32 target);

s32 ConditionTrickysMagic4(struct CardEffectArgs *args, u32 target) {
    s32 zone;

    if (!ConditionSendToGraveyard(args, target)) return 0;
    if (!ConditionCanActivate(args, target)) return 0;
    for (zone = 0; zone <= 4; zone++)
        if (DUEL_FIELD->select.field[OPPONENT(args->player)][zone] != 255) return 1;
    return 0;
}
