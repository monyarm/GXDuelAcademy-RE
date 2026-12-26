#include "global.h"
#include "structs/DuelState.h"

void StartDuelScreenState(u32 state, u32, u32, u32);

void F_0800A430(u32 duelist, u32 param) {
    DuelState.screen_state = DUEL_SCREEN_UNK_28;
    DuelState.screen_duelist = duelist;
    DuelState.screen_param = param;
    StartDuelScreenState(DuelState.screen_state, 0, 0, 0);
}
