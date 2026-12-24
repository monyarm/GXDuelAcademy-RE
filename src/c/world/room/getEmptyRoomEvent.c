#include "global.h"
#include "rooms.h"

u32 GetPlayerRoom(void);

/* the event of finding nobody in a room: 500 to 524, in the order of enum Room */
#define EMPTY_ROOM_EVENT(room) (499 + (room))

#define EMPTY_ROOM(room)                \
    case room:                          \
        event = EMPTY_ROOM_EVENT(room); \
        break

/* a YOUR_ROOM: nothing to find in it if it is the player's */
#define DORM_ROOM(room)                     \
    case room:                              \
        player_room = GetPlayerRoom();      \
        event = EMPTY_ROOM_EVENT(room);     \
        if (player_room == room) event = 0; \
        break

u32 GetEmptyRoomEvent(u32 room) {
    u32 event = 0;
    u32 player_room;

    switch (room) {
        EMPTY_ROOM(ROOM_DUEL_ACADEMY_FRONT_OF_SCHOOL);
        EMPTY_ROOM(ROOM_DUEL_ACADEMY_DUEL_ARENA);
        EMPTY_ROOM(ROOM_DUEL_ACADEMY_TEST_ROOM);
        EMPTY_ROOM(ROOM_DUEL_ACADEMY_CLASSROOM);
        EMPTY_ROOM(ROOM_DUEL_ACADEMY_GYM);
        EMPTY_ROOM(ROOM_DUEL_ACADEMY_SHOP);
        EMPTY_ROOM(ROOM_DUEL_ACADEMY_PRINCIPALS_OFFICE);
        EMPTY_ROOM(ROOM_DUEL_ACADEMY_DR_CROWLERS_ROOM);
        EMPTY_ROOM(ROOM_OBELISK_BLUE_BOYS_DORM_FRONT_OF_DORM);
        EMPTY_ROOM(ROOM_OBELISK_BLUE_BOYS_DORM_LOBBY);
        DORM_ROOM(ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM);
        EMPTY_ROOM(ROOM_OBELISK_BLUE_GIRLS_DORM_FRONT_OF_DORM);
        EMPTY_ROOM(ROOM_OBELISK_BLUE_GIRLS_DORM_LOBBY);
        EMPTY_ROOM(ROOM_OBELISK_BLUE_GIRLS_DORM_YOUR_ROOM);
        EMPTY_ROOM(ROOM_RA_YELLOW_DORM_FRONT_OF_DORM);
        EMPTY_ROOM(ROOM_RA_YELLOW_DORM_CAFETERIA);
        DORM_ROOM(ROOM_RA_YELLOW_DORM_YOUR_ROOM);
        EMPTY_ROOM(ROOM_SLIFER_RED_DORM_FRONT_OF_DORM);
        EMPTY_ROOM(ROOM_SLIFER_RED_DORM_CAFETERIA);
        DORM_ROOM(ROOM_SLIFER_RED_DORM_YOUR_ROOM);
        EMPTY_ROOM(ROOM_SLIFER_RED_DORM_HEADMASTERS_ROOM);
        EMPTY_ROOM(ROOM_SLIFER_RED_DORM_JADENS_ROOM);
        EMPTY_ROOM(ROOM_OCEAN_NEXT_TO_OCEAN);
        EMPTY_ROOM(ROOM_VOLCANO_NEAR_CRATER);
        EMPTY_ROOM(ROOM_HARBOR_HARBOR);
    }
    return event;
}
