#include "global.h"
#include "structs/TextState.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"

const char *GetCardName(u16 location);
void AskQuestion(const char *text);
u16 FadeInDuelDisplay(void);
s32 FadeOutDuelDisplay(void);
u16 RunCardDetailScreen(void);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);

u32 ShowCardToPlayer(void) {
    char text[256];

    switch (DUEL_FIELD->select.action_step) {
        case 0:
            ReplaceStringInTemplate2(text, str_you_will_see_the_details_of_the_card_5_s,
                                     GetCardName(DUEL_FIELD->select.request_args[0]));
            AskQuestion(text);
            DUEL_FIELD->select.action_step++;
            return 0;
        case 1:
            if (FadeOutDuelDisplay()) DUEL_FIELD->select.action_step++;
            return 0;
        case 2:
            if (RunCardDetailScreen()) DUEL_FIELD->select.action_step++;
            return 0;
    }
    return FadeInDuelDisplay();
}
