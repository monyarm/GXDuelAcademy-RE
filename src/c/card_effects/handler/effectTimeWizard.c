#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "card_predicates/named_dark_magician_cases.inc"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

const char *GetCardNameFromOrdId(u16 card);
s32 CountEffectCandidates(u32 player, enum CardId card, u32 location);
s32 HalveLifePoints(s32 points);
u16 CanTributeCard(u32 location, enum TributeFor tribute_for, u32 source);
void AskYesOrNoQuestion(const char *question);
void CleanupCardActions(void);
void FusionSummonDialogue(u32 player, u32 kind, enum CardId card, u32 source);
void InflictDamage(s32 player, s32 amount);
void ProcessCardActions(void);
void QueueUseOncePerTurnEffect(u32 location);
void RecordSpecialSummonAskPosition(u32 player, u32 location, u32 face_up, enum SummonFlags flags);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);
void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void SetTargetSelectRequest(u32 player, enum TargetRequest request, u32 card, u32 source);
void TributeCard(u32 player, u32 location, u32 source);

/* the coin decides whose monsters are destroyed; a player who called it right may Tribute Dark Magician for Dark Sage */
enum EffectHandlerStep EffectTimeWizard(struct CardEffectArgs *args, u32 unused)
{
    char text[256];
    s32 i;
    s32 total;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            QueueUseOncePerTurnEffect(args->location);
            SetTargetSelectRequest(args->player, REQUEST_COIN_CALL, 0, 0);
            return EFFECT_HANDLER_STEP_127;
        case EFFECT_HANDLER_STEP_127:
            if (DUEL_FIELD->select.answers[0]) {
                CleanupCardActions();
                for (i = 0; i < 5; i++) {
                    u32 location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];
                    if (location != LOCATION_NONE)
                        SendCardToGraveyard(location,
                                            CARD_MOVE_BY(args->player & 1) | CARD_MOVE_DESTROYED |
                                                CARD_DESTINATION_GRAVEYARD,
                                            args->location);
                }
                ProcessCardActions();
                if (CountEmptyFieldSlots(args->player) > 0 && ConditionCanActivate(args, unused))
                    for (i = 0; i < 5; i++) {
                        u32 location = DUEL_FIELD->select.field[args->player][i];
                        if (location != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(location)))
                            switch (card_number_to_id[LOCATION_CARD(location).card]) {
                                NAMED_DARK_MAGICIAN_CASES
                                if (CanTributeCard(location, TRIBUTE_FOR_SPECIAL_SUMMON, args->player))
                                    return EFFECT_HANDLER_STEP_100;
                            }
                    }
            } else {
                total = 0;
                CleanupCardActions();
                for (i = 0; i < 5; i++) {
                    u32 location = DUEL_FIELD->select.field[args->player][i];
                    if (location != LOCATION_NONE) {
                        SendCardToGraveyard(location,
                                            CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED |
                                                CARD_DESTINATION_GRAVEYARD,
                                            args->location);
                        total += LOCATION_CARD(location).atk;
                    }
                }
                ProcessCardActions();
                InflictDamage(args->player, HalveLifePoints(total));
            }
            return EFFECT_HANDLER_STEP_10;
        case EFFECT_HANDLER_STEP_100:
            if (args->player == 1) return EFFECT_HANDLER_STEP_DONE;
            ReplaceStringInTemplate2(text, str_will_you_special_summon_5_s_7_to_the_fie,
                                     GetCardNameFromOrdId((u16)CardIdToNumber(CARD_DARK_SAGE)));
            AskYesOrNoQuestion(text);
            return 99;
        case 99:
            if (!PromptState.answer) return EFFECT_HANDLER_STEP_DONE;
            if (!CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                       0))
                return 50;
            ReplaceStringInTemplate2(text, str_select_5_s_7_to_offer,
                                     GetCardNameFromOrdId((u16)CardIdToNumber(CARD_DARK_MAGICIAN)));
            AskQuestion(text);
            return 98;
        case 98:
            if (PickFieldLocation(PICK_MONSTER)) {
                s32 location = DUEL_FIELD->select.picked_location;
                if (location != LOCATION_NONE) switch (card_number_to_id[LOCATION_CARD(location).card]) {
                        NAMED_DARK_MAGICIAN_CASES
                        TributeCard(args->player, location, (u16)CardIdToNumber(CARD_DARK_SAGE));
                        return 97;
                    }
                PlaySfx(SOUND_ERROR);
            }
            return 98;
        case 97:
            AskQuestion(str_select_monster_in_the_list_to_special_su_3);
            return 96;
        case 96:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            return 95;
        case 95:
            RecordSpecialSummonAskPosition(args->player, DuelState.chosen[0].location, 1, SUMMON_PROPER);
            return EFFECT_HANDLER_STEP_10;
        case 50:
            QueueActionParams(ACTION_SHOW_MESSAGE, WORD_PARAMS(str_there_is_no_card_you_can_special_summon));
            return EFFECT_HANDLER_STEP_10;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
