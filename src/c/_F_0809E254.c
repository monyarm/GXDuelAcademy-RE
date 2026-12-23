#include "global.h"
#include "structs/RoomState.h"

void F_0809E254(void) {
    u32 i;

    RoomState.command_started = 0;
    RoomState.unk_154_7 = 0;
    for (i = 0; i < 8; i++) RoomState.counters[i] = 0;
}
