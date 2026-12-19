#include "global.h"
#include "structs/RoomState.h"

struct Off0
{
    u8 _pad0[8];
    u16 m8;
};
s32 F_0809E094(void) {
    s32 v0;
    v0 = ((struct Off0 *)&RoomState)->m8;
    ((struct Off0 *)&RoomState)->m8 = v0 + 1;
    return v0 + 1;
}
