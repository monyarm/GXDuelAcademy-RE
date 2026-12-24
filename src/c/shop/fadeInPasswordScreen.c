#include "global.h"
#include "structs/SaveData.h"
#include "game/save.h"
#include "structs/ScreenWork.h"

s32 FadeIn(u32);
void F_080D638C(void);
void DrawPasswordScreen(void);

s32 FadeInPasswordScreen(void) {
    F_080D638C();
    DrawPasswordScreen();
    if (FadeIn(SAVE_ANIMATION_SPEED + 1)) {
        REG_BLDCNT = 0x3F48;
        REG_BLDALPHA = 0x808;
        PASSWORD_SCREEN->unk_10_7 = 1;
        REG_DISPCNT |= DISPCNT_BG3;
        return 1;
    }
    return 0;
}
