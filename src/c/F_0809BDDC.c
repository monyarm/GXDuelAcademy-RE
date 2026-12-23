#include "global.h"
#include "structs/DuelSettings.h"
#include "structs/SaveData.h"

s32 FadeIn(u32 speed);

/* fades the screen that sets up the duel in; 1 once it is shown */
s32 F_0809BDDC(void) {
    REG_DISPCNT |= DISPCNT_BG3 | DISPCNT_OBJ;
    DuelSettings.timer = 4;
    if (FadeIn(SAVE_ANIMATION_SPEED + 1)) {
        DuelSettings.step = 0;
        DuelSettings.timer = 0;
        return 1;
    }
    return 0;
}
