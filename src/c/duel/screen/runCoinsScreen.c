#include "global.h"
#include "structs/DuelState.h"

s32 F_0808E964(u32, u32, u32);

void RunCoinsScreen(void) {
    u32 param = DuelState.screen_param;

    if (F_0808E964(FIELD(param, 14, 2), FIELD(param, 11, 3), FIELD(param, 8, 3)))
        DuelState.screen_running = 0;
}
