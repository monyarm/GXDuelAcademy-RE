#include "global.h"
#include "strings/system_string.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"

void AskMultiple(const char *text, const char *a, const char *b, const char *c);

/* 1 once an entry is chosen (a link duel has no Status) */
s32 RunDuelMenu(void) {
    switch (DuelFieldState.scratch) {
        case 0:
            AskMultiple(NULL, str_status, str_option, str_return_to_duel);
            DuelFieldState.scratch++;
            break;
        case 1:
            if (!PromptState.unk_0_0) DuelFieldState.scratch = 2;
            break;
        case 2: {
            u16 answer = PromptState.answer;

            if (SysState.duel_kind == DUEL_KIND_POOL) answer++;
            switch (answer) {
                case 0:
                    DuelState.results_step = 0;
                    DuelState.overlay = OVERLAY_RESULTS;
                    return 1;
                case 1:
                    DuelState.options_step = 0;
                    DuelState.overlay = OVERLAY_OPTIONS;
                    return 1;
                case 2:
                    return 1;
            }
            break;
        }
    }
    return 0;
}
