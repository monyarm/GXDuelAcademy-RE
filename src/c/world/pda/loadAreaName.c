#include "global.h"
#include "location_area_cases.inc"

s32 LoadAreaName(u32 location_id) {
    switch (location_id - 1) {
        LOAD_AREA_NAME_CASES
        default:
            return 0;
    }
}
