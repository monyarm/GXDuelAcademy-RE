#include "global.h"
#include "rooms.h"
#include "structs/SaveData.h"

enum Room GetPlayerRoom(void)
{
    switch (SaveData.player.dorm) {
        case DORM_SLIFER:
            return ROOM_SLIFER_RED_DORM_YOUR_ROOM;
        case DORM_RA:
            return ROOM_RA_YELLOW_DORM_YOUR_ROOM;
        case DORM_OBELISK:
            return ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM;
        default:
            return ROOM_DUEL_ACADEMY_DR_CROWLERS_ROOM;
    }
}
