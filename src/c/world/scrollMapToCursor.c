#include "global.h"
#include "structs/MapCursor.h"
#include "structs/MapScreen.h"

/* the cursor stays in the middle part of the screen */
void ScrollMapToCursor(void) {
    s32 left, top, value;

    left = MapCursor.x - MapScreen.x;
    if (left > 180 << 4) MapScreen.x = MapCursor.x - (180 << 4);
    else if (left < 60 << 4) MapScreen.x = MapCursor.x - (60 << 4);
    top = MapCursor.y - MapScreen.y;
    if (top > 120 << 4) MapScreen.y = MapCursor.y - (120 << 4);
    else if (top < 40 << 4) MapScreen.y = MapCursor.y - (40 << 4);
    value = MapScreen.x;
    if (value < 0) value = 0;
    if (value > 0x1100) value = 0x1100;
    MapScreen.x = value;
    value = MapScreen.y;
    if (value < 0) value = 0;
    if (value > 0x600) value = 0x600;
    MapScreen.y = value;
}
