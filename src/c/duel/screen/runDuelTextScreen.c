#include "global.h"
#include "structs/DuelState.h"

u16 RunWinScreen(void);
u16 RunLoseScreen(void);
u16 RunDrawScreen(void);
u16 RunDuelResultScreen(u32 player);
u16 RunTimeUpScreen(void);
u16 RunAttackScreen(u32 direct);
u16 RunChainScreen(void);
u16 RunJustAMomentScreen(void);
u16 RunSurrenderScreen(void);
u16 RunDuelStartScreen(void);

/* The screens with a big text: result, attack, chain, phase and surrender messages. A screen
   that returns nonzero has ended. */
void RunDuelTextScreen(void) {
    s32 result;

    switch (DuelState.screen_state) {
        case DUEL_SCREEN_WIN:
            result = RunWinScreen();
            break;
        case DUEL_SCREEN_LOSE:
            result = RunLoseScreen();
            break;
        case DUEL_SCREEN_DRAW:
            result = RunDrawScreen();
            break;
        case DUEL_SCREEN_RESULT_PLAYER_1:
            result = RunDuelResultScreen(1);
            break;
        case DUEL_SCREEN_RESULT_PLAYER_0:
            result = RunDuelResultScreen(0);
            break;
        case DUEL_SCREEN_TIME_UP:
            result = RunTimeUpScreen();
            break;
        case DUEL_SCREEN_ATTACK:
            result = RunAttackScreen(0);
            break;
        case DUEL_SCREEN_DIRECT_ATTACK:
            result = RunAttackScreen(1);
            break;
        case DUEL_SCREEN_CHAIN:
            result = RunChainScreen();
            break;
        case DUEL_SCREEN_JUST_A_MOMENT:
            result = RunJustAMomentScreen();
            break;
        case DUEL_SCREEN_SURRENDER:
            result = RunSurrenderScreen();
            break;
        case DUEL_SCREEN_DUEL:
            result = RunDuelStartScreen();
            break;
        default:
            result = 1;
    }
    if (result != 0) DuelState.screen_running = 0;
}
