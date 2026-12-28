#ifndef MAP_BAND_H
#define MAP_BAND_H

#include "structs/Sprite.h"

/* the dark band over the island map that says a mail has come */
struct MapBand
{
    struct Sprite *icon;
    struct Sprite *text[7];
    s16 frames_left;
    u16 text_count; /* sprites of `text` in use */
};
ASSERT_SIZE(MapBand, 0x24);

extern struct MapBand MapBand;

#endif
