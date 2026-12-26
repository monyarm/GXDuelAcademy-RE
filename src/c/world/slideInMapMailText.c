#include "global.h"
#include "structs/MapBand.h"

/* from the right; 1 once it is there */
s32 SlideInMapMailText(void) {
    s32 done = 0;
    s32 x;
    s32 way;

    MapBand.frames_left--;
    MapBand.frames_left = MapBand.frames_left < 0 ? 0 : MapBand.frames_left;
    way = 208;
    x = Div(MapBand.frames_left * way, 30) + 32;
    MoveSprites(MapBand.text, MapBand.text_count, HALVES((u16)x, 28));
    if (MapBand.frames_left == 0) done = 1;
    return done;
}
