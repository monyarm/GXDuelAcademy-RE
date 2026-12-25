#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionThrowstoneUnit(struct CardEffectArgs *args) {
    s32 i;
    for (i = 0; i < 5; i++) {
        u32 location = DUEL_FIELD->select.field[args->player][i];
        if (location != LOCATION_NONE && LOCATION_U8_CARD(location).race == TYPE_WARRIOR &&
            (u16)CanTributeCard(location, TRIBUTE_FOR_EFFECT, args->location))
            return 1;
    }
    return 0;
}
