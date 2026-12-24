#include "global.h"

extern u32 RoomBackdrop;

void F_0809C8E4(void) {
    u16 *p0;
    p0 = (u16 *)&RoomBackdrop;
    LoadRoomBackground(p0[2], p0[3]);
}
