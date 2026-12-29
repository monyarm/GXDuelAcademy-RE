#include "global.h"
#include "structs/CardEffectArgs.h"
#include "game/summon_from_hand.h"

u16 ConditionCanActivate(struct CardEffectArgs *args, u32 target);

DEFINE_EFFECT_SUMMON_FROM_HAND(EffectKaibaman, CARD_BLUE_EYES_WHITE_DRAGON,
                               ConditionCanActivate(args, target), SUMMON_SPECIAL)
