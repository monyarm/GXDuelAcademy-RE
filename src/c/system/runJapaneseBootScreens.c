#include "global.h"
#include "game/boot_screens.h"

/* the Konami logo, then the picture of the Japanese game, which a key ends early */
u16 RunJapaneseBootScreens(void) {
    switch (SysState.step_2) {
        case 0:
            SHOW_KONAMI_LOGO();
            SysState.step_2++;
            return 0;
        case 2:
            if (CountBootScreenFrame() == BOOT_SCREEN_FRAMES) SysState.step_2++;
            return 0;
        case 3:
            if (FadeOutToWhite(2)) {
                ShowBitmapScreen(boot_screen_jp);
                SysState.step_2++;
            }
            return 0;
        case 1:
        case 4:
            if (FadeInFromWhite(2)) {
                SysState.step_3 = 0;
                SysState.step_2++;
            }
            return 0;
        case 5:
            if (CountBootScreenFrame() == BOOT_SCREEN_FRAMES ||
                SysState.keys_pressed & (KEY_A | KEY_B | KEY_START))
                SysState.step_2++;
            return 0;
    }
    return FadeOut(2);
}
