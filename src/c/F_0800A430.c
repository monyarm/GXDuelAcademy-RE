#include "global.h"
#include "structs/DuelState.h"

void StartDuelScreenState(u32 state, u32, u32, u32);

void F_0800A430(u32 a0, u32 param) {
    DuelState.screen_state = DUEL_SCREEN_UNK_28;
    DuelState.unk_4 = a0;
    DuelState.screen_param = param;
    StartDuelScreenState(DuelState.screen_state, 0, 0, 0);
}
