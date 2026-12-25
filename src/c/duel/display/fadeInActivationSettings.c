#include "global.h"
#include "game/activation_settings.h"
#include "game/save.h"
#include "structs/SaveData.h"

s32 FadeInActivationSettings(void) {
    DrawActivationSettings();
    if (FadeIn(SAVE_ANIMATION_SPEED + 1)) {
        REG_BLDCNT = BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_BG0 | BLDCNT_BG3 | BLDCNT_OBJ);
        REG_BLDY = 8;
        REG_DISPCNT |= DISPCNT_WIN0 | DISPCNT_WIN1 | DISPCNT_WINOBJ;
        return 1;
    }
    return 0;
}
