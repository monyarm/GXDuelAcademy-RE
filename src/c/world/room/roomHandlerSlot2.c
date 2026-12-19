#include "global.h"
#include "structs/SaveData.h"

s32 RoomHandlerSlot2(void) {
    *(u16 *)(128 << 19) = 248 << 5;
    return (u16)F_080E2634(SAVE_OPTION_0_3 + 1, 128 << 19, 248 << 5);
}
