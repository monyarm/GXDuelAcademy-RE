#include "global.h"
#include "structs/MapCursor.h"
#include "structs/MapScreen.h"

/* the cursor stays in the middle part of the screen */
void ScrollMapToCursor(void) {
    s32 left, top, value;

    left = MapCursor.x - MapScreen.x;
    if (left > 180 * 16) MapScreen.x = MapCursor.x - 180 * 16;
    else if (left < 60 * 16) MapScreen.x = MapCursor.x - 60 * 16;
    top = MapCursor.y - MapScreen.y;
    if (top > 120 * 16) MapScreen.y = MapCursor.y - 120 * 16;
    else if (top < 40 * 16) MapScreen.y = MapCursor.y - 40 * 16;
    value = MapScreen.x;
    if (value < 0) value = 0;
    if (value > (512 - SCREEN_WIDTH) * 16) value = (512 - SCREEN_WIDTH) * 16;
    MapScreen.x = value;
    value = MapScreen.y;
    if (value < 0) value = 0;
    if (value > (256 - SCREEN_HEIGHT) * 16) value = (256 - SCREEN_HEIGHT) * 16;
    MapScreen.y = value;
}
