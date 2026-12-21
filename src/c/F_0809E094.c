#include "global.h"
#include "structs/RoomState.h"

s32 F_0809E094(void) {
    s32 v0;
    v0 = RoomState.unk_8;
    RoomState.unk_8 = v0 + 1;
    return v0 + 1;
}
