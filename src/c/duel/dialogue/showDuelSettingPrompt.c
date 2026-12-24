#include "global.h"
#include "structs/DuelState.h"
#include "structs/LinkState.h"
#include "structs/DuelSettings.h"
#include "strings/system_string.h"

void DrawDuelSetup(void);
void F_0809BBD4(const char *a, const char *b, const char *c);
u32 FadeInDuelSetup(void);

/* a link duel's messages while it decides who goes first */
u16 ShowDuelSettingPrompt(void) {
    DrawDuelSetup();
    if (DuelSettings.step == 0) {
        switch (DuelState.setup_prompt) {
            case 1:
            case 12:
                F_0809BBD4(str_transmitting, NULL, NULL);
                break;
            case 5:
                F_0809BBD4(!LinkState.sio.multi.is_child ? str_duel_type : str_opponent_is_processing,
                           str_single, str_match);
                break;
            case 8:
                F_0809BBD4(str_opponent_is_processing, str_heads, str_tails);
                break;
            case 2:
            case 9:
                F_0809BBD4(str_select_heads_or_tails, str_heads, str_tails);
                break;
            case 3:
            case 10:
                F_0809BBD4(str_select_to_go_first_or_second, ui_go_first, ui_go_second);
                break;
            case 11:
                F_0809BBD4(str_opponent_is_processing, ui_go_first, ui_go_second);
                break;
        }
        DuelSettings.step++;
        return 0;
    }
    return FadeInDuelSetup();
}
