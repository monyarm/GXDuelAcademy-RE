#include "global.h"
#include "structs/DuelState.h"

void RunSelectScreen(void);
void RunPointingHandScreen(void);
void RunHighlightScreen(void);
void RunCardMoveScreen(void);
void RunCardAnimationScreen(void);
void RunCardCutInScreen(void);
void RunPutTokenScreen(void);
void RunBlockZoneScreen(void);
void RunPhaseScreen(void);
void RunBattlePhaseScreen(void);
void RunDuelTextScreen(void);
void RunRoundNumberScreen(void);
void RunShowCardScreen(void);
void RunMessageScreen(void);
void RunFullScreenTextScreen(void);
void RunCutInScreen(void);
void RunDuelistSpeakingScreen(void);
void RunMatchResultScreen(void);
void RunFieldLayoutScreen(void);
void RunLifePointsScreen(void);
void RunFieldScreen(void);
void RunCoinCallScreen(void);
void RunCoinsScreen(void);
void RunDieScreen(void);
void RunSpecialWinScreen(void);

/* 0 when none is running */
s32 RunDuelScreenState(void) {
    if (DuelState.screen_running) {
        switch (DuelState.screen_state) {
            case DUEL_SCREEN_SELECT:
                RunSelectScreen();
                break;
            case DUEL_SCREEN_UNK_2:
                RunPointingHandScreen();
                break;
            case DUEL_SCREEN_HIGHLIGHT:
                RunHighlightScreen();
                break;
            case DUEL_SCREEN_CARD_MOVE:
                RunCardMoveScreen();
                break;
            case DUEL_SCREEN_PUT_TOKEN:
                RunPutTokenScreen();
                break;
            case DUEL_SCREEN_BLOCK_ZONE:
                RunBlockZoneScreen();
                break;
            case DUEL_SCREEN_CARD_CUT_IN:
                RunCardCutInScreen();
                break;
            case DUEL_SCREEN_CARD_ANIMATION:
                RunCardAnimationScreen();
                break;
            case DUEL_SCREEN_PHASE:
                RunPhaseScreen();
                break;
            case DUEL_SCREEN_BATTLE_PHASE:
                RunBattlePhaseScreen();
                break;
            case DUEL_SCREEN_WIN:
            case DUEL_SCREEN_LOSE:
            case DUEL_SCREEN_DRAW:
            case DUEL_SCREEN_TIMED_WON:
            case DUEL_SCREEN_TIMED_LOST:
            case DUEL_SCREEN_TIME_UP:
            case DUEL_SCREEN_ATTACK:
            case DUEL_SCREEN_DIRECT_ATTACK:
            case DUEL_SCREEN_CHAIN:
            case DUEL_SCREEN_JUST_A_MOMENT:
            case DUEL_SCREEN_SURRENDER:
            case DUEL_SCREEN_DUEL:
                RunDuelTextScreen();
                break;
            case DUEL_SCREEN_DUEL_NUMBER:
                RunRoundNumberScreen();
                break;
            case DUEL_SCREEN_SHOW_CARD:
                RunShowCardScreen();
                break;
            case DUEL_SCREEN_MESSAGE:
                RunMessageScreen();
                break;
            case DUEL_SCREEN_FULL_TEXT:
                RunFullScreenTextScreen();
                break;
            case DUEL_SCREEN_DUELIST_SPEAKS:
                RunDuelistSpeakingScreen();
                break;
            case DUEL_SCREEN_CUT_IN:
                RunCutInScreen();
                break;
            case DUEL_SCREEN_MATCH_RESULT:
                RunMatchResultScreen();
                break;
            case DUEL_SCREEN_FIELD_LAYOUT:
                RunFieldLayoutScreen();
                break;
            case DUEL_SCREEN_LIFE_POINTS:
                RunLifePointsScreen();
                break;
            case DUEL_SCREEN_FIELD:
                RunFieldScreen();
                break;
            case DUEL_SCREEN_COIN_CALL:
                RunCoinCallScreen();
                break;
            case DUEL_SCREEN_COINS:
                RunCoinsScreen();
                break;
            case DUEL_SCREEN_DIE:
                RunDieScreen();
                break;
            case DUEL_SCREEN_EXODIA:
            case DUEL_SCREEN_DESTINY_BOARD:
            case DUEL_SCREEN_FINAL_COUNTDOWN:
                RunSpecialWinScreen();
                break;
            default:
                DuelState.screen_running = 0;
                return 0;
        }
        return 1;
    }
    return 0;
}
