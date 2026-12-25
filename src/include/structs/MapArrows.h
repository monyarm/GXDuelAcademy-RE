#ifndef MAP_ARROWS_H
#define MAP_ARROWS_H

#include "structs/Sprite.h"

/* the arrows at the sides the island map goes on beyond the screen */
struct MapArrows
{
    struct Sprite *sprites[4]; /* up, down, left, right */
    s16 frame;                 /* of the 30 of their movement */
};

extern struct MapArrows MapArrows;

#endif
