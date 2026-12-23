#include "global.h"
#include "structs/DuelState.h"
#include "structs/PromptState.h"

s32 AskQuestion(const char *text);
s32 F_08009814(void);
s32 F_08009C94(void);
s32 F_08009824(void);

/* the parameter is the text; it goes away by itself after two seconds */
void RunMessageScreen(void) {
    switch (DuelState.screen_step) {
        case 0:
            AskQuestion((const char *)DuelState.screen_param);
            DuelState.screen_step++;
            PromptState.unk_0_0 = 0;
            break;
        case 1:
            if (F_08009814()) DuelState.screen_step++;
            break;
        case 2:
            if (F_08009C94() || ++DuelState.screen_substep > 120) DuelState.screen_step++;
            break;
        case 3:
            if (F_08009824()) DuelState.screen_step++;
            break;
        default:
            DuelState.screen_running = 0;
            break;
    }
}
