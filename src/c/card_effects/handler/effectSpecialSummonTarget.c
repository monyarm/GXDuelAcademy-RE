#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 CountCardInZones(enum CardId card, u32 exclude, u16 players, enum ZoneMask zones,
                     enum CardStateMask states, s32 first_only);
void QueueUseOncePerTurnEffect(u32 location);
void RecordSpecialSummonAskPosition(u32 player, u32 location, u32 face_up, enum SummonFlags flags);

/* summons the chosen monster, from where the card's text says it lies */
enum EffectHandlerStep EffectSpecialSummonTarget(struct CardEffectArgs *args, u32 unused)
{
    u16 target = args->targets[0];

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (!ConditionCanActivate(args, unused)) return EFFECT_HANDLER_STEP_DONE;
            if (!CountEmptyFieldSlots(args->player)) return EFFECT_HANDLER_STEP_DONE;
            if (args->target_count != 1) return EFFECT_HANDLER_STEP_DONE;
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_MONSTER_REBORN:
                    if (LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_GRAVEYARD)
                        return EFFECT_HANDLER_STEP_DONE;
                    if (CountCardInZones(CARD_CALL_OF_THE_DARK, LOCATION_NONE, PLAYER_MASK_BOTH,
                                         ZONE_MASK_SPELL_TRAP | ZONE_MASK_FIELD,
                                         STATE_FACE_UP | STATE_ATTACK | STATE_IN_EFFECT, 1))
                        return EFFECT_HANDLER_STEP_DONE;
                    RecordSpecialSummonAskPosition(args->player, target, 1,
                                                   SUMMON_FROM_GRAVEYARD | SUMMON_BY_MONSTER_REBORN);
                    return EFFECT_HANDLER_STEP_10;
                case CARD_CHIMERA_THE_FLYING_MYTHICAL_BEAST:
                case CARD_SPIRIT_CALLER:
                    if (LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_GRAVEYARD)
                        return EFFECT_HANDLER_STEP_DONE;
                    RecordSpecialSummonAskPosition(args->player, target, 1, SUMMON_FROM_GRAVEYARD);
                    return EFFECT_HANDLER_STEP_10;
                case CARD_DARK_FLARE_KNIGHT:
                case CARD_KNIGHTS_TITLE:
                case CARD_SAGES_STONE:
                case CARD_PETEN_THE_DARK_CLOWN:
                case CARD_DEDICATION_THROUGH_LIGHT_AND_DARKNESS:
                case CARD_HERO_SIGNAL:
                case CARD_RELEASE_RESTRAINT:
                    RecordSpecialSummonAskPosition(args->player, target, 1, 0);
                    if (LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_DECK)
                        return EFFECT_HANDLER_STEP_126;
                    return EFFECT_HANDLER_STEP_10;
                case CARD_D_D_M_DIFFERENT_DIMENSION_MASTER:
                    QueueUseOncePerTurnEffect(args->location);
                    RecordSpecialSummonAskPosition(args->player, target, 1, 0);
                    if (LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_DECK)
                        return EFFECT_HANDLER_STEP_126;
                    return EFFECT_HANDLER_STEP_10;
                case CARD_DIMENSION_DISTORTION:
                    if (LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_REMOVED)
                        return EFFECT_HANDLER_STEP_DONE;
                    RecordSpecialSummonAskPosition(args->player, target, 1, 0);
                    return EFFECT_HANDLER_STEP_10;
                case CARD_HIDDEN_SOLDIER:
                case CARD_ULTRA_EVOLUTION_PILL:
                    if (LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_HAND)
                        return EFFECT_HANDLER_STEP_DONE;
                    RecordSpecialSummonAskPosition(args->player, target, 1, 0);
                    return EFFECT_HANDLER_STEP_10;
            }
            return EFFECT_HANDLER_STEP_10;
        case EFFECT_HANDLER_STEP_126:
            QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            break;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
