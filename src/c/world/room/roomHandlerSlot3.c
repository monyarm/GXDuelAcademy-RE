#include "global.h"
#include "structs/SysState.h"

s32 RoomHandlerSlot3(void) {
    s32 v0;
    s32 w0;
    w0 = 238 << 1;
    v0 = ((u16 *)*(s32 *)((u32)&SysState + w0))[4];
    ((u16 *)*(s32 *)((u32)&SysState + (238 << 1)))[4] = v0 - 1;
    if (v0 - 1 << 16 == 0) {
        return 1;
    } else {
        return 0;
    }
}
