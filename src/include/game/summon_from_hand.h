#ifndef GAME_SUMMON_FROM_HAND_H
#define GAME_SUMMON_FROM_HAND_H

#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void RecordSpecialSummonAskPosition(u32 player, u32 location, u32 face_up, enum SummonFlags flags);

/* an effect that Special Summons the first copy of one card from the player's hand if `can_summon`, an expression on
   `args` and `target`. The first `return` is not needed, but the code differs without it */
#define DEFINE_EFFECT_SUMMON_FROM_HAND(name, card, can_summon, flags)                                    \
    s32 name(struct CardEffectArgs *args, u32 target) {                                                  \
        s32 i;                                                                                           \
        u8 location;                                                                                     \
                                                                                                         \
        if (!args->negated && EffectContext.handler_step == EFFECT_HANDLER_STEP_START && (can_summon)) { \
            SWITCH_LOCATIONS_IN_PILE(i, location, args->player, hand) {                                  \
                case card:                                                                               \
                    RecordSpecialSummonAskPosition(args->player, location, 1, flags);                    \
                    return EFFECT_HANDLER_STEP_10;                                                       \
            }                                                                                            \
            return EFFECT_HANDLER_STEP_DONE;                                                             \
        }                                                                                                \
        return EFFECT_HANDLER_STEP_DONE;                                                                 \
    }

#endif
