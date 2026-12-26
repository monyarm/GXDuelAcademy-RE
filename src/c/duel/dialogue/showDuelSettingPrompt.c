#include "global.h"
#include "structs/DuelState.h"
#include "structs/LinkState.h"
#include "structs/DuelSettings.h"
#include "game/duel_setup.h"
#include "strings/system_string.h"

void DrawDuelSetup(void);
u32 FadeInDuelSetup(void);

/* a link duel's messages while it decides who goes first */
u16 ShowDuelSettingPrompt(void) {
    DrawDuelSetup();
    if (DuelSettings.step == 0) {
        switch (DuelState.setup_prompt) {
            case SETUP_TRANSMITTING:
            case SETUP_TRANSMITTING_ALL:
                LoadSetupTexts(str_transmitting, NULL, NULL);
                break;
            case SETUP_DUEL_TYPE:
                LoadSetupTexts(!LinkState.sio.multi.is_child ? str_duel_type : str_opponent_is_processing,
                               str_single, str_match);
                break;
            case SETUP_LINK_OPPONENT_COIN_CALL:
                LoadSetupTexts(str_opponent_is_processing, str_heads, str_tails);
                break;
            case SETUP_COIN_CALL:
            case SETUP_LINK_COIN_CALL:
                LoadSetupTexts(str_select_heads_or_tails, str_heads, str_tails);
                break;
            case SETUP_TURN_ORDER:
            case SETUP_LINK_TURN_ORDER:
                LoadSetupTexts(str_select_to_go_first_or_second, ui_go_first, ui_go_second);
                break;
            case SETUP_LINK_OPPONENT_TURN_ORDER:
                LoadSetupTexts(str_opponent_is_processing, ui_go_first, ui_go_second);
                break;
        }
        DuelSettings.step++;
        return 0;
    }
    return FadeInDuelSetup();
}
