#include "global.h"
#include "structs/SaveData.h"

s32 FadeInCardDetail(void) {
    REG_DISPCNT |= DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ;
    return (u16)FadeIn(SAVE_ANIMATION_SPEED + 1);
}
