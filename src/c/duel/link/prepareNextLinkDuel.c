#include "global.h"
#include "game/link_duel.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/LinkMatch.h"
#include "structs/LinkState.h"
#include "structs/SysState.h"

s32 QueueDuelCommandNoArgs(u16 command);
void TurnOffDuelDisplayStep(void);
void LeaveLinkDuel(void);
void OpenSideDeckEditor(void);
s32 FadeInCardList(void);
s32 RunDeckListFrame(void);
s32 FadeOutCardList(void);
s32 CloseCardList(void);
void InitDuelState(void);
void StartDuelSetup(void);
s32 ShowDuelSettingPrompt(void);
void ChooseDuelSettings(void);

#define NEXT_STEP() SysState.duel_substep++
/* after a link duel, for the next one of the match: the side deck editor and who goes first; 1 when the match is over */
s32 PrepareNextLinkDuel(void) {
    s32 i;
    s32 lead;
    s32 over;

    if (DUEL_FIELD->select.setup_done) return 1;
    switch (SysState.duel_substep) {
        case 0:
            lead = 0;
            for (i = 0; i < LinkMatch.duel_count; i++) {
                switch (LinkMatch.results[i]) {
                    case DUEL_WON:
                        lead++;
                        break;
                    case DUEL_LOST:
                        lead--;
                        break;
                }
            }
            SysState.duel_result = DUEL_DRAWN;
            if (lead > 0) SysState.duel_result = DUEL_WON;
            if (lead < 0) SysState.duel_result = DUEL_LOST;
            over = 0;
            if (lead > 1) over = 1;
            if (lead < -1) over = 1;
            if (LinkMatch.duel_count == LinkMatch.match_length) over = 1;
            if (over) {
                TurnOffDuelDisplayStep();
                LeaveLinkDuel();
                return 1;
            }
            QueueDuelCommandNoArgs(DUEL_COMMAND_SIDE_DECK_OPENED);
            NEXT_STEP();
            return 0;
        case 1:
            QueueDuelCommandNoArgs(DUEL_COMMAND_SIDE_DECK_OPENED);
            OpenSideDeckEditor();
            DuelState.list_step = 0;
            NEXT_STEP();
            return 0;
        case 2:
            if (!DuelEngine.side_deck_opened) return 0;
            switch (DuelState.list_step) {
                case 0:
                    if (FadeInCardList()) DuelState.list_step++;
                    break;
                case 1:
                    if (RunDeckListFrame()) DuelState.list_step++;
                    break;
                case 2:
                    if (FadeOutCardList()) DuelState.list_step++;
                    break;
                case 3:
                    if (CloseCardList()) DuelState.list_step++;
                    break;
                case 4:
                    QueueDuelCommandNoArgs(DUEL_COMMAND_SIDE_DECK_DONE);
                    NEXT_STEP();
                    break;
            }
            return 0;
        case 3:
            InitDuelState();
            StartDuelSetup();
            DuelState.setup_prompt = SETUP_TRANSMITTING_ALL;
            NEXT_STEP();
            return 0;
        case 4:
            if (ShowDuelSettingPrompt()) NEXT_STEP();
            return 0;
        case 5:
            ChooseDuelSettings();
            if (DuelEngine.side_deck_done) NEXT_STEP();
            return 0;
        case 6:
            ChooseDuelSettings();
            switch (DUEL_FIELD->select.duel_result) {
                case DUEL_WON:
                    LinkMatch.next_prompt = SETUP_LINK_OPPONENT_TURN_ORDER;
                    break;
                case DUEL_LOST:
                    LinkMatch.next_prompt = SETUP_LINK_TURN_ORDER;
                    break;
                case DUEL_DRAWN:
                    if (!LinkState.sio.multi.is_child) LinkMatch.next_prompt = SETUP_LINK_OPPONENT_COIN_CALL;
                    else LinkMatch.next_prompt = SETUP_LINK_COIN_CALL;
                    break;
            }
            SysState.duel_step = 0; /* SetUpLinkDuel */
            SysState.duel_substep = 1;
            return 0;
    }
    return 1;
}
