#include "global.h"
#include "structs/DuelState.h"

void F_080986D8(u32 param);
s32 F_08098804(u32 param);

void F_0800B0DC(void) {
    u32 param = DuelState.screen_param;

    switch (DuelState.screen_step) {
        case 0:
            F_080986D8(param);
            DuelState.screen_step++;
            break;
        case 1:
            if (F_08098804(param)) DuelState.screen_step++;
            break;
        default:
            DuelState.screen_running = 0;
            break;
    }
}
