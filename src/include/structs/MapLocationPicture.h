#ifndef MAP_LOCATION_PICTURE_H
#define MAP_LOCATION_PICTURE_H

#include "structs/Unk1DC.h"

/* the picture of a location that slides in on the island map */
struct MapLocationPicture
{
    struct ObjWindowPiece *sprites[2];
    u16 x;
    u16 y;
    u16 frames_left;
    u16 unk_E;
    u16 location;
    u16 step;
};

extern struct MapLocationPicture MapLocationPicture;

#endif
