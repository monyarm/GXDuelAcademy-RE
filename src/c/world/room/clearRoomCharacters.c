#include "global.h"
#include "structs/SaveData.h"

void ClearRoomCharacters(void) {
    u32 i;

    for (i = 0; i < ROOM_COUNT; i++) SaveData.rooms[i].character = 0;
}
