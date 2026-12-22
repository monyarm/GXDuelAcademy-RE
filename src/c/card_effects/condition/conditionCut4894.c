#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 ConditionCut4894(struct CardEffectArgs *args) {
    if (DUEL_FIELD->select.unk_1E_2 != 1) {
        return 0;
    } else {
        if (CountMonsters(args->player) > 0) {
            return 1;
        } else {
            if (CountMonsters(OPPONENT(args->player)) > 0) {
                return 1;
            } else {
                return 0;
            }
        }
    }
}
