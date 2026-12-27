#include "global.h"
#include "structs/SaveData.h"

void OpenRooms(void) {
    u32 i;

    for (i = 1; i < ROOM_COUNT; i++) SaveData.rooms[i].closed = 0;
}
