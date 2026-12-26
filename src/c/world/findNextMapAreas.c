#include "global.h"
#include "structs/IslandArea.h"
#include "structs/MapCursor.h"
#include "structs/MapScreen.h"

/* finds the nearest open area above, below, left and right of the cursor */
void FindNextMapAreas(void) {
    u32 nearest[4];
    u32 i;

    for (i = 0; i < 4; i++) {
        nearest[i] = 0x50000;
        MapCursor.next_areas[i] = -1;
    }
    for (i = 0; i < 8; i++) {
        if ((MapScreen.pins[i] & 1) && i != MapCursor.area) {
            s32 x = island_areas[i].pin_x - WHOLE_PIXELS(MapCursor.x);
            s32 y = island_areas[i].pin_y - WHOLE_PIXELS(MapCursor.y);
            u32 distance;
            u32 way;

            if (x < 0) {
                if (y < 0) {
                    way = 0;
                    if (y >= x) way = 2;
                } else {
                    way = 2;
                    if (y > -x) way = 1;
                }
            } else {
                if (y < 0) {
                    way = 0;
                    if (y >= -x) way = 3;
                } else {
                    way = 3;
                    if (y > x) way = 1;
                }
            }
            distance = x * x + y * y;
            if (MapCursor.next_areas[way] != -1) {
                if (distance < nearest[way]) {
                    MapCursor.next_areas[way] = i;
                    nearest[way] = distance;
                }
            } else {
                MapCursor.next_areas[way] = i;
                nearest[way] = distance;
            }
        }
    }
    MapCursor.ways = 0;
    for (i = 0; i < 4; i++) {
        if (MapCursor.next_areas[i] != -1) MapCursor.ways |= MASK_BIT(i);
    }
}
