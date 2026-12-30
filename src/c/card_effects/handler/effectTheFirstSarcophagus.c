#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

const char *GetCardNameFromOrdId(u16 card);
s32 ConditionSendToGraveyard(struct CardEffectArgs *args, u32 target);
s32 CountEffectCandidates(u32 player, enum CardId card, u32 location);
s32 FindEmptySpellTrapZone(u32 player);
u16 HasZoneForSpellTrap(u32 player, u16 card);
void ActionMoveCard(u32 location, u32 place);
void FusionSummonDialogue(u32 player, u32 kind, enum CardId card, u32 source);
void MoveCardToGraveyard(u32 player, u32 location, u32 source);
void RecordSpecialSummonAskPosition(u32 player, u32 location, u32 face_up, enum SummonFlags flags);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);

/* in the opponent's End Phase it puts the next Sarcophagus on the field; after the third the Spirit of the Pharaoh comes. The turn counter counts the Sarcophagi, whose ids go down */
enum EffectHandlerStep EffectTheFirstSarcophagus(struct CardEffectArgs *args, u32 unused)
{
    char text[256];

    if (args->origin == ORIGIN_FACE_UP) {
        u32 location = args->location;
        s32 count = LOCATION_U8_CARD(location).turn_counter;
        s32 card = CARD_THE_SECOND_SARCOPHAGUS - count;
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) != ZONE_SPELL_TRAP)
                    return EFFECT_HANDLER_STEP_DONE;
                if (args->negated) return EFFECT_HANDLER_STEP_DONE;
                if (!HasZoneForSpellTrap(args->player, CardIdToNumber((u16)card)))
                    return EFFECT_HANDLER_STEP_DONE;
                if (count > 1) return EFFECT_HANDLER_STEP_DONE;
                if (!CountEffectCandidates(args->player,
                                           card_number_to_id[LOCATION_CARD(args->location).card], card))
                    return EFFECT_HANDLER_STEP_DONE;
                if (args->player == 1) return EFFECT_HANDLER_STEP_126;
                ReplaceStringInTemplate2(text, str_select_5_s_7_in_the_list_to_place_on_the,
                                         GetCardNameFromOrdId((u16)CardIdToNumber((u16)card)));
                AskQuestion(text);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card],
                                     card);
                return EFFECT_HANDLER_STEP_126;
            case EFFECT_HANDLER_STEP_126:
                ActionMoveCard(
                    DuelState.chosen[0].location,
                    CARD_PLACE(args->player, ZONE_SPELL_TRAP, FindEmptySpellTrapZone(args->player), 1, 0));
                if (LOCATION_SLOT(LOCATION_CARD(DuelState.chosen[0].location).zone) == ZONE_DECK)
                    QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
                QueueActionParam(PLAYER_ACTION(args->player, ACTION_INCREMENT_TURN_COUNTER), args->location);
                if (count == 1) {
                    if (!CountEffectCandidates(args->player,
                                               card_number_to_id[LOCATION_CARD(args->location).card],
                                               CARD_SPIRIT_OF_THE_PHARAOH)) {
                        MoveCardToGraveyard(args->player, args->location, args->location);
                        return EFFECT_HANDLER_STEP_10;
                    }
                    if (!ConditionCanActivate(args, unused)) {
                        MoveCardToGraveyard(args->player, args->location, args->location);
                        return EFFECT_HANDLER_STEP_10;
                    }
                    if (!CountEmptyFieldSlots(args->player)) {
                        MoveCardToGraveyard(args->player, args->location, args->location);
                        return EFFECT_HANDLER_STEP_10;
                    }
                    if (!ConditionSendToGraveyard(args, unused)) {
                        MoveCardToGraveyard(args->player, args->location, args->location);
                        return EFFECT_HANDLER_STEP_10;
                    }
                    return EFFECT_HANDLER_STEP_120;
                }
                return EFFECT_HANDLER_STEP_10;
            case EFFECT_HANDLER_STEP_120:
                CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                      CARD_SPIRIT_OF_THE_PHARAOH);
                if (args->player == 1) return 118;
                AskQuestion(str_select_monster_in_the_list_to_special_su_3);
                return 119;
            case 119:
                FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card],
                                     CARD_SPIRIT_OF_THE_PHARAOH);
                return 118;
            case 118:
                MoveCardToGraveyard(args->player, args->location, args->location);
                RecordSpecialSummonAskPosition(args->player, DuelState.chosen[0].location, 1,
                                               SUMMON_PROPER | SUMMON_SPECIAL);
                if (LOCATION_SLOT(LOCATION_CARD(DuelState.chosen[0].location).zone) == ZONE_DECK)
                    QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
                return EFFECT_HANDLER_STEP_10;
        }
    } else QueueActionParam(ACTION_RESET_TURN_COUNTER, args->location);
    return EFFECT_HANDLER_STEP_DONE;
}
