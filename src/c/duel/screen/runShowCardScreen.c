#include "global.h"
#include "strings/system_string.h"
#include "structs/DuelState.h"
#include "structs/PromptState.h"

s32 AskQuestion(const char *text);
s32 OpenQuestion(void);
s32 RunQuestion(void);
s32 CloseQuestion(void);
const char *GetCardNameFromOrdId(u32 card);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);

/* "... has been selected as the target": the parameter is the card */
void RunShowCardScreen(void) {
    char text[0x100];
    u16 card = DuelState.screen_param;

    switch (DuelState.screen_step) {
        case 0:
            ReplaceStringInTemplate2(text, str_5_s_7_has_been_selected_as_the_target,
                                     GetCardNameFromOrdId(card));
            AskQuestion(text);
            DuelState.screen_step++;
            PromptState.open = 0;
            break;
        case 1:
            if (OpenQuestion()) DuelState.screen_step++;
            break;
        case 2:
            if (RunQuestion() || ++DuelState.screen_substep > 120) DuelState.screen_step++;
            break;
        case 3:
            if (CloseQuestion()) DuelState.screen_step++;
            break;
        default:
            DuelState.screen_running = 0;
            break;
    }
}
