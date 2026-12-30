#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void EquipCard(u32 player, u32 location, u32 target);
void RecordSpecialSummon(u32 player, u32 location, u32 defense, u32 face_up, u32 flags);
void RecordSpecialSummonAskPosition(u32 player, u32 location, u32 face_up, enum SummonFlags flags);

/* summons a monster from a Graveyard and ties this card to it */
enum EffectHandlerStep EffectReviveBound(struct CardEffectArgs *args, u32 unused)
{
    u32 target;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (!ConditionCanActivate(args, unused)) return EFFECT_HANDLER_STEP_10;
            if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) != ZONE_SPELL_TRAP)
                return EFFECT_HANDLER_STEP_DONE;
            if (args->target_count != 1) return EFFECT_HANDLER_STEP_10;
            if (CountEmptyFieldSlots(args->player) <= 0) return EFFECT_HANDLER_STEP_10;
            target = args->targets[0];
            if (LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_GRAVEYARD) return EFFECT_HANDLER_STEP_10;
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_PREMATURE_BURIAL:
                case CARD_CALL_OF_THE_HAUNTED:
                case CARD_AUTONOMOUS_ACTION_UNIT:
                    RecordSpecialSummon(args->player, target, 0, 1, SUMMON_FROM_GRAVEYARD);
                    return EFFECT_HANDLER_STEP_127;
                case CARD_SOUL_RESURRECTION:
                    RecordSpecialSummon(args->player, target, 1, 1, SUMMON_FROM_GRAVEYARD);
                    return EFFECT_HANDLER_STEP_127;
                case CARD_MIRACLE_RESTORING:
                case CARD_CATHEDRAL_OF_NOBLES:
                case CARD_FULFILLMENT_OF_THE_CONTRACT:
                case CARD_RE_FUSION:
                case CARD_BATTERY_CHARGER:
                case CARD_SPIRITUAL_EARTH_ART_KUROGANE:
                    RecordSpecialSummonAskPosition(args->player, target, 1, SUMMON_FROM_GRAVEYARD);
                    return EFFECT_HANDLER_STEP_127;
            }
            return EFFECT_HANDLER_STEP_10;
        case EFFECT_HANDLER_STEP_10: /* no monster was summoned: an Equip Spell has nothing to stay for */
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_PREMATURE_BURIAL:
                case CARD_AUTONOMOUS_ACTION_UNIT:
                case CARD_FULFILLMENT_OF_THE_CONTRACT:
                case CARD_RE_FUSION:
                    DestroyCard(args->player, args->location, args->location);
            }
            break;
        default:
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_PREMATURE_BURIAL:
                case CARD_AUTONOMOUS_ACTION_UNIT:
                case CARD_FULFILLMENT_OF_THE_CONTRACT:
                case CARD_RE_FUSION:
                    EquipCard(args->player, args->location, args->targets[0]);
                    break;
                case CARD_CALL_OF_THE_HAUNTED:
                case CARD_SOUL_RESURRECTION:
                    QueueActionParams3(PLAYER_ACTION(args->player, ACTION_LINK_CARD), args->location,
                                       args->targets[0], CARD_LINK_WHILE_ON_FIELD);
            }
            break;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
