#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/DuelEngine.h"
#include "structs/PromptState.h"
#include "game/card.h"

u16 CardIdToNumber(u16 id);
const char *GetCardNameFromOrdId(u32 card);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);
void AskYesOrNoQuestion(const char *text);

/* asks the player of a link duel whether to use the effect of a card; 1 once it is answered */
s32 PromptEffectQuestion(void) {
    char text[256];

    switch (DuelEngine.question_step) {
        case 0:
            switch (card_number_to_id[DuelEngine.question_card]) {
                case CARD_ORD_4377:
                case CARD_ORD_4378:
                case CARD_ORD_4379:
                    ReplaceStringInTemplate2(text, str_5_s_7_has_been_selected_as_attack_target_3,
                                             GetCardNameFromOrdId(DuelEngine.question_card));
                    AskYesOrNoQuestion(text);
                    break;
                case CARD_KURIBOH:
                    ReplaceStringInTemplate2(text, str_you_have_received_battle_damage_will_you,
                                             GetCardNameFromOrdId(CardIdToNumber(CARD_KURIBOH)));
                    AskYesOrNoQuestion(text);
                    break;
                case CARD_ORD_5238:
                    ReplaceStringInTemplate2(text, str_5_s_7_has_been_selected_as_attack_target_2,
                                             GetCardNameFromOrdId(DuelEngine.question_card));
                    AskYesOrNoQuestion(text);
                    break;
                case CARD_ORD_5258:
                    ReplaceStringInTemplate2(text, str_5_s_7_has_been_selected_as_attack_target,
                                             GetCardNameFromOrdId(DuelEngine.question_card));
                    AskYesOrNoQuestion(text);
                    break;
                case CARD_ARMOR_EXE:
                    ReplaceStringInTemplate2(text, str_you_must_remove_1_spell_counter_to_maint,
                                             GetCardNameFromOrdId(DuelEngine.question_card));
                    AskYesOrNoQuestion(text);
                    break;
            }
            DuelEngine.question_step++;
            break;
        case 1:
            switch (card_number_to_id[DuelEngine.question_card]) {
                case CARD_ORD_4377:
                case CARD_ORD_4378:
                case CARD_ORD_4379:
                case CARD_KURIBOH:
                case CARD_ORD_5238:
                case CARD_ORD_5258:
                case CARD_ARMOR_EXE:
                    DuelEngine.question_answer = PromptState.answer;
                    return 1;
            }
            break;
        default:
            return 1;
    }
    return 0;
}
