#include "global.h"
#include "card_ids.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/PromptState.h"

u16 CardIdToNumber(u32 id);
const char *GetCardNameFromOrdId(u16 card);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *string);
void AskYesOrNoQuestion(const char *question);

/* asks whether to go on after the opponent Special Summoned Gilasaurus; 1 when it is answered */
u32 AskAboutGilasaurus(void) {
    char question[256];

    if (DUEL_FIELD->select.request_player) {
        DUEL_FIELD->select.answers[0] = 1;
        return 1;
    }
    if (!DUEL_FIELD->select.action_step) {
        ReplaceStringInTemplate2(question, str_your_opponent_has_special_summoned_5_s_7,
                                 GetCardNameFromOrdId(CardIdToNumber(CARD_GILASAURUS)));
        AskYesOrNoQuestion(question);
        DUEL_FIELD->select.action_step++;
        return 0;
    }
    DUEL_FIELD->select.answers[0] = PromptState.answer;
    return 1;
}
