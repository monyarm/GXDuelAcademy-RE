#include "global.h"
#include "structs/SaveData.h"

s32 F_080ED5F4(void) {
    REG_DISPCNT = 136 << 5;
    return (u16)FadeIn(SAVE_ANIMATION_SPEED + 1, (u32)&REG_DISPCNT, 136 << 5);
}
