#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

u16 F_080E25BC(u32);

/* fades the title screen's current picture out, faster when it was skipped */
u32 F_080E93D8(void) {
    u16 done;

    if (TITLE_SCREEN->skipped == 0) done = F_080E25BC(4);
    else done = F_080E25BC(1);
    if (done == 1) {
        REG_DISPCNT &= 0xF0FF;
        if (TITLE_SCREEN->skipped == 0) {
            TITLE_SCREEN->skipped = 1;
            SysState.step_1 = 0;
        }
    }
    return done;
}
