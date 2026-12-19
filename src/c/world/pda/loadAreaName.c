#include "global.h"

extern u32 location_area_0;
extern u32 location_area_1;
extern u32 location_area_2;
extern u32 location_area_3;
extern u32 location_area_4;
extern u32 location_area_5;
extern u32 location_area_6;
extern u32 location_area_7;

s32 LoadAreaName(u32 a0) {
    switch (a0 - 1) {
        case 0:
        case 1:
        case 2:
        case 3:
        case 4:
        case 5:
        case 6:
        case 7:
            return &location_area_0;
        case 8:
        case 9:
        case 10:
            return &location_area_1;
        case 11:
        case 12:
        case 13:
            return &location_area_2;
        case 14:
        case 15:
        case 16:
            return &location_area_3;
        case 17:
        case 18:
        case 19:
        case 20:
        case 21:
            return &location_area_4;
        case 22:
            return &location_area_5;
        case 23:
            return &location_area_6;
        case 24:
            return &location_area_7;
        default:
            return 0;
    }
}
