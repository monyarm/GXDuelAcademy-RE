#include "global.h"
#include "structs/DuelState.h"

void StartDuelScreenState(u32 state, u32, u32, u32);

void ShowCutIn(u32 duelist, u32 param) {
    DuelState.screen_state = DUEL_SCREEN_CUT_IN;
    DuelState.screen_duelist = duelist;
    DuelState.screen_param = param;
    StartDuelScreenState(DuelState.screen_state, 0, 0, 0);
}
