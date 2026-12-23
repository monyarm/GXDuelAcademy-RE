#include "global.h"
#include "structs/RoomState.h"
#include "structs/TextState.h"
#include "game/event.h"
#include "structs/SaveData.h"

void F_0809C854(u32 room, u32 period);

s32 EventBackground(const u16 *args) {
    u32 room = args[0] >> 8;
    u32 period = args[0] & 0xFF;

    if (room == 26) room = SaveData.room;
    if (period == 3) period = SaveData.period;
    F_0809C854(room, period);
    RoomState.unk_154_3 = 0;
    return 1;
}
