#include "global.h"
#include "structs/DuelState.h"

s32 F_0808E404(u32, u16);

void RunDieScreen(void) {
    u32 param = DuelState.screen_param;

    if (F_0808E404(param >> 16, param)) DuelState.screen_running = 0;
}
