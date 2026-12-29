#include "global.h"
#include "structs/RoomState.h"
#include "structs/TextState.h"
#include "game/event.h"
#include "structs/SaveData.h"

void LoadRoomBackground(u32 room, u32 period);

s32 EventBackground(const u16 *args) {
    enum Room room = HIGH_BYTE(args[0]);
    Period32 period = args[0] & 0xFF;

    if (room == ROOM_CURRENT_ROOM) room = SaveData.room;
    if (period == PERIOD_CURRENT_PERIOD) period = SaveData.period;
    LoadRoomBackground(room, period);
    RoomState.reload_background = 0;
    return 1;
}
