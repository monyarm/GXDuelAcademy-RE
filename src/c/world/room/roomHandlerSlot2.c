#include "global.h"
#include "structs/SaveData.h"

s32 RoomHandlerSlot2(void) {
    REG_DISPCNT = 248 << 5;
    return (u16)FadeIn(SAVE_ANIMATION_SPEED + 1, (u32)&REG_DISPCNT, 248 << 5);
}
