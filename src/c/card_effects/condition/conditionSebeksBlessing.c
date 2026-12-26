#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionSebeksBlessing(struct CardEffectArgs *args) {
    if (args->event == CARD_EFFECT_EVENT_BATTLE_DAMAGE &&
        LOCATION_PLAYER(LOCATION_CARD((u8)args->event_value_2).zone) != OPPONENT(args->player) &&
        HIGH_BYTE(args->event_value_2) == LOCATION_NONE)
        return 1;
    return 0;
}
