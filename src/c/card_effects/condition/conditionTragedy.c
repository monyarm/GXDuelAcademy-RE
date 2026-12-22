#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionTragedy(struct CardEffectArgs *args) {
    if (CARD_EFFECT_ARGS_EVENT_IS(args, CARD_EFFECT_EVENT_POSITION_CHANGED) &&
        LOCATION_PLAYER(LOCATION_CARD(args->unk_4).zone) != args->player &&
        LOCATION_CARD(args->unk_4).defense_position && LOCATION_CARD(args->unk_4).face_up)
        return 1;
    return 0;
}
