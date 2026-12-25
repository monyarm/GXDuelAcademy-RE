#include "global.h"
#include "structs/MapBand.h"
#include "structs/SaveData.h"

/* around the map's middle; 1 once it is gone */
u32 CloseMapBand(void) {
    u32 done = 0;
    s32 height;
    u16 dark;

    MapBand.frames_left -= SAVE_ANIMATION_SPEED + 1;
    MapBand.frames_left = MapBand.frames_left < 0 ? 0 : MapBand.frames_left;
    height = Div(MapBand.frames_left * 12, 30);
    dark = 8;
    REG_WIN0H = WINDOW_RANGE(0, 240);
    REG_WIN0V = WINDOW_RANGE_BYTES(36 - height, height + 36);
    REG_BLDY = dark;
    if (MapBand.frames_left == 0) done = 1;
    return done;
}
