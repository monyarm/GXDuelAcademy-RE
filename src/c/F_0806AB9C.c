#include "global.h"
#include "structs/TextState.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"

const char *GetCardName(u16 card);
void AskQuestion(const char *text);
u16 F_08009E90(void);
s32 F_08009EA0(void);
u16 RunCardDetailScreen(void);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);

/* shows the player a card's details */
u32 F_0806AB9C(void) {
    char text[256];

    switch (DUEL_FIELD->select.unk_44) {
        case 0:
            ReplaceStringInTemplate2(text, str_you_will_see_the_details_of_the_card_5_s,
                                     GetCardName(DUEL_FIELD->select.request_arg));
            AskQuestion(text);
            DUEL_FIELD->select.unk_44++;
            return 0;
        case 1:
            if (F_08009EA0()) DUEL_FIELD->select.unk_44++;
            return 0;
        case 2:
            if (RunCardDetailScreen()) DUEL_FIELD->select.unk_44++;
            return 0;
    }
    return F_08009E90();
}
