#ifndef MAP_ICON_H
#define MAP_ICON_H

#include "structs/Unk1DC.h"

/* the icons of the characters at a location of the map */
struct MapIcon
{
    struct ObjWindowPiece *sprite;
    u16 unk_4;
    u16 unk_6;
};

extern struct MapIcon MapCharacterIcons[7];

#endif
