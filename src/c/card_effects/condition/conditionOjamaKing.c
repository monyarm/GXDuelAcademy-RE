#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionOjamaKing(struct CardEffectArgs *args) {
    s32 i;
    for (i = 0; i < 5; i++) {
        if (DUEL_FIELD->select.field[OPPONENT(args->player)][i] == LOCATION_NONE &&
            !HAS_BIT(Duelist[OPPONENT(args->player)].blocked_monster_zones, i))
            return 1;
    }
    return 0;
}
