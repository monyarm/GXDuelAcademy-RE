#include "global.h"
#include "structs/SaveData.h"

/* only one room can be entered, that of an appointment */
void CloseOtherRooms(u32 open) {
    u32 i;

    for (i = 1; i < ROOM_COUNT; i++) {
        if (i == open) SaveData.rooms[i].closed = 0;
        else SaveData.rooms[i].closed = 1;
    }
}
