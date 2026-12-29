#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

s32 FadeOutToWhite(u32);
void OpenSpecialWin(u32);
s32 RunSpecialWin(void);
s32 FadeOutByOneStep(void);
s32 ReloadDuelField(void);
s32 FadeInDuelDisplay(void);
void ResetDestinyBoardLetter(void);
s32 ShowDestinyBoardLetter(u32 letter);
s32 FadeInSpecialWin(void);
void ResetFinalCountdownTurn(void);
s32 ShowFinalCountdownTurn(u32 turn);

void RunSpecialWinScreen(void) {
    u16 param = DuelState.screen_param;

    switch ((s32)DuelState.screen_state) {
        case DUEL_SCREEN_EXODIA:
            switch (DuelState.screen_step) {
                case 0:
                    if (FadeOutToWhite(1)) {
                        DuelFieldState.flags |= FIELD_INFO_HIDDEN | FIELD_COVERED;
                        OpenSpecialWin(0);
                        DuelState.screen_step++;
                    }
                    break;
                case 1:
                    DuelState.screen_step++;
                    break;
                case 2:
                    if (RunSpecialWin()) DuelState.screen_step++;
                    break;
                case 3:
                    if (FadeOutByOneStep()) {
                        DuelFieldState.flags &= ~(FIELD_INFO_HIDDEN | FIELD_COVERED);
                        DuelState.screen_step++;
                    }
                    break;
                case 4:
                    if (ReloadDuelField()) {
                        DuelFieldState.flags &= ~(FIELD_INFO_HIDDEN | FIELD_COVERED);
                        DuelState.screen_step++;
                    }
                    break;
                case 5:
                    if (FadeInDuelDisplay()) DuelState.screen_running = 0;
                    break;
            }
            break;
        case DUEL_SCREEN_DESTINY_BOARD:
            switch (DuelState.screen_step) {
                case 0:
                    ResetDestinyBoardLetter();
                    DuelFieldState.flags |= FIELD_COVERED;
                    DuelState.screen_step++;
                    break;
                case 1:
                    if (ShowDestinyBoardLetter(param)) {
                        DuelState.screen_step++;
                        if (param == 5) DuelState.screen_step++;
                    }
                    break;
                case 2:
                    DuelFieldState.flags &= ~FIELD_COVERED;
                    DuelState.screen_running = 0;
                    break;
                case 3:
                    DuelFieldState.flags |= FIELD_INFO_HIDDEN;
                    OpenSpecialWin(1);
                    DuelState.screen_step++;
                    break;
                case 4:
                    if (FadeInSpecialWin()) DuelState.screen_step++;
                    break;
                case 5:
                    if (RunSpecialWin()) DuelState.screen_step++;
                    break;
                case 6:
                    if (FadeOutByOneStep()) {
                        DuelFieldState.flags &= ~(FIELD_INFO_HIDDEN | FIELD_COVERED);
                        DuelState.screen_step++;
                    }
                    break;
                case 7:
                    if (ReloadDuelField()) {
                        DuelFieldState.flags &= ~(FIELD_INFO_HIDDEN | FIELD_COVERED);
                        DuelState.screen_step++;
                    }
                    break;
                case 8:
                    if (FadeInDuelDisplay()) DuelState.screen_running = 0;
                    break;
            }
            break;
        case DUEL_SCREEN_FINAL_COUNTDOWN:
            switch (DuelState.screen_step) {
                case 0:
                    ResetFinalCountdownTurn();
                    DuelFieldState.flags |= FIELD_COVERED;
                    DuelState.screen_step++;
                    break;
                case 1:
                    if (ShowFinalCountdownTurn(param)) {
                        DuelState.screen_step++;
                        if (param == 20) DuelState.screen_step++;
                    }
                    break;
                case 2:
                    DuelFieldState.flags &= ~FIELD_COVERED;
                    DuelState.screen_running = 0;
                    break;
                case 3:
                    DuelFieldState.flags |= FIELD_INFO_HIDDEN;
                    OpenSpecialWin(2);
                    DuelState.screen_step++;
                    break;
                case 4:
                    if (FadeInSpecialWin()) DuelState.screen_step++;
                    break;
                case 5:
                    if (RunSpecialWin()) DuelState.screen_step++;
                    break;
                case 6:
                    if (FadeOutByOneStep()) DuelState.screen_step++;
                    break;
                case 7:
                    if (ReloadDuelField()) {
                        DuelFieldState.flags &= ~(FIELD_INFO_HIDDEN | FIELD_COVERED);
                        DuelState.screen_step++;
                    }
                    break;
                case 8:
                    if (FadeInDuelDisplay()) DuelState.screen_running = 0;
                    break;
            }
            break;
        default:
            DuelState.screen_running = 0;
            break;
    }
}
