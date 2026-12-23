#include "global.h"
#include "game/action.h"

void SetDuelScreenState(u16 state, u32 param) {
    DuelState.screen_state = state;
    DuelState.screen_param = param;
    DuelState.screen_step = 0;
    DuelState.screen_substep = 0;
    DuelState.screen_running = 1;
}
