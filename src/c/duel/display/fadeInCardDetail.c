#include "global.h"
#include "structs/SaveData.h"

s32 FadeInCardDetail(void) {
    REG_DISPCNT |= 0x1F00;
    return (u16)FadeIn(SAVE_ANIMATION_SPEED + 1);
}
