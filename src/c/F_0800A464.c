#include "global.h"
#include "structs/DuelState.h"

void StartDuelScreenState(u32 state, u32, u32, u32);

void F_0800A464(u32 a0, u32 param) {
    DuelState.screen_state = DUEL_SCREEN_CUT_IN;
    DuelState.unk_4 = a0;
    DuelState.screen_param = param;
    StartDuelScreenState(DuelState.screen_state, 0, 0, 0);
}
