#include "global.h"
#include "structs/CardEffectArgs.h"
#include "game/summon_from_hand.h"

s32 ConditionContractWithExodia(struct CardEffectArgs *args, u32 target);

DEFINE_EFFECT_SUMMON_FROM_HAND(EffectContractWithExodia, CARD_EXODIA_NECROSS,
                               ConditionContractWithExodia(args, target), SUMMON_PROPER | SUMMON_SPECIAL)
