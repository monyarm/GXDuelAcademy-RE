#include "global.h"
#include "rooms.h"
#include "location_area_cases.inc"

s32 LoadAreaName(Room32 room) {
    switch (room) {
        LOAD_AREA_NAME_CASES
        default:
            return 0;
    }
}
