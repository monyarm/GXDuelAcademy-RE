#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionSebeksBlessing(struct CardEffectArgs *args) {
    if (CARD_EFFECT_ARGS_EVENT_IS(args, CARD_EFFECT_EVENT_BATTLE_DAMAGE) &&
        LOCATION_PLAYER(LOCATION_CARD((u8)args->unk_6).zone) != OPPONENT(args->player) &&
        args->unk_6 >> 8 == LOCATION_NONE)
        return 1;
    return 0;
}
