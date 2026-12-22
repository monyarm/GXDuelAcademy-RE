#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 ConditionWingedKuribohLV10(struct CardEffectArgs *args) {

    if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_MONSTER &&
        args->player != DUEL_FIELD->select.unk_1E_1 && DUEL_FIELD->select.unk_1E_2 == 3) {
        return 1;
    } else {
        return 0;
    }
}
