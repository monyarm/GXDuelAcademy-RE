#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionSpiritualWaterArtAoi(struct CardEffectArgs *args) {
    s32 i;
    if (!Duelist[OPPONENT(args->player)].hand_count) return 0;
    for (i = 0; i < 5; i++) {
        u32 location = DUEL_FIELD->select.field[args->player][i];
        if (location != LOCATION_NONE && (u16)CardHasAttribute(location, ATTR_WATER) &&
            (u16)CanTributeCard(location, TRIBUTE_FOR_EFFECT, args->location))
            return 1;
    }
    return 0;
}
