#include "global.h"
#include "structs/SaveData.h"

void ClearRoomEvents(void) {
    u32 i;

    for (i = 0; i < ROOM_COUNT; i++) SaveData.rooms[i].event = 0;
}
