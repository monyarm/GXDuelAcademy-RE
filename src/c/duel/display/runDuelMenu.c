#include "global.h"
#include "structs/MapMenu.h"
#include "strings/system_string.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"

void AskMultiple(const char *text, const char *a, const char *b, const char *c);

/* the duel's menu; 1 once an entry is chosen (a link duel has no Status) */
s32 RunDuelMenu(void) {
    switch (DuelFieldState.unk_A) {
        case 0:
            AskMultiple(NULL, str_status, str_option, str_return_to_duel);
            DuelFieldState.unk_A++;
            break;
        case 1:
            if (!PromptState.unk_0_0) DuelFieldState.unk_A = 2;
            break;
        case 2: {
            u16 answer = PromptState.answer;

            if (SysState.duel_kind == 3) answer++;
            switch (answer) {
                case 0:
                    DuelState.unk_438_2 = 0;
                    DuelState.unk_0_0 = 7;
                    return 1;
                case 1:
                    DuelState.unk_434_20 = 0;
                    DuelState.unk_0_0 = 5;
                    return 1;
                case 2:
                    return 1;
            }
            break;
        }
    }
    return 0;
}
