#include "global.h"
#include "structs/DuelState.h"

s32 F_0808E630(u32, u32, u32);

void RunCoinCallScreen(void) {
    u32 param = DuelState.screen_param;

    if (F_0808E630(FIELD(param, 11, 3), FIELD(param, 8, 3), param & 1)) DuelState.screen_running = 0;
}
