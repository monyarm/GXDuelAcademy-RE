#ifndef MAP_ARROWS_H
#define MAP_ARROWS_H

#include "structs/Sprite.h"

/* the arrows at the sides the island map goes on beyond the screen */
struct MapArrows
{
    struct Sprite *sprites[4]; /* up, down, left, right */
    s16 frame;                 /* of the 30 of their movement */
    u8 unused_12[2];           /* old_agbcc pads the struct to 4 bytes */
};
ASSERT_SIZE(MapArrows, 0x14);

extern struct MapArrows MapArrows;

#endif
