#include "global.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
#include "rooms.h"

/* the room's entry in room_frame_tiles_table; 0 is the default one */
u32 GetRoomFrameTiles(void) {
    u32 frame = 0;

    if (SysState.unk_208_3) return 0;
    switch (SaveData.room) {
        case ROOM_DUEL_ACADEMY_DUEL_ARENA:
            frame = 1;
            break;
        case ROOM_DUEL_ACADEMY_TEST_ROOM:
            frame = 2;
            break;
        case ROOM_DUEL_ACADEMY_CLASSROOM:
        case ROOM_DUEL_ACADEMY_PRINCIPALS_OFFICE:
        case ROOM_DUEL_ACADEMY_DR_CROWLERS_ROOM:
            frame = 3;
            break;
        case ROOM_DUEL_ACADEMY_GYM:
        case ROOM_DUEL_ACADEMY_SHOP:
            frame = 4;
            break;
        case ROOM_OBELISK_BLUE_BOYS_DORM_LOBBY:
        case ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM:
        case ROOM_OBELISK_BLUE_GIRLS_DORM_LOBBY:
        case ROOM_OBELISK_BLUE_GIRLS_DORM_YOUR_ROOM:
            frame = 5;
            break;
        case ROOM_RA_YELLOW_DORM_CAFETERIA:
        case ROOM_RA_YELLOW_DORM_YOUR_ROOM:
            frame = 6;
            break;
        case ROOM_SLIFER_RED_DORM_CAFETERIA:
        case ROOM_SLIFER_RED_DORM_YOUR_ROOM:
        case ROOM_SLIFER_RED_DORM_HEADMASTERS_ROOM:
        case ROOM_SLIFER_RED_DORM_JADENS_ROOM:
            frame = 7;
            break;
        case ROOM_OCEAN_NEXT_TO_OCEAN:
            frame = 8;
            break;
        case ROOM_VOLCANO_NEAR_CRATER:
            frame = 9;
            break;
        case ROOM_HARBOR_HARBOR:
            frame = 10;
            break;
        case ROOM_DUEL_ACADEMY_FRONT_OF_SCHOOL:
        case ROOM_OBELISK_BLUE_BOYS_DORM_FRONT_OF_DORM:
        case ROOM_OBELISK_BLUE_GIRLS_DORM_FRONT_OF_DORM:
        case ROOM_RA_YELLOW_DORM_FRONT_OF_DORM:
        case ROOM_SLIFER_RED_DORM_FRONT_OF_DORM:
            frame = 11;
            break;
    }
    return frame;
}
