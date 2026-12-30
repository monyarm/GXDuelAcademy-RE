#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

u16 HasZoneForSpellTrap(u32 player, u32 card);
s32 CanPayLifePoints(u32 player, u32 location, u32 amount);
s32 FindEmptySpellTrapZone(u32 player);
void ActionMoveCard(u32 location, u32 place);
void PayForChainEnergy(u32 player);
void AskYesOrNoQuestion(const char *question);

#define CHOSEN_LOCATION DuelState.chosen[0].location

enum EffectHandlerStep EffectDustTornado(struct CardEffectArgs *args)
{
    s32 i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (args->target_count == 1 && CallCanTarget(args, args->targets[0])) {
                DestroyCard(args->player, args->targets[0], args->location);
                return EFFECT_HANDLER_STEP_127;
            }
            break;
        case EFFECT_HANDLER_STEP_127: /* is there a card in the hand that can be Set? */
            for (i = 0; i < Duelist[args->player].hand_count; i++) {
                u32 location = Duelist[args->player].hand[i];

                switch (LOCATION_CARD(location).race) {
                    case TYPE_SPELL:
                    case TYPE_TRAP:
                        switch (card_number_to_id[LOCATION_CARD(location).card]) {
                            case CARD_SPIRIT_MESSAGE_I:
                            case CARD_SPIRIT_MESSAGE_N:
                            case CARD_SPIRIT_MESSAGE_A:
                            case CARD_SPIRIT_MESSAGE_L:
                            case CARD_THE_THIRD_SARCOPHAGUS:
                            case CARD_THE_SECOND_SARCOPHAGUS:
                                break;
                            default:
                                if (HasZoneForSpellTrap(args->player, LOCATION_CARD(location).card) &&
                                    CanPayLifePoints(args->player, location, 0)) {
                                    AskYesOrNoQuestion(str_will_you_set_a_spell_or_trap_card_from_y);
                                    return EFFECT_HANDLER_STEP_126;
                                }
                        }
                }
            }
            break;
        case EFFECT_HANDLER_STEP_126:
            if (PromptState.answer) {
                AskQuestion(str_select_card_in_the_list_to_set_on_the_fi);
                return EFFECT_HANDLER_STEP_125;
            }
            break;
        case EFFECT_HANDLER_STEP_125:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            return EFFECT_HANDLER_STEP_124;
        case EFFECT_HANDLER_STEP_124:
            if (CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(CHOSEN_LOCATION).card]) == SUBTYPE_FIELD) {
                if (DUEL_FIELD->select.field[args->player][ZONE_FIELD] != LOCATION_NONE)
                    DestroyCard(args->player, DUEL_FIELD->select.field[args->player][ZONE_FIELD],
                                args->location);
                PayForChainEnergy(args->player);
                ActionMoveCard(CHOSEN_LOCATION, CARD_PLACE(args->player, ZONE_FIELD, 0, 0, 0));
                return EFFECT_HANDLER_STEP_DONE;
            }
            PayForChainEnergy(args->player);
            ActionMoveCard(CHOSEN_LOCATION, CARD_PLACE(args->player, ZONE_SPELL_TRAP,
                                                       FindEmptySpellTrapZone(args->player), 0, 0));
            return EFFECT_HANDLER_STEP_DONE;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
