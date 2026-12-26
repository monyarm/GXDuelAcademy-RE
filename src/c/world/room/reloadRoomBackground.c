#include "global.h"
#include "structs/RoomBackdrop.h"

void LoadRoomBackground(u32 room, u32 period);

void ReloadRoomBackground(void) {
    LoadRoomBackground(RoomBackdrop.room, RoomBackdrop.period);
}
