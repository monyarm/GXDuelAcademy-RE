#include "global.h"

extern u8 SaveData;

s32 RoomHandlerSlot2(void) {
    *(u16 *)(128 << 19) = 248 << 5;
    return (u16)F_080E2634(((u32)(SaveData << 27) >> 30) + 1, 128 << 19, 248 << 5);
}
