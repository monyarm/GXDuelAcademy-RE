#include "global.h"
#include "structs/DuelState.h"
#include "structs/PromptState.h"

s32 AskQuestion(const char *text);
s32 OpenQuestion(void);
s32 RunQuestion(void);
s32 CloseQuestion(void);

/* the parameter is the text; it goes away by itself after two seconds */
void RunMessageScreen(void) {
    switch (DuelState.screen_step) {
        case 0:
            AskQuestion((const char *)DuelState.screen_param);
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
