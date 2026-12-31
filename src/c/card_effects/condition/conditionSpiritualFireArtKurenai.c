#include "global.h"
#include "structs/TargetSelect.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionSpiritualFireArtKurenai(struct CardEffectArgs *args) {
    s32 i;
    for (i = 0; i < 5; i++) {
        u32 location = TargetSelect.field[args->player][i];
        if (location != LOCATION_NONE && (u16)CardHasAttribute(location, ATTR_FIRE) &&
            (u16)CanTributeCard(location, TRIBUTE_FOR_EFFECT, args->location))
            return 1;
    }
    return 0;
}
