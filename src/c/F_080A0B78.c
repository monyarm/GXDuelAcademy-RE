#include "global.h"
#include "structs/RoomState.h"

extern u32 F_080A9534;

s32 F_080A0B78(void) {
    u8 *p0;
    p0 = (u8 *)&RoomState;
    if (BIT(p0[170 << 1], 1) == 0) p0[170 << 1] = 2 | p0[170 << 1];
    RoomState.unk_0 = (u32)&F_080A9534 + 1;
    return 1;
}
