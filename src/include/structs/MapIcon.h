#ifndef MAP_ICON_H
#define MAP_ICON_H

#include "structs/Sprite.h"

/* the icons of the characters at a location of the map */
struct MapIcon
{
    struct Sprite *sprite;
    u16 unused_4;
    u16 unused_6;
};

extern struct MapIcon MapCharacterIcons[7];

#endif
