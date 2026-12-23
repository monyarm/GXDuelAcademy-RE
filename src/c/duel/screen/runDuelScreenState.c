#include "global.h"
#include "structs/DuelState.h"

void RunSelectScreen(void);
void F_0800AA3C(void);
void RunHighlightScreen(void);
void RunCardMoveScreen(void);
void F_0800AA1C(void);
void F_0800A9F4(void);
void F_0800A86C(void);
void RunBlockZoneScreen(void);
void RunPhaseScreen(void);
void RunBattlePhaseScreen(void);
void RunDuelTextScreen(void);
void F_0800B17C(void);
void RunShowCardScreen(void);
void RunMessageScreen(void);
void F_0800B0DC(void);
void RunCutInScreen(void);
void F_0800AF48(void);
void F_0800B374(void);
void F_0800AF94(void);
void RunLifePointsScreen(void);
void RunFieldScreen(void);
void RunCoinCallScreen(void);
void RunCoinsScreen(void);
void RunDieScreen(void);
void F_0800B398(void);

/* runs a frame of the current screen; 0 when none is running */
s32 RunDuelScreenState(void) {
    if (DuelState.screen_running) {
        switch (DuelState.screen_state) {
            case DUEL_SCREEN_SELECT:
                RunSelectScreen();
                break;
            case DUEL_SCREEN_UNK_2:
                F_0800AA3C();
                break;
            case DUEL_SCREEN_HIGHLIGHT:
                RunHighlightScreen();
                break;
            case DUEL_SCREEN_CARD_MOVE:
                RunCardMoveScreen();
                break;
            case DUEL_SCREEN_UNK_7:
                F_0800A86C();
                break;
            case DUEL_SCREEN_BLOCK_ZONE:
                RunBlockZoneScreen();
                break;
            case DUEL_SCREEN_UNK_6:
                F_0800A9F4();
                break;
            case DUEL_SCREEN_UNK_5:
                F_0800AA1C();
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
            case DUEL_SCREEN_RESULT_PLAYER_1:
            case DUEL_SCREEN_RESULT_PLAYER_0:
            case DUEL_SCREEN_TIME_UP:
            case DUEL_SCREEN_ATTACK:
            case DUEL_SCREEN_DIRECT_ATTACK:
            case DUEL_SCREEN_CHAIN:
            case DUEL_SCREEN_JUST_A_MOMENT:
            case DUEL_SCREEN_SURRENDER:
            case DUEL_SCREEN_DUEL:
                RunDuelTextScreen();
                break;
            case DUEL_SCREEN_UNK_23:
                F_0800B17C();
                break;
            case DUEL_SCREEN_SHOW_CARD:
                RunShowCardScreen();
                break;
            case DUEL_SCREEN_MESSAGE:
                RunMessageScreen();
                break;
            case DUEL_SCREEN_UNK_26:
                F_0800B0DC();
                break;
            case DUEL_SCREEN_UNK_28:
                F_0800AF48();
                break;
            case DUEL_SCREEN_CUT_IN:
                RunCutInScreen();
                break;
            case DUEL_SCREEN_UNK_29:
                F_0800B374();
                break;
            case DUEL_SCREEN_UNK_30:
                F_0800AF94();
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
            case DUEL_SCREEN_UNK_36:
            case DUEL_SCREEN_DESTINY_BOARD:
            case DUEL_SCREEN_FINAL_COUNTDOWN:
                F_0800B398();
                break;
            default:
                DuelState.screen_running = 0;
                return 0;
        }
        return 1;
    }
    return 0;
}
