#include "global.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"
u16 FadeOut(u32 speed);
void UpdateTitleScreen(void);
void FadeOutMusic(void);

/* fades out and picks the next step by what was chosen */
u32 LeaveTitleScreen(void) {
    u16 done = FadeOut(SAVE_ANIMATION_SPEED + 1);

    UpdateTitleScreen();
    FadeOutMusic();
    if (done == 1) {
        REG_DISPCNT &= (u16) ~(DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2 | DISPCNT_BG3);
        switch (TITLE_SCREEN->choice) {
            case 0:
                if (TITLE_SCREEN->has_save == 0) SysState.step_1 = 11;
                break;
            case 1:
                SysState.new_game = 1;
                SysState.step_1 = 12;
                break;
        }
    }
    return done;
}
