#include "global.h"
#include "structs/SaveData.h"
#include "game/save.h"
#include "structs/ScreenWork.h"

s32 FadeIn(u32);
void UpdatePasswordScreenGlow(void);
void DrawPasswordScreen(void);

s32 FadeInPasswordScreen(void) {
    UpdatePasswordScreenGlow();
    DrawPasswordScreen();
    if (FadeIn(SAVE_ANIMATION_SPEED + 1)) {
        REG_BLDCNT = BLDCNT_STD | BLDCNT_TOP(BLDCNT_BG3) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
        REG_BLDALPHA = BLDALPHA_BUILD(8, 8);
        PASSWORD_SCREEN->points_shown = 1;
        REG_DISPCNT |= DISPCNT_BG3;
        return 1;
    }
    return 0;
}
