#include "global.h"
#include "structs/RoomState.h"

s32 EventWait(u16 *a0) {
    s32 v0;
    s32 v1;
    u8 *p0;
    p0 = (u8 *)(&RoomState);
    ;
    if (BIT(p0[170 << 1], 1) == 0) {
        RoomState.unk_12 = *a0;
        p0[170 << 1] = 2 | p0[170 << 1];
    }
    v1 = RoomState.unk_12;
    RoomState.unk_12 = v1 - 1;
    if (((v1 - 1) << 16) != 0) {
        return 0;
    } else {
        return 1;
    }
}
