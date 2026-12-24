#include "global.h"
#include "event_ids.h"
#include "rooms.h"

u32 GetPlayerRoom(void);

#define EMPTY_ROOM(room)                \
    case ROOM_##room:                   \
        event = EVENT_NOBODY_AT_##room; \
        break

/* a YOUR_ROOM: nothing to find in it if it is the player's */
#define DORM_ROOM(room)                            \
    case ROOM_##room:                              \
        player_room = GetPlayerRoom();             \
        event = EVENT_NOBODY_AT_##room;            \
        if (player_room == ROOM_##room) event = 0; \
        break

u32 GetEmptyRoomEvent(u32 room) {
    u32 event = 0;
    u32 player_room;

    switch (room) {
        EMPTY_ROOM(DUEL_ACADEMY_FRONT_OF_SCHOOL);
        EMPTY_ROOM(DUEL_ACADEMY_DUEL_ARENA);
        EMPTY_ROOM(DUEL_ACADEMY_TEST_ROOM);
        EMPTY_ROOM(DUEL_ACADEMY_CLASSROOM);
        EMPTY_ROOM(DUEL_ACADEMY_GYM);
        EMPTY_ROOM(DUEL_ACADEMY_SHOP);
        EMPTY_ROOM(DUEL_ACADEMY_PRINCIPALS_OFFICE);
        EMPTY_ROOM(DUEL_ACADEMY_DR_CROWLERS_ROOM);
        EMPTY_ROOM(OBELISK_BLUE_BOYS_DORM_FRONT_OF_DORM);
        EMPTY_ROOM(OBELISK_BLUE_BOYS_DORM_LOBBY);
        DORM_ROOM(OBELISK_BLUE_BOYS_DORM_YOUR_ROOM);
        EMPTY_ROOM(OBELISK_BLUE_GIRLS_DORM_FRONT_OF_DORM);
        EMPTY_ROOM(OBELISK_BLUE_GIRLS_DORM_LOBBY);
        EMPTY_ROOM(OBELISK_BLUE_GIRLS_DORM_YOUR_ROOM);
        EMPTY_ROOM(RA_YELLOW_DORM_FRONT_OF_DORM);
        EMPTY_ROOM(RA_YELLOW_DORM_CAFETERIA);
        DORM_ROOM(RA_YELLOW_DORM_YOUR_ROOM);
        EMPTY_ROOM(SLIFER_RED_DORM_FRONT_OF_DORM);
        EMPTY_ROOM(SLIFER_RED_DORM_CAFETERIA);
        DORM_ROOM(SLIFER_RED_DORM_YOUR_ROOM);
        EMPTY_ROOM(SLIFER_RED_DORM_HEADMASTERS_ROOM);
        EMPTY_ROOM(SLIFER_RED_DORM_JADENS_ROOM);
        EMPTY_ROOM(OCEAN_NEXT_TO_OCEAN);
        EMPTY_ROOM(VOLCANO_NEAR_CRATER);
        EMPTY_ROOM(HARBOR_HARBOR);
    }
    return event;
}
