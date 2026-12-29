#include "global.h"
#include "event_ids.h"
#include "rooms.h"

Room32 GetPlayerRoom(void);

#define CAN_BE_THE_PLAYERS(room)                                                                   \
    ((room) == ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM || (room) == ROOM_RA_YELLOW_DORM_YOUR_ROOM || \
     (room) == ROOM_SLIFER_RED_DORM_YOUR_ROOM)

/* "nobody is here", but nothing in the player's own room */
#define EMPTY_ROOM(room)                                                              \
    case ROOM_##room:                                                                 \
        if (CAN_BE_THE_PLAYERS(ROOM_##room)) player_room = GetPlayerRoom();           \
        event = EVENT_NOBODY_AT_##room;                                               \
        if (CAN_BE_THE_PLAYERS(ROOM_##room) && player_room == ROOM_##room) event = 0; \
        break;

u32 GetEmptyRoomEvent(u32 room) {
    u32 event = 0;
    u32 player_room;

    switch (room) { EACH_ROOM(EMPTY_ROOM) }
    return event;
}
