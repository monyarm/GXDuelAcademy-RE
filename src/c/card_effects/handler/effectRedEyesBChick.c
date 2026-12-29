#include "global.h"
#include "structs/CardEffectArgs.h"
#include "game/summon_from_hand.h"

s32 ConditionCanActivate(struct CardEffectArgs *args, u32 target);
s32 CountEmptyFieldSlots(u32 player);

DEFINE_EFFECT_SUMMON_FROM_HAND(EffectRedEyesBChick, CARD_RED_EYES_B_DRAGON,
                               ConditionCanActivate(args, target) && CountEmptyFieldSlots(args->player) > 0,
                               SUMMON_SPECIAL)
