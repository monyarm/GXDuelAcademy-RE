#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionAHeroEmerges(struct CardEffectArgs *args, s32 target) {
    if (Duelist[args->player].hand_count != 0 && ConditionCanActivate(args, target) &&
        HasEmptyFieldSlots(args->player) &&
        LOCATION_PLAYER(LOCATION_CARD(args->event_value).zone) != args->player &&
        args->event == CARD_EFFECT_EVENT_ATTACK_DECLARED)
        return 1;
    return 0;
}
