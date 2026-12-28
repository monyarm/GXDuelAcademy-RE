#ifndef MAP_CURSOR_H
#define MAP_CURSOR_H

#include "structs/Sprite.h"

/* the island map's cursor */
struct MapCursor
{
    struct Sprite *sprite;
    s32 x; /* in 1/16 pixels */
    s32 y;
    struct Sprite *arrows[4]; /* above, below, left and right of it, for the ways it can go */
    s16 frame;                /* of the 30 of the arrows' movement */
    u16 ways;                 /* a bit per next_areas that is not -1 */
    s16 next_areas[4];        /* the nearest one above, below, left and right; -1 for none */
    s16 area;                 /* -1 while it moves */
    s16 from_area;
    s16 to_area;
    s16 frames_left; /* of `frames`, the length of the movement */
    s16 frames;
    u8 unused_32[2]; /* tail padding to 4 bytes; in the shared work area this is RoomNpcs.manager.layers[0].x */
};
ASSERT_SIZE(MapCursor, 0x34);

extern struct MapCursor MapCursor;

#endif
