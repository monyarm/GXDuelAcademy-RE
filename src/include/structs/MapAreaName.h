#ifndef MAP_AREA_NAME_H
#define MAP_AREA_NAME_H

#include "structs/Sprite.h"

/* the area's name on the island map while the cursor is on it */
struct MapAreaName
{
    struct Sprite *sprites[6];
    s16 x;
    s16 y;
    u16 unk_1C;
    u16 step;
    u16 area; /* 0xFFFF for none */
    u8 unk_22[2];
};
ASSERT_SIZE(MapAreaName, 0x24);

extern struct MapAreaName MapAreaName;

#endif
