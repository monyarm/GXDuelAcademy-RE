#include "global.h"

extern u32 RoomMessage;

u32 StartMessage(u32 a0, u32 a1) {
    u16 *p0;
    p0 = (u16 *)&RoomMessage;
    *p0 = 0;
    p0[1] = 0;
    ((s32 *)&RoomMessage)[1] = a0;
    p0[4] = a1;
    return a0;
}
