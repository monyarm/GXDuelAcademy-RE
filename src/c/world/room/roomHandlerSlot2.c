#include "global.h"
#include "structs/SaveData.h"

s32 RoomHandlerSlot2(void) {
    REG_DISPCNT = 248 << 5;
    return (u16)F_080E2634(SAVE_OPTION_0_3 + 1, (u32)&REG_DISPCNT, 248 << 5);
}
