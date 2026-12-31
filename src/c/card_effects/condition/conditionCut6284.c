#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionCut6284(struct CardEffectArgs *args) {
    s32 i;
    if (!IsTributingAllowed()) return 0;
    for (i = 0; i < 5; i++) {
        u32 location = DUEL_FIELD->select.field[args->player][i];
        if (location == LOCATION_NONE) continue;
        if (LOCATION_U8_CARD(location).atk <= 1999) continue;
        if ((u16)CardHasAttribute(location, ATTR_DARK)) return 1;
    }
    return 0;
}
