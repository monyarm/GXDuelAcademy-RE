#include "global.h"
#include "rooms.h"

u32 GetPlayerRoom(void);

/* the event of a room with nobody in it: 0 in the player's own */
u32 GetEmptyRoomEvent(u32 room) {
    u32 event = 0;
    u32 here;

    switch (room) {
        case ROOM_DUEL_ACADEMY_FRONT_OF_SCHOOL:
            event = 500;
            break;
        case ROOM_DUEL_ACADEMY_DUEL_ARENA:
            event = 501;
            break;
        case ROOM_DUEL_ACADEMY_TEST_ROOM:
            event = 502;
            break;
        case ROOM_DUEL_ACADEMY_CLASSROOM:
            event = 503;
            break;
        case ROOM_DUEL_ACADEMY_GYM:
            event = 504;
            break;
        case ROOM_DUEL_ACADEMY_SHOP:
            event = 505;
            break;
        case ROOM_DUEL_ACADEMY_PRINCIPALS_OFFICE:
            event = 506;
            break;
        case ROOM_DUEL_ACADEMY_DR_CROWLERS_ROOM:
            event = 507;
            break;
        case ROOM_OBELISK_BLUE_BOYS_DORM_FRONT_OF_DORM:
            event = 508;
            break;
        case ROOM_OBELISK_BLUE_BOYS_DORM_LOBBY:
            event = 509;
            break;
        case ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM:
            here = GetPlayerRoom();
            event = 510;
            if (here == ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM) event = 0;
            break;
        case ROOM_OBELISK_BLUE_GIRLS_DORM_FRONT_OF_DORM:
            event = 511;
            break;
        case ROOM_OBELISK_BLUE_GIRLS_DORM_LOBBY:
            event = 512;
            break;
        case ROOM_OBELISK_BLUE_GIRLS_DORM_YOUR_ROOM:
            event = 513;
            break;
        case ROOM_RA_YELLOW_DORM_FRONT_OF_DORM:
            event = 514;
            break;
        case ROOM_RA_YELLOW_DORM_CAFETERIA:
            event = 515;
            break;
        case ROOM_RA_YELLOW_DORM_YOUR_ROOM:
            here = GetPlayerRoom();
            event = 516;
            if (here == ROOM_RA_YELLOW_DORM_YOUR_ROOM) event = 0;
            break;
        case ROOM_SLIFER_RED_DORM_FRONT_OF_DORM:
            event = 517;
            break;
        case ROOM_SLIFER_RED_DORM_CAFETERIA:
            event = 518;
            break;
        case ROOM_SLIFER_RED_DORM_YOUR_ROOM:
            here = GetPlayerRoom();
            event = 519;
            if (here == ROOM_SLIFER_RED_DORM_YOUR_ROOM) event = 0;
            break;
        case ROOM_SLIFER_RED_DORM_HEADMASTERS_ROOM:
            event = 520;
            break;
        case ROOM_SLIFER_RED_DORM_JADENS_ROOM:
            event = 521;
            break;
        case ROOM_OCEAN_NEXT_TO_OCEAN:
            event = 522;
            break;
        case ROOM_VOLCANO_NEAR_CRATER:
            event = 523;
            break;
        case ROOM_HARBOR_HARBOR:
            event = 524;
            break;
    }
    return event;
}
