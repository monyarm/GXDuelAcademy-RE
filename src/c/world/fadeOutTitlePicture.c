#include "global.h"
#include "game/title_screen.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

u16 FadeOut(u32);

/* faster when it was skipped */
u32 FadeOutTitlePicture(void) {
    u16 done;

    if (TITLE_SCREEN->choice == 0) done = FadeOut(4);
    else done = FadeOut(1);
    if (done == 1) {
        REG_DISPCNT &= (u16) ~(DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2 | DISPCNT_BG3);
        if (TITLE_SCREEN->choice == 0) {
            TITLE_SCREEN->choice = 1;
            END_TITLE_STEP_WITH(TITLE_STEP_SET_UP);
        }
    }
    return done;
}
