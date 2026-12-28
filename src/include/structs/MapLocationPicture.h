#ifndef MAP_LOCATION_PICTURE_H
#define MAP_LOCATION_PICTURE_H

#include "structs/Sprite.h"

/* the picture of a location that slides in on the island map */
struct MapLocationPicture
{
    struct Sprite *sprites[2];
    u16 x;
    u16 y;
    s16 frames_left;
    u16 unused_E;
    u16 location;
    u16 step;
};

extern struct MapLocationPicture MapLocationPicture;

#endif
