#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionAHeroEmerges(struct CardEffectArgs *args, s32 a1) {
    if (Duelist[args->player].hand_count != 0 && ConditionCanActivate(args, a1) &&
        HasEmptyFieldSlots(args->player) &&
        LOCATION_PLAYER(LOCATION_CARD(args->unk_4).zone) != args->player &&
        CARD_EFFECT_ARGS_EVENT_IS(args, CARD_EFFECT_EVENT_ATTACK_DECLARED))
        return 1;
    return 0;
}
