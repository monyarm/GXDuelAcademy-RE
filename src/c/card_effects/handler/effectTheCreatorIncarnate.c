#include "global.h"
#include "structs/CardEffectArgs.h"
#include "game/summon_from_hand.h"

s32 ConditionCanActivate(struct CardEffectArgs *args, u32 target);

DEFINE_EFFECT_SUMMON_FROM_HAND(EffectTheCreatorIncarnate, CARD_THE_CREATOR,
                               ConditionCanActivate(args, target), SUMMON_SPECIAL)
