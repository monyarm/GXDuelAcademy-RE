#include "global.h"
#include "structs/TargetSelect.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionMassDriver(struct CardEffectArgs *args) {
    s32 i;
    if ((u16)TestCardFlagAt(args->location, CARD_FLAG_ACTIVATED)) {
        for (i = 0; i < 5; i++) {
            u32 location = TargetSelect.field[args->player][i];
            if (location != LOCATION_NONE &&
                (u16)CanTributeCard(location, TRIBUTE_FOR_EFFECT, args->location))
                return 1;
        }
        return 0;
    }
    return 1;
}
