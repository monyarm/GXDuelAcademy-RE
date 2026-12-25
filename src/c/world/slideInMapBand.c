#include "global.h"
#include "structs/MapBand.h"
#include "structs/SaveData.h"

/* over the map's top; 1 once it is there */
u32 SlideInMapBand(void) {
    u32 done = 0;
    s32 width, dark;

    MapBand.frames_left -= SAVE_ANIMATION_SPEED + 1;
    MapBand.frames_left = MapBand.frames_left < 0 ? 0 : MapBand.frames_left;
    width = 240 - Div(MapBand.frames_left * 240, 30);
    dark = 8 - Div(MapBand.frames_left * 8, 30);
    REG_WIN0H = (u8)width;
    REG_WIN0V = WINDOW_RANGE(24, 48);
    REG_BLDY = dark;
    if (MapBand.frames_left == 0) done = 1;
    return done;
}
