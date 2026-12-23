#include "global.h"
#include "structs/DuelState.h"

/* returns with DuelState in r0, which no caller reads */
struct DuelState *StartDuelScreenState(void) {
    DuelState.screen_step = 0;
    DuelState.screen_substep = 0;
    DuelState.screen_running = 1;
    return &DuelState;
}
