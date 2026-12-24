#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

u16 FadeOut(u32);

/* faster when it was skipped */
u32 FadeOutTitlePicture(void) {
    u16 done;

    if (TITLE_SCREEN->choice == 0) done = FadeOut(4);
    else done = FadeOut(1);
    if (done == 1) {
        REG_DISPCNT &= 0xF0FF;
        if (TITLE_SCREEN->choice == 0) {
            TITLE_SCREEN->choice = 1;
            SysState.step_1 = 0;
        }
    }
    return done;
}
